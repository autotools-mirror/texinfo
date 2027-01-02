# ParserNonXS.pm: parse texinfo code into a tree.
#
# Copyright 2010-2027 Free Software Foundation, Inc.
#
# This program is free software; you can redistribute it and/or modify
# it under the terms of the GNU General Public License as published by
# the Free Software Foundation; either version 3 of the License,
# or (at your option) any later version.
#
# This program is distributed in the hope that it will be useful,
# but WITHOUT ANY WARRANTY; without even the implied warranty of
# MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
# GNU General Public License for more details.
#
# You should have received a copy of the GNU General Public License
# along with this program.  If not, see <https://www.gnu.org/licenses/>.
#
# Original author: Patrice Dumas <pertusus@free.fr>
# Parts (also from Patrice Dumas) come from texi2html.pl or texi2html.init.

# ALTIMP XSTexinfo/parser_document/ParserXS.xs
# ALTIMP C/parsetexi/*.[ch]

# The organization of the file is the following:
#  default parser state.  With explanation of the internal structures.
#  determination of command types.
#  user visible subroutines and subroutines related to input.
#  internal subroutines, doing the parsing.

# In general, the Parser works with character strings decoded from the
# command line, from input files or from the parsed document.  There are
# exceptions for the following files and directory names that are binary
# strings:
# * the input file name passed through parse_file is a binary string
# * @include file name and CPP line directive file names are encoded
#   into binary strings.
# Those binary strings are in 'file_name' keys, they transit through
# $self->{'input'} and end up in 'source_info' in tree elements and
# in error messages.
#
# The following parser information is directly determined from the
# input file name as binary strings
# ->{'global_info'}->{'input_file_name'}
# ->{'global_info'}->{'input_directory'}

package Texinfo::Parser;

# We need the unicode stuff.
use 5.006;
use strict;
use warnings;

# stop \s from matching non-ASCII spaces, etc.  \p{...} can still be
# used to match Unicode character classes.
use if $] >= 5.014, re => '/a';

# check that autovivification do not happen incorrectly.
#no autovivification qw(fetch delete exists store strict);

# debug
use Carp qw(cluck confess);
#use Data::Dumper;
eval { require Devel::Cycle; Devel::Cycle->import(); };

# to detect if an encoding may be used to open the files
# to encode/decode in-memory strings used as files
use Encode qw(find_encoding decode encode);

# for fileparse
use File::Basename;

# Clone could be faster for small structures, which should be the case
# here, but Clone is not in Perl core modules, so we use Storable::dclone.
use Storable qw(dclone); # standard in 5.007003

use Texinfo::XSLoader;

# commands definitions
use Texinfo::Commands;
use Texinfo::Common;

# associate tree element to its class
use Texinfo::TreeElement;

# Error structures formatting
use Texinfo::Report;

# for tree copy and tree_remove_parents
use Texinfo::ManipulateTree;

# To register the parsed manual and associated information
use Texinfo::Document;

# in error messages, and for macro body expansion
use Texinfo::Convert::Texinfo;

# to normalize names
use Texinfo::Convert::NodeNameNormalization;

require Exporter;

# Some extra initialization for functions override for the first time
# this module is loaded.
my $module_loaded = 0;
sub import {
  if (!$module_loaded) {
    Texinfo::XSLoader::override("Texinfo::Parser::_parse_texi_regex",
      "Texinfo::MiscXS::parse_texi_regex");
    Texinfo::XSLoader::override("Texinfo::Parser::_parse_command_name",
      "Texinfo::MiscXS::parse_command_name");
    $module_loaded = 1;
  }
  # The usual import method
  goto &Exporter::import;
}


# Document information set in the parser.  The initialization is done by
# Texinfo::Document::new_document and afterwards the Texinfo::Document
# document is available in the 'document' key in the parser and
# document hash keys are directly accessed in the parser for efficiency
  #'commands_info' => {},     # keys are @-commands names (without @) and
                              # values are arrays for global multiple
                              # @-commands and a value for non multiple
                              # global @-commands.
  #'listoffloats_list' => {}, # key is the normalized float type, value is
                              # an array reference containing a two items
                              # array reference for each of the float of that
                              # type.  The first item is the float tree
                              # element, the second item is the section
                              # relations information the float appears in.
  #'identifiers_target' => {}, # keys are normalized label names, as described
                              # in the `HTML Xref' node.  Value should be
                              # a node/anchor or float in the tree.
  #'internal_references' => [], # list of elements source of cross-references,
                               # commands like @ref without books or external
                               # manual files, and menu entries without
                               # external manual.
  #'labels_list' => [],        # array of elements associated with labels.
                              # information on document
  #'global_info' => {'input_encoding_name' => 'utf-8',
  #                  'included_files' => [],},
# indices             a structure holding the link between index
#                     names and merged indices;
#                     initial value is %index_names in Texinfo::Commands.


# these are the default values for the parsing state of a document.
# Some could become configurable if moved to Texinfo::Common
# %parser_document_state_configuration,
# but they are not configurable/implemented in the XS parser, so they are
# best left internal.  Could be relevant to reuse for diverse sources
# of input associated to the same document.
my %parser_document_state_initialization = (
  # parsed document parsing information still relevant after parsing
  'aliases' => {},            # key is a command name value is the alias
  'macros' => {},             # the key is the user-defined macro name.  The
                              # value is the reference on a macro element
                              # as obtained by parsing the @macro
  'definfoenclose' => {},     # key is the command name, value is an array
                              # reference with 2 values, beginning and ending.

  # parsing information still relevant at the end of the parsing
  'kbdinputstyle' => 'distinct',  #
  'source_mark_counters' => {},   #
  #'current_node'    => undef,     # last seen node relations and identifier.
  #'current_section' => undef,     # last seen section relations.
  #'current_part'    => undef,     # last seen part relations.

  'sections_level_modifier' => 0, # modified by raise/lowersections

  'input_file_encoding' => 'utf-8', # encoding name used for the input file
  'warned_deprecated_commands' => {}, # number of warnings for deprecated
                                      # commands
);

my %parsing_state_initialization = (
  # parsing information only relevant during an input source parsing
  'input' => [],       # a stack, with last at bottom.  Holds the opened files
                       # or text.  Pending macro expansion or text expansion
                       # is also in that structure.
  'conditional_stack' => [],  # a stack of conditional commands that are
                              # expanded.
  'macro_block_stack' => [],  # a stack of *macro block commands that are nested.
  'macro_expansion_nr' => 0,  # number of macros being expanded
  'value_expansion_nr' => 0,  # number of values being expanded
  'nesting_context'    => {
                         # key is the context name, value is the
                         # depth of the context.
                           'basic_inline_stack' => [],
                           'basic_inline_stack_on_line' => [],
                           'basic_inline_stack_block' => [],
                           'regions_stack' => [],
                           'footnote' => 0,
                           'caption' => 0,
                          },
  'context_stack'      => [],
                         # stack of the contexts, more recent on top.
                         # 'ct_line' is added when on a line or
                         # block @-command line,
                         # 'ct_def' is added instead if on a definition line.
                         # 'ct_preformatted' is added in block commands
                         # where there is no paragraphs and spaces are kept
                         # (format, example, display and menu commands...)
                         # 'ct_math' is added in math block commands
                         # (displaymath) and @math brace commands
                         # 'ct_rawpreformatted' is added in raw block commands
                         # (html, xml, docbook...)
                         # 'ct_inlineraw' is added when in inlineraw
                         # 'ct_base' is (re-)added when in footnote,
                         # caption, or shortcaption (context brace_commands).
                         # 'ct_paragraph' is added in paragraph.
  'context_command_stack' => [],
                         # the stack of @-commands. An @-command name can
                         # be added each time a context is pushed on
                         # 'context_stack'.  Could be undef if there
                         # is no @-command associated with the context.
);

my %parser_state_initialization = (%parser_document_state_initialization,
                                   %parsing_state_initialization);

# other possible keys for the parser state initialized based
# on customization variables:
# parsing information still relevant at the end of the parsing
# line_commands           the same as %line_commands, but with index entry
#                         commands dynamically added.
# brace_commands          the same as %brace_commands, but with definfoenclose
#                         commands dynamically added.
# valid_nestings          direct command valid nesting information, with
#                         index entry commands dynamically added.
# no_paragraph_commands   the same as %no_paragraph_commands,
#                         with new index entry commands dynamically added.
# basic_inline_commands   the same as %contain_basic_inline_commands below, but
#                         with new index entry commands dynamically added
# command_index           associate a command name with an index name.
# index_entry_commands    index entry commands, including added index commands.

# parser keys related to customization
# expanded_formats_hash   each key comes from EXPANDED_FORMATS, value is 1
# set                     points to the value set when initializing, for
#                         configuration items that are not to be overriden
#                         by @-commands.  For example documentlanguage.
# conf                    Customization and document state configuration
#                         based on defaults and parser argument.

# other keys for the parser state initialized at parser creation
# error_messages          # errors messages list used for error
#                         # reporting.

# A source information is an hash reference with the keys:
# line_nr        the line number.
# file_name      the file name, a binary string.
# macro          if in a macro expansion, the name of the macro.

# The input structure is an array, the first is the most recently included
# file.  The last element may correspond to a file if the parsing is done
# on a file, with parse_file, or hold pending text, if called on text.
# each element of the array is a hash reference.
#
# The keys are:
# for both text and file:
#  source_info         source information corresponding to the current file.
#  input_source_mark   source mark associated with the input (include file,
#                      macro or value expansion).
#
# for text:
#  th                  handle for text given in input or expansion text
#                      of value or macro.
#  value_flag          set if the text corresponds to a @value command
#                      expansion.
#  macro_name          set if the text corresponds to a new macro expansion.
#
# for a file:
#  fh                  filehandle for the file.

# The commands in initialization_overrides are not set in the document if
# set at the parser initialization.
my %initialization_overrides;

my @translation_commands = ('documentlanguage', 'documentscript',
                            'documentlanguagevariant');
foreach my $translation_cmdname (@translation_commands) {
  $initialization_overrides{$translation_cmdname} = 1;
}

my %nobrace_commands          = %Texinfo::Commands::nobrace_commands;
my %line_commands             = %Texinfo::Commands::line_commands;
my %brace_commands            = %Texinfo::Commands::brace_commands;
my %commands_args_number      = %Texinfo::Commands::commands_args_number;
my %contain_plain_text_commands = %Texinfo::Commands::contain_plain_text_commands;
my %contain_basic_inline_commands = %Texinfo::Commands::contain_basic_inline_commands;
my %block_commands            = %Texinfo::Commands::block_commands;
my %blockitem_commands        = %Texinfo::Commands::blockitem_commands;
my %close_paragraph_commands  = %Texinfo::Commands::close_paragraph_commands;
my %def_commands              = %Texinfo::Commands::def_commands;
my %def_alias_commands        = %Texinfo::Commands::def_alias_commands;
my %preformatted_commands     = %Texinfo::Commands::preformatted_commands;
my %math_commands             = %Texinfo::Commands::math_commands;
my %deprecated_commands       = %Texinfo::Commands::deprecated_commands;
my %root_commands             = %Texinfo::Commands::root_commands;
my %sectioning_heading_commands     = %Texinfo::Commands::sectioning_heading_commands;
my %ref_commands              = %Texinfo::Commands::ref_commands;
my %heading_spec_commands     = %Texinfo::Commands::heading_spec_commands;
my %in_heading_spec_commands  = %Texinfo::Commands::in_heading_spec_commands;
my %variadic_commands         = %Texinfo::Commands::variadic_commands;
my %default_index_commands    = %Texinfo::Commands::default_index_commands;
my %global_multiple_commands  = %Texinfo::Commands::global_commands;
my %global_unique_commands    = %Texinfo::Commands::global_unique_commands;
my %in_index_commands         = %Texinfo::Commands::in_index_commands;
my %explained_commands        = %Texinfo::Commands::explained_commands;
my %inline_format_commands    = %Texinfo::Commands::inline_format_commands;
my %index_entry_command_commands    = %Texinfo::Commands::index_entry_command_commands;

my %def_map                   = %Texinfo::Common::def_map;
my %def_aliases               = %Texinfo::Common::def_aliases;
my %all_commands              = %Texinfo::Common::all_commands;

my %encoding_name_conversion_map
                              = %Texinfo::Common::encoding_name_conversion_map;

# Keys are commmands, values are names of indices.  User-defined
# index commands are added dynamically.
my %command_index;

$command_index{'vtable'} = 'vr';
$command_index{'ftable'} = 'fn';

foreach my $index_command (keys(%default_index_commands)) {
  $command_index{$index_command} = $default_index_commands{$index_command};
}

# the type of index, fn: function, vr: variable, tp: type
my %index_type_def = (
 'fn' => ['deffn', 'deftypefn', 'deftypeop', 'defop'],
 'vr' => ['defvr', 'deftypevr', 'defcv', 'deftypecv' ],
 'tp' => ['deftp']
);

foreach my $index_type (keys %index_type_def) {
  foreach my $def (@{$index_type_def{$index_type}}) {
    $command_index{$def} = $index_type;
  }
}

foreach my $def_command(keys %def_map) {
  if (ref($def_map{$def_command}) eq 'HASH') {
    my ($real_command) = keys (%{$def_map{$def_command}});
    $command_index{$def_command} = $command_index{$real_command};
  }
  $command_index{$def_command.'x'} = $command_index{$def_command};
}


# could be moved to Texinfo::Common if needed more generally
# same order as in XS parser
my @set_flag_index_char_ignore = (
   ['txiindexbackslashignore', '\\'],
   ['txiindexhyphenignore', '-'],
   ['txiindexlessthanignore', '<'],
   ['txiindexatsignignore', '@'],
);

my %command_ignore_space_after;
foreach my $command ('anchor', 'hyphenation', 'caption', 'namedanchor',
                     'shortcaption', 'sortas', 'seeentry', 'seealso') {
  $command_ignore_space_after{$command} = 1;
}

# @-commands that should be at the beginning of a line
my %begin_line_commands;

foreach my $command ('node', 'end') {
  $begin_line_commands{$command} = $command;
}

foreach my $begin_line_command (keys(%line_commands)) {
  $begin_line_commands{$begin_line_command} = 1;
}

foreach my $not_begin_line_command ('comment', 'c', 'columnfractions',
                                    'item', 'subentry') {
  delete $begin_line_commands{$not_begin_line_command};
}

# default indices
my %index_names = %Texinfo::Commands::index_names;

# @-commands that do not start a paragraph
my %no_paragraph_commands = %Texinfo::Commands::no_paragraph_commands;

# does not include index commands
my %close_preformatted_commands = %close_paragraph_commands;
my %close_paragraph_not_preformatted = ('sp' => 1);
foreach my $no_close_preformatted(keys(%close_paragraph_not_preformatted)) {
  delete $close_preformatted_commands{$no_close_preformatted};
}

foreach my $block_command(keys(%block_commands)) {
  $begin_line_commands{$block_command} = 1;
}

# commands that may appear in commands containing plain text only
my %in_plain_text_commands;
foreach my $brace_command(keys(%brace_commands)) {
  $in_plain_text_commands{$brace_command} = 1
     if ($brace_commands{$brace_command} eq 'noarg'
         or $brace_commands{$brace_command} eq 'accent');
}
my %symbol_nobrace_commands;
foreach my $no_brace_command (keys(%nobrace_commands)) {
  if ($nobrace_commands{$no_brace_command} eq 'symbol'
      and !$in_heading_spec_commands{$no_brace_command}) {
    $symbol_nobrace_commands{$no_brace_command} = 1;
    $in_plain_text_commands{$no_brace_command} = 1;
  }
}
$in_plain_text_commands{'c'} = 1;
$in_plain_text_commands{'comment'} = 1;
$in_plain_text_commands{'U'} = 1;

# commands that may appear in any text argument, similar constraints
# as in paragraphs.
my %in_full_text_commands;
# start from all the brace commands
foreach my $command (keys(%brace_commands), keys(%symbol_nobrace_commands)) {
  $in_full_text_commands{$command} = 1;
}
# selected line and nobrace commands
foreach my $in_full_text_command ('c', 'comment', 'refill', 'subentry',
                         'columnfractions', 'set', 'clear', 'end') {
  $in_full_text_commands{$in_full_text_command} = 1;
}
# selected block commands
foreach my $block_command (keys(%block_commands)) {
  $in_full_text_commands{$block_command} = 1
    if ($block_commands{$block_command} eq 'conditional'
        or $block_commands{$block_command} eq 'format_raw');
}

# sort out brace commmands and setup command list appearing in more
# restricted context.

# those two commands are not allowed in any command except for @float */
delete $in_full_text_commands{'caption'};
delete $in_full_text_commands{'shortcaption'};

# commands that accept full text, but no block or top-level commands
my %contain_full_text_commands;
foreach my $brace_command (keys (%brace_commands)) {
  next if (exists($contain_plain_text_commands{$brace_command}));
  if ($brace_commands{$brace_command} eq 'style_code'
      or $brace_commands{$brace_command} eq 'style_other'
      or $brace_commands{$brace_command} eq 'style_no_code') {
    $contain_full_text_commands{$brace_command} = 1;
  }
}
foreach my $line_command ('center', 'exdent', 'item', 'itemx',
                          'nodedescription') {
  $contain_full_text_commands{$line_command} = 1;
}

# Fill the valid nestings hash.  The keys are the containing commands and
# the values arrays of commands that are allowed to occur inside those
# commands. All commands not in this hash are considered to accept anything.
# There are additional context tests, to make sure, for instance that we are
# testing @-commands on the block, line or node @-command line and not
# in the content.
my %default_valid_nestings;

foreach my $command (keys(%contain_plain_text_commands)) {
  $default_valid_nestings{$command} = \%in_plain_text_commands;
}

foreach my $command (keys(%contain_full_text_commands)) {
  $default_valid_nestings{$command} = \%in_full_text_commands;
}

# @this* commands should not appear in any line command except for
# page heading specification commands and can also appear in brace @-commands,
# on heading specification commands lines, such as indicatric @-commands.

foreach my $brace_command (keys (%brace_commands)) {
  if ($brace_commands{$brace_command} eq 'style_code'
      or $brace_commands{$brace_command} eq 'style_other'
      or $brace_commands{$brace_command} eq 'style_no_code') {

    # duplicate hash to avoid modifying shared structure
    $default_valid_nestings{$brace_command}
     = { %{$default_valid_nestings{$brace_command}} };

    foreach my $in_heading_spec (keys(%in_heading_spec_commands)) {
      $default_valid_nestings{$brace_command}->{$in_heading_spec} = 1;
    }
  }
}

# For _check_valid_nesting_context

my %in_basic_inline_commands = %in_full_text_commands;
foreach my $not_in_basic_inline_commands
              ('xref', 'ref', 'pxref', 'inforef', 'link',
               'titlefont', 'anchor', 'namedanchor', 'footnote', 'verb') {
  delete $in_basic_inline_commands{$not_in_basic_inline_commands};
}

foreach my $in_heading_spec (keys(%in_heading_spec_commands)) {
  $in_basic_inline_commands{$in_heading_spec} = 1;
}

my %contain_basic_inline_with_refs_commands = (%sectioning_heading_commands,
                                      %def_commands);
my %ok_in_basic_inline_with_refs_commands;
foreach my $permitted_command ('xref', 'ref', 'pxref', 'inforef', 'link') {
  $ok_in_basic_inline_with_refs_commands{$permitted_command} = 1;
}

my %not_in_region_commands;
foreach my $block_command (keys(%block_commands)) {
  $not_in_region_commands{$block_command} = 1
    if ($block_commands{$block_command} eq 'region');
}


# index names that cannot be set by the user.
my %forbidden_index_name = ();

foreach my $name (keys(%index_names)) {
  $forbidden_index_name{$name} = 1;
  if ($name =~ /^(.).$/) {
    $forbidden_index_name{$1} = 1;
  }
}

foreach my $other_forbidden_index_name ('info','ps','pdf','htm',
   'html', 'log','aux','dvi','texi','txi','texinfo','tex','bib') {
  $forbidden_index_name{$other_forbidden_index_name} = 1;
}

my %canonical_texinfo_encodings;
# Valid encodings as described in the Texinfo manual
foreach my $canonical_encoding ('us-ascii', 'utf-8', 'iso-8859-1',
                  'iso-8859-15', 'iso-8859-2', 'koi8-r', 'koi8-u') {
  $canonical_texinfo_encodings{$canonical_encoding} = 1;
}

my %begin_paragraph_contexts;
foreach my $begin_paragraph_context ('base') {
  $begin_paragraph_contexts{'ct_'.$begin_paragraph_context} = 1;
}

# can be modified through command-line, but not customization options
my %parser_document_state_configuration = (
  # parsed document parsing information still relevant after parsing
  'values' => {'txicommandconditionals' => 1},
                              # the key is the name, the value the @set name
                              # argument.
                              # The txicommandconditionals is a special value
                              # that is set to mark that @ifcommandnotdefined
                              # is implemented
);

# parser keys related to customization
# Set when initializing a parser, but never from command-line/init files
my %parser_inner_options = (
  'accept_internalvalue' => 0, # whether @txiinternalvalue should be added
                               # to the tree or considered invalid.
                               # currently set if called by gdt.
);

my %parser_document_parsing_options = (
   %Texinfo::Common::default_parser_customization_values,
   %parser_document_state_configuration,
   %parser_inner_options);



# Interface and internal functions for input management

# ALTIMP perl/Texinfo/ParserXS.pm
# initialization entry point.  Set up a parser.
# The last argument, optional, is a hash provided by the user to change
# the default values for what is present in %parser_document_parsing_options.
sub parser(;$) {
  my $conf = shift;

  my $parser_conf = dclone(\%parser_document_parsing_options);
  my $parser = {};
  bless $parser;

  # Copy conf from argument, only for keys of parser_document_parsing_options
  $parser->{'set'} = {};
  if (defined($conf)) {
    foreach my $key (keys(%$conf)) {
      if (exists($parser_document_parsing_options{$key})) {
        if (ref($conf->{$key}) ne '') {
          if ($key eq 'INCLUDE_DIRECTORIES') {
            $parser_conf->{$key}
              = [map {File::Spec->canonpath($_)} @{$conf->{$key}}];
          } else {
            $parser_conf->{$key} = dclone($conf->{$key});
          }
        } else {
          $parser_conf->{$key} = $conf->{$key};
        }
        if ($initialization_overrides{$key}) {
          $parser->{'set'}->{$key} = $parser_conf->{$key};
        }
      } else {
        warn "ignoring parser configuration value \"$key\"\n";
      }
    }
  }

  # Set to the parser initialization values.  Should not be modified
  # when parsing a document.  Used to get customization variables values
  # and also to initialize members of the parsing state.
  $parser->{'conf'} = $parser_conf;

  # This is not very useful in perl, but mimics the C code
  print STDERR "!!!!!!!!!!!!!!!! RESETTING THE PARSER !!!!!!!!!!!!!!!!!!!!!\n"
    if ($parser_conf->{'DEBUG'});

  # turn the array to a hash.
  $parser->{'expanded_formats_hash'} = {};
  if (defined($parser_conf->{'EXPANDED_FORMATS'})) {
    foreach my $expanded_format(@{$parser_conf->{'EXPANDED_FORMATS'}}) {
      $parser->{'expanded_formats_hash'}->{$expanded_format} = 1;
    }
  }

  return $parser;
}

sub _initialize_parsing($$) {
  my ($parser, $context) = @_;

  my $index_names;
  if (!$parser->{'conf'}->{'NO_INDEX'}) {
    $index_names = dclone(\%index_names);
  } else {
    # not needed, but not undef because it is exported to document
    $index_names = {};
  }

  my $document = Texinfo::Document::new_document($index_names);

  my $parser_state = dclone(\%parser_state_initialization);
  _push_context($parser_state, $context, undef);

  # initialize from conf.
  if ($parser->{'conf'}->{'values'}) {
    $parser_state->{'values'} = dclone($parser->{'conf'}->{'values'});
  }
  foreach my $translation_cmdname (@translation_commands) {
    if (defined($parser->{'conf'}->{$translation_cmdname})) {
      $parser_state->{$translation_cmdname}
        = $parser->{'conf'}->{$translation_cmdname};
    }
  }

  $parser_state->{'document'} = $document;

  # In gdt(), both NO_INDEX and NO_USER_COMMANDS are set and this has a sizable
  # effect on performance.

  if (!$parser->{'conf'}->{'NO_INDEX'}) {
    # Initialize command hash that are dynamically modified for index
    # commands.
    $parser_state->{'command_index'} = {%command_index};
    $parser_state->{'index_entry_commands'} = {%index_entry_command_commands};
  } else {
    # with NO_INDEX index entries are not set and most indices information
    # is not needed at all.
    # not needed
    #$parser_state->{'command_index'} = {};
    $parser_state->{'index_entry_commands'} = \%index_entry_command_commands;
  }

  if (!$parser->{'conf'}->{'NO_USER_COMMANDS'}) {
    # Initialize command hash that are dynamically modified for
    # definfoenclose, based on defaults.
    $parser_state->{'brace_commands'} = dclone(\%brace_commands);
    $parser_state->{'valid_nestings'} = dclone(\%default_valid_nestings);
  } else {
    # with NO_USER_COMMANDS, new commands are not defined (no user-defined
    # macros, alias, no new index commands).  Therefore, the default data can
    # be used as it won't be modified.
    $parser_state->{'brace_commands'} = \%brace_commands;
    $parser_state->{'valid_nestings'} = \%default_valid_nestings;
  }

  if ($parser->{'conf'}->{'NO_USER_COMMANDS'}
      or $parser->{'conf'}->{'NO_INDEX'}) {
    # with NO_USER_COMMANDS or NO_INDEX, new index commands are not defined.
    # Therefore, the default data can be used as it won't be modified.
    $parser_state->{'line_commands'} = \%line_commands;
    $parser_state->{'no_paragraph_commands'} = \%no_paragraph_commands;
    $parser_state->{'basic_inline_commands'} = \%contain_basic_inline_commands;
  } else {
    # Initialize command hash that are dynamically modified for index commands,
    # based on defaults.
    $parser_state->{'line_commands'} = dclone(\%line_commands);
    $parser_state->{'no_paragraph_commands'} = {%no_paragraph_commands};
    $parser_state->{'basic_inline_commands'} = {%contain_basic_inline_commands};
  }

  # We rely on parser state overriding the previous state information
  # in self, as documented in perldata:
  #   If a key appears more than once in the initializer list of a hash, the last occurrence wins
  %$parser = (%$parser, %$parser_state);
  return $document;
}

sub _new_text_input($$) {
  my ($text, $input_source_info) = @_;

  my $texthandle = do { local *FH };
  # In-memory scalar strings are considered a stream of bytes, so need
  # to encode/decode.
  $text = Encode::encode('utf-8', $text);
  # Could fail with error like
  # Strings with code points over 0xFF may not be mapped into in-memory file handles
  if (!open($texthandle, '<', \$text)) {
    my $error_message = $!;
    # Better die now than later reading on a closed filehandle.
    die "BUG? open on a reference failed: $error_message\n";
  }
  return {'th' => $texthandle,
          'input_source_info' => $input_source_info};
}

# Store $TEXT as a source for Texinfo content.
# $MACRO_name is the name of the macro expanded as text.  It should only
# be given if this is the text corresponds to a new macro expansion.
# If already within a macro expansion, but not from a macro expansion
# (from a value expansion, for instance), the macro name will be taken
# from the input stack.
# $VALUE_FLAG is the name of the value flag expanded as text.
sub _input_push_text($$$;$$) {
  my ($self, $text, $line_nr, $macro_name, $value_name) = @_;

  my $input_source_info = {'line_nr' => $line_nr};
  if (scalar(@{$self->{'input'}})) {
    if (exists($self->{'input'}->[0]->{'input_source_info'}->{'file_name'})) {
      $input_source_info->{'file_name'}
        = $self->{'input'}->[0]->{'input_source_info'}->{'file_name'};
    }
    # context macro expansion
    if (exists($self->{'input'}->[0]->{'input_source_info'}->{'macro'})) {
      $input_source_info->{'macro'}
        = $self->{'input'}->[0]->{'input_source_info'}->{'macro'};
    }
  }
  if (defined($macro_name) and $macro_name ne '') {
    # new macro expansion
    $input_source_info->{'macro'} = $macro_name;
  }
  if (not defined($value_name) and not defined($input_source_info->{'macro'})) {
    # this counteracts the increment that would follow from the next
    # call to _next_text.
    $input_source_info->{'line_nr'} -= 1;
  }
  my $text_input = _new_text_input($text, $input_source_info);
  $text_input->{'value_flag'} = $value_name if (defined($value_name));
  # only set for new macro expansion
  $text_input->{'macro_name'} = $macro_name if (defined($macro_name));
  unshift @{$self->{'input'}}, $text_input;
}

# push text sharing the same input_source_info as current top input
sub _input_pushback_text($$;$) {
  my ($self, $text, $line_nr) = @_;

  if (defined($text) and $text ne '') {
    my $text_input = _new_text_input($text,
                          $self->{'input'}->[0]->{'input_source_info'});
    unshift @{$self->{'input'}}, $text_input;
    $text_input->{'input_source_info'}->{'line_nr'} -= 1
      unless(defined($text_input->{'input_source_info'}->{'macro'}));
  }
}

# entry point for text fragments.
# Used in some tests.
sub parse_piece($$;$) {
  my ($self, $text, $line_nr) = @_;

  return undef if (!defined($text) or !defined($self));

  $line_nr = 1 if (not defined($line_nr));

  my $document = _initialize_parsing($self, 'ct_base');

  _input_push_text($self, $text, $line_nr);

  my $before_node_section
     = _setup_document_root_and_before_node_section();
  _parse_texi($self, $before_node_section);

  return $document;
}

sub parse_string($$;$) {
  my ($self, $text, $line_nr) = @_;

  return undef if (!defined($text) or !defined($self));

  $line_nr = 1 if (not defined($line_nr));

  my $document = _initialize_parsing($self, 'ct_line');

  _input_push_text($self, $text, $line_nr);

  my $root = Texinfo::TreeElement::new({'type' => 'root_line'});
  _parse_texi($self, $root);

  # add the errors to the Parser error_messages as there is no document
  # returned to get the errors from.
  if (!exists($self->{'error_messages'})) {
    $self->{'error_messages'} = [];
  }
  push @{$self->{'error_messages'}},
         splice(@{$document->{'parser_error_messages'}});

  return $document->tree();
}

sub parse_text($$;$) {
  my ($self, $text, $line_nr) = @_;

  return undef if (!defined($text) or !defined($self));

  $line_nr = 1 if (not defined($line_nr));

  my $document = _initialize_parsing($self, 'ct_base');

  _input_push_text($self, $text, $line_nr);

  _parse_texi_document($self);

  return $document;
}

# Cannot always do that right after parsing, because get_parser_info, which
# can be called later on, uses document.  So it is up to the user.
# No need to call to reset the parser, this is rather to have Perl release
# memory when the parser is destroyed.
# Remove cycles only
sub release($) {
  my $self = shift;

  delete $self->{'document'};
  # point to elements
  $self->{'macros'} = {};
  #find_cycle($self);
}

# $INPUT_FILE_PATH the name of the opened file should be a binary string.
# Returns binary strings too.
sub _input_push_file($$;$) {
  my ($self, $input_file_path, $file_name_encoding) = @_;

  my $filehandle = do { local *FH };
  if (!open($filehandle, $input_file_path)) {
    return 0, $!;
  }

  # to be able to change the encoding in the midst of reading a file,
  # the file is opened in binary mode, no decoding is done on the file
  # descriptor, but decoding is done after reading.
  #
  # The reason why it must be done so is that there is no possibility
  # to avoid buffering for the input.  Therefore some of the input file
  # is always read in advance.  Decoding using layers on the input file
  # descriptor by setting, each time @documentencoding is seen
  #   binmode($filehandle, ":encoding($encoding)")
  # will fail, as the input file has already been read and the previous
  # layer has already been used to decode when the encoding is changed.
  # This is tested in the formats_encodings multiple_include_encodings
  # test.
  binmode($filehandle);

  my $file_input = {
       'input_source_info' => {
          # binary
          'file_name' => $input_file_path,
          'line_nr' => 0,
       },
       'fh' => $filehandle,
    };
  $file_input->{'file_input_encoding'} = $self->{'input_file_encoding'}
    if (defined($self->{'input_file_encoding'}));

  $file_input->{'file_name_encoding'} = $file_name_encoding
       if (defined($file_name_encoding));
  unshift @{$self->{'input'}}, $file_input;

  return 1, undef;
}

# ALTIMP C/main/build_perl_info.c pass_global_info
# ALTIMP C/parsetexi/parser.c get_parser_info
# With XS, we want to avoid passing data requiring building the Perl
# Texinfo tree, therefore we set textual information based on commands in
# 'global_info' in XS code, and also here to have the same interface.
# Note that less is set in pure C code, because there is no such
# constraint, the tree is always available and can be accessed directly from
# set_document_options, therefore they are not in global_info fields.
sub _get_parser_info($) {
  my $self = shift;

  my $document = $self->{'document'};

  my $global_commands = $document->{'commands_info'};

  # information based on commands commonly needed.
  if (exists($global_commands->{'novalidate'})) {
    $document->{'global_info'}->{'novalidate'} = 1;
  }

  if (exists($global_commands->{'setfilename'})
      and exists($global_commands->{'setfilename'}->{'extra'})
      and defined($global_commands->{'setfilename'}->{'extra'}->{'text_arg'})) {
    $document->{'global_info'}->{'setfilename'}
      = $global_commands->{'setfilename'}->{'extra'}->{'text_arg'};
  }

  if (exists($global_commands->{'language_commands'})) {
    foreach my $element (@{$global_commands->{'language_commands'}}) {
      last if (!Texinfo::Common::in_preamble($element));
      if ($element->{'cmdname'} eq 'documentlanguagevariant') {
        my $language_variants
         = Texinfo::Common::documentlanguagevariant_variants($element);
        push @{$document->{'global_info'}->{'preamble_lang_cmd'}},
              [$element->{'cmdname'}, $language_variants];
      } elsif (exists($element->{'extra'})
               and exists($element->{'extra'}->{'text_arg'})) {
        push @{$document->{'global_info'}->{'preamble_lang_cmd'}},
              [$element->{'cmdname'}, $element->{'extra'}->{'text_arg'}];
      }
    }
  }
}

# parse a texi file
# $INPUT_FILE_PATH is the name of the parsed file and should be a binary string.
sub parse_file($$) {
  my ($self, $input_file_path) = @_;

  return undef if (!defined($self));

  my $document = _initialize_parsing($self, 'ct_base');

  my ($status, $error_message)
    = _input_push_file($self, $input_file_path);

  my ($file_name, $directories, $suffix) = fileparse($input_file_path);

  $document->{'global_info'}->{'input_file_name'} = $file_name;
  $document->{'global_info'}->{'input_directory'} = $directories;

  if (!$status) {
    my $decoded_input_file_path = $input_file_path;
    my $encoding = $self->{'conf'}->{'COMMAND_LINE_ENCODING'};
    if (defined($encoding)) {
      $decoded_input_file_path = decode($encoding, $input_file_path);
    }
    push @{$document->{'parser_error_messages'}},
      Texinfo::Report::document_error(
                                    sprintf(__("could not open %s: %s"),
                                  $decoded_input_file_path, $error_message));
    return $document;
  }

  _parse_texi_document($self);

  return $document;
}

sub _rearrange_tree_beginning($$) {
  my ($document, $before_node_section) = @_;

  # Put everything before @setfilename in before_beginning, adding a
  # before_beginning element if needed
  my $setfilename = $document->global_commands_information()->{'setfilename'};
  if (defined($setfilename) and exists($before_node_section->{'contents'})) {
    # setfilename index
    my $i = 0;
    my $i_beginning = 0;
    for (; $i < scalar(@{$before_node_section->{'contents'}}); $i++) {
      my $content = $before_node_section->{'contents'}->[$i];
      if ($content->{'type'} eq 'before_beginning') {
        $i_beginning = $i + 1;
      } elsif (exists($content->{'cmdname'})
          and $content->{'cmdname'} eq 'setfilename') {
        last;
      }
    }
    # setfilename itself remains in the same element.
    if ($i > $i_beginning
        and $i < scalar(@{$before_node_section->{'contents'}})) {
      my $e_before_beginning;
      my @moved = splice(@{$before_node_section->{'contents'}},
                         $i_beginning, $i - $i_beginning);
      my $before_setfilename;
      if ($i_beginning == 0) {
        $e_before_beginning
          = Texinfo::TreeElement::new({'type' => 'before_beginning',
                                 'parent' => $before_node_section,});
        unshift (@{$before_node_section->{'contents'}},
                    $e_before_beginning);
      } else {
        $e_before_beginning
          = $before_node_section->{'contents'}->[$i_beginning -1];
      }
      push @{$e_before_beginning->{'contents'}}, @moved;

      foreach my $content (@moved) {
        $content->{'parent'} = $e_before_beginning
          if (exists($content->{'parent'}));
      }
    }
  }

  # add a preamble for informational commands.  Add it even if empty.
  my $informational_preamble
    = Texinfo::TreeElement::new({'type' => 'preamble',
                                 'parent' => $before_node_section,});
  # index of the first element of the preamble
  my $first_idx = 0;
  if (exists($before_node_section->{'contents'})) {
    # index following the last element index of the preamble
    my $i = 0;
    for (; $i < scalar(@{$before_node_section->{'contents'}}); $i++) {
      my $content = $before_node_section->{'contents'}->[$i];
      if ($content->{'type'} eq 'before_beginning') {
        $first_idx = $i +1;
      } elsif ($content->{'type'} eq 'paragraph'
               or (exists($content->{'cmdname'}) and
                   not $Texinfo::Commands::preamble_commands{
                                              $content->{'cmdname'}})) {
        last;
      }
    }
    if ($first_idx < scalar(@{$before_node_section->{'contents'}})
        and $i > $first_idx) {
      my @moved = splice(@{$before_node_section->{'contents'}},
                               $first_idx, $i - $first_idx);
      $informational_preamble->{'contents'} = \@moved;
      foreach my $content (@moved) {
        $content->{'parent'} = $informational_preamble
          if (exists($content->{'parent'}));
      }
    }
  }
  splice(@{$before_node_section->{'contents'}}, $first_idx, 0,
         $informational_preamble);
}

sub _parse_texi_document($) {
  my $self = shift;

  my $before_node_section
     = _setup_document_root_and_before_node_section();

  my $source_info;

  # put the empty lines and the \input line in a container at the beginning
  my $e_before_beginning;
  while (1) {
    my $line;
    ($line, $source_info) = _next_text($self);
    last if (!defined($line));
    # non ascii spaces do not start content
    if ($line =~ /^ *\\input/ or $line =~ /^\s*$/) {
      if (not defined($e_before_beginning)) {
        $e_before_beginning
          = Texinfo::TreeElement::new({'type' => 'before_beginning',
                        'contents' => [], 'parent' => $before_node_section });
        push @{$before_node_section->{'contents'}}, $e_before_beginning;
      }
      my $type;
      if ($line =~ /^\s*$/) {
        $type = 'empty_line';
      } else {
        $type = 'raw';
      }
      push @{$e_before_beginning->{'contents'}},
          Texinfo::TreeElement::new({'text' => $line, 'type' => $type,});
    } else {
      # This line is not part of the before_beginning element.
      # Shove back into input stream.
      _input_pushback_text($self, $line);
      last;
    }
  }

  my $document = _parse_texi($self, $before_node_section);

  _rearrange_tree_beginning($document, $before_node_section);

  _get_parser_info($self);

  return $document;
}

sub errors($) {
  my $self = shift;

  my $errors_output;
  if (exists($self->{'error_messages'})) {
    $errors_output = [splice(@{$self->{'error_messages'}})];
  } else {
    $errors_output = [];
  }

  return $errors_output;
}

# Following are the internal parsing subroutines.  The most important are
#
# _parse_texi:                main entry point, loop on input lines.
# _process_remaining_on_line: the main parser loop.
# _end_line:                  called at an end of line.  Handling of
#                             @include lines is done here.
# _next_text:                 present the next text fragment, from
#                             pending text or line.

# context stack functions
sub _push_context($$$) {
  my ($self, $context, $command) = @_;

  push @{$self->{'context_stack'}}, $context;
  push @{$self->{'context_command_stack'}}, $command;
}

# if needed it could be possible to guard against removing first 'ct_base'
# context.
sub _pop_context($$$$;$) {
  my ($self, $expected_contexts, $source_info, $current, $message) = @_;

  my $popped_context = pop @{$self->{'context_stack'}};
  if (not grep {$_ eq $popped_context} @$expected_contexts) {
    my $error_message = "context $popped_context instead of "
         .join(" or ", @$expected_contexts);
    $error_message .= "; $message" if (defined($message));
    _bug_message($self, $error_message, $source_info, $current);
    cluck;
    die;
  }
  my $popped_command = pop @{$self->{'context_command_stack'}};
}

sub _get_context_stack($) {
  my $self = shift;

  my @context_stack = @{$self->{'context_stack'}};
  return @context_stack;
}

sub _top_context($) {
  my $self = shift;

  return $self->{'context_stack'}->[-1];
}

# find first non undef command
sub _current_context_command($) {
  my $self = shift;

  for (my $i = scalar(@{$self->{'context_command_stack'}}) -1; $i > 0; $i--) {
    if (defined($self->{'context_command_stack'}->[$i])) {
      return $self->{'context_command_stack'}->[$i];
    }
  }
  return undef;
}

# register warnings and errors
sub _line_warn($$$;$) {
  my ($self, $text, $error_location_info, $continuation) = @_;

  if (!defined($error_location_info)) {
    cluck("BUG: _line_warn: error_location_info undef");
    return;
  }

  my $error_messages = $self->{'document'}->{'parser_error_messages'};
  push @{$error_messages},
    Texinfo::Report::line_warn($text,
                         $error_location_info, $continuation,
                         $self->{'conf'}->{'DEBUG'});
}

sub _line_error($$$;$) {
  my ($self, $text, $error_location_info, $continuation) = @_;

  if (!defined($error_location_info)) {
    cluck("BUG: line_error: error_location_info undef");
    return;
  }

  my $error_messages = $self->{'document'}->{'parser_error_messages'};
  push @{$error_messages},
   Texinfo::Report::line_error($text, $error_location_info,
                               $continuation, $self->{'conf'}->{'DEBUG'});
}

# Format a bug message
sub _bug_message($$;$$) {
  my ($self, $message, $source_info, $current) = @_;

  my $line_message = '';
  if ($source_info) {
    my $file_name;
    if (defined($source_info->{'file_name'})) {
      $file_name = $source_info->{'file_name'};
    } else {
      $file_name = '';
    }
    $line_message
      = "last location: $file_name:$source_info->{'line_nr'}";
    if (defined($source_info->{'macro'})) {
      $line_message .= " (possibly involving $source_info->{'macro'})";
    }
    $line_message .= "\n";
  }
  my @context_stack = _get_context_stack($self);
  my $message_context_stack = "context_stack: (@context_stack)\n";
  my $current_element_message = '';
  if (defined($current)) {
    $current_element_message = "current: "
                    .Texinfo::Common::debug_print_element($current);
  }
  warn "You found a bug: $message\n\n".
       "Additional information:\n".
       $line_message.$message_context_stack.$current_element_message;
}

sub _register_global_command($$$;$) {
  my ($self, $current, $source_info, $cmdname) = @_;

  my $document = $self->{'document'};

  my $command_name;
  if (defined($cmdname)) {
    $command_name = $cmdname;
  } else {
    $command_name = $current->{'cmdname'};
  }

  if ($command_name eq 'summarycontents') {
    $command_name = 'shortcontents';
  }
  if ($global_multiple_commands{$command_name}) {
    push @{$document->{'commands_info'}->{$command_name}}, $current;
    $current->{'source_info'} = $source_info
       if (!exists($current->{'source_info'}));
    $current->{'extra'} = {} if (!exists($current->{'extra'}));
    $current->{'extra'}->{'global_command_number'}
      = scalar(@{$document->{'commands_info'}->{$command_name}});
    return 1;
  } elsif ($global_unique_commands{$command_name}) {
    $current->{'source_info'} = $source_info
      if (!exists($current->{'source_info'}));
    # setfilename ignored in an included file
    if ($command_name eq 'setfilename'
        and _in_include($self)) {
    } elsif (exists($document->{'commands_info'}->{$command_name})) {
      if ($command_name ne $current->{'cmdname'}) {
        _line_warn($self, sprintf(__('multiple %s (@%s)'),
                       $command_name, $current->{'cmdname'}), $source_info);
      } else {
        _line_warn($self, sprintf(__('multiple @%s'),
                                $command_name), $source_info);
      }
    } else {
      $document->{'commands_info'}->{$command_name} = $current;
    }
    return 1;
  }
  return 0;
}

# $ELEMENT should be the parent container.
sub _register_source_mark($$$) {
  my ($self, $element, $source_mark) = @_;

  if (!exists($source_mark->{'counter'})) {
    my $counter_name = $source_mark->{'sourcemark_type'};
    if (!exists($self->{'source_mark_counters'}->{$counter_name})) {
      $self->{'source_mark_counters'}->{$counter_name} = 0;
    }
    $self->{'source_mark_counters'}->{$counter_name} += 1;
    $source_mark->{'counter'}
      = $self->{'source_mark_counters'}->{$counter_name};
  }
  _place_source_mark($self, $element, $source_mark);
}

sub _debug_show_source_mark($) {
  my $source_mark = shift;
  return "$source_mark->{'sourcemark_type'} c: "
   .(exists($source_mark->{'counter'}) ? $source_mark->{'counter'}: 'UNDEF')
    ." p: ".(exists($source_mark->{'position'})
             ? $source_mark->{'position'}: 0)." "
     .(exists($source_mark->{'status'}) ? $source_mark->{'status'}: 'UNDEF');
}

# $ELEMENT should be the parent container.
# The source mark is put in the last content.
sub _place_source_mark($$$) {
  my ($self, $element, $source_mark) = @_;

  # for debug
  my $add_element_string = 'no-add';
  $source_mark->{'position'} = 0;
  # the element that holds the source mark
  my $mark_element;
  if (exists($element->{'cmdname'})
      and exists($self->{'brace_commands'}->{$element->{'cmdname'}})) {
    # can only be before the opening brace
    my $argument;
    if (!exists($element->{'contents'})) {
      $argument = Texinfo::TreeElement::new({'type' => 'argument',
                           'contents' => [], 'parent' => $element});
      push @{$element->{'contents'}}, $argument;
      push @{$argument->{'contents'}},
       Texinfo::TreeElement::new({'text' => '',
                                  'type' => 'ignorable_space'});
      $add_element_string = 'add';
    } else {
      $argument = $element->{'contents'}->[0];
      $source_mark->{'position'}
        = length($argument->{'contents'}->[0]->{'text'});
    }
    $mark_element = $argument->{'contents'}->[0];
  } elsif (exists($element->{'contents'})) {
    my $current = $element->{'contents'}->[-1];
    if ($current->{'type'} eq 'arguments_line') {
      $mark_element = $current->{'contents'}->[-1];
    } else {
      $mark_element = $current;
    }
    # if there is no text, the source mark is supposed to be
    # at the end of/after the element
    if (exists($mark_element->{'text'}) and $mark_element->{'text'} ne '') {
      $source_mark->{'position'} = length($mark_element->{'text'});
    }
  } else {
    # add an empty element only used for source marks
    # 'text' is here to have merge_text work as expected
    $mark_element
      = Texinfo::TreeElement::new({'text' => '', 'type' => 'normal_text'});
    $element->{'contents'} = [] unless (exists($element->{'contents'}));
    push @{$element->{'contents'}}, $mark_element;
    $add_element_string = 'add';
  }
  if ($source_mark->{'position'} == 0) {
    delete $source_mark->{'position'};
  }

  print STDERR "MARK "._debug_show_source_mark($source_mark)
   ." $add_element_string ".Texinfo::Common::debug_print_element($mark_element)
      .' '.Texinfo::Common::debug_print_element($element)."\n"
        if ($self->{'conf'}->{'DEBUG'});

  if (!exists($mark_element->{'source_marks'})) {
    $mark_element->{'source_marks'} = [];
  }
  push @{$mark_element->{'source_marks'}}, $source_mark;
}

sub _transfer_source_marks($$) {
  my ($from_e, $element) = @_;

  if (!defined($from_e)) {confess()};

  if (exists($from_e->{'source_marks'})) {
    if (!exists($element->{'source_marks'})) {
      $element->{'source_marks'} = [];
    }
    push @{$element->{'source_marks'}}, @{$from_e->{'source_marks'}};
    delete $from_e->{'source_marks'};
  }
}


my %spaces_protection = (
                  "\n" => '\\n',
                  "\t" => '\\t',
                  "\f" => '\\f',
);

sub _debug_protect_eol($) {
  my $line = shift;

  $line =~ s/([\n\t\f])/$spaces_protection{$1}/ge;
  return $line;
}

# parse a @macro line
sub _parse_macro_command_line($$$$$;$) {
  my ($self, $command, $line, $parent, $source_info) = @_;

  my $macro
    = Texinfo::TreeElement::new({'cmdname' => $command, 'parent' => $parent,
                                 'type' => 'normal_command',
                                 'source_info' => $source_info });
  my $arguments
    = Texinfo::TreeElement::new({'type' => 'arguments_line',
                                 'parent' => $macro});
  $macro->{'contents'} = [$arguments];

  # either the macro name, or the full line in case of error
  my $macro_argument
    = Texinfo::TreeElement::new({'type' => 'argument',
                                 'parent' => $arguments,
                                 'contents' => []});
  $arguments->{'contents'} = [$macro_argument];

  # REMACRO
  my $macro_name;
  my $leading_spaces;
  if ($line =~ s/^(\s+)([[:alnum:]][[:alnum:]_-]*)//) {
    $leading_spaces = $1;
    $macro_name = $2;
  } else {
    _line_error($self, sprintf(
               __("\@%s requires a name"), $command), $source_info);
    push @{$macro_argument->{'contents'}},
        Texinfo::TreeElement::new({'type' => 'raw', 'text' => $line});
    return $macro;
  }

  push @{$macro_argument->{'contents'}},
          Texinfo::TreeElement::new({'type' => 'ignorable_space',
                                    'text' => $leading_spaces}),
          Texinfo::TreeElement::new({'type' => 'raw',
                                     'text' => $macro_name});

  if ($line ne '' and $line !~ /^([{@]|\s)/) {
    _line_error($self, sprintf(
                  __("bad name for \@%s"), $command), $source_info);
    my $remaining
     = Texinfo::TreeElement::new({'type' => 'argument',
                                 'parent' => $arguments,
                                 'contents' => [
        Texinfo::TreeElement::new({'type' => 'raw', 'text' => $line})
     ]});
    push @{$arguments->{'contents'}}, $remaining;
    return $macro;
  }

  $macro->{'extra'} = {'macro_name' => $macro_name};
  print STDERR "MACRO \@$command $macro_name\n"
                         if ($self->{'conf'}->{'DEBUG'});

  my $args_def = $line;
  if ($args_def =~ s/^(\s+)//) {
    push @{$macro_argument->{'contents'}},
     Texinfo::TreeElement::new({'type' => 'ignorable_space',
                                'text' => $1});
  }

  my @args;
  my $line_arg;
  if ($args_def =~ s/^{(\s*(.*?)\s*)}//) {
    @args = split(/,/, $1);
    $line_arg = Texinfo::TreeElement::new({'type' => 'argument',
                                           'parent' => $arguments,
                                           'contents' => [
           Texinfo::TreeElement::new({'type' => 'ignorable_delimiter',
                                      'text' => '{'})
          ]});
    push @{$arguments->{'contents'}}, $line_arg;
  }

  my $invalid_syntax;
  my @formal_args;
  for (my $i = 0; $i < scalar(@args); $i++) {
    my $arg = $args[$i];
    my $formal_arg;
    if ($i != 0) {
      $line_arg = Texinfo::TreeElement::new({'type' => 'argument',
                                             'parent' => $arguments,
                                             'contents' => [
           Texinfo::TreeElement::new({'type' => 'ignorable_delimiter',
                                      'text' => ','})
          ]});
      push @{$arguments->{'contents'}}, $line_arg;
    }
    if ($arg =~ s/^(\s+)//) {
      push @{$line_arg->{'contents'}},
         Texinfo::TreeElement::new({'type' => 'ignorable_space',
                                    'text' => $1});
    }
    my $trailing_space;
    if ($arg =~ s/(\s+)$//) {
      $trailing_space = $1;
    }
    if ($arg =~ /^([\w\-]+)$/) {
      $formal_arg = $1;
    }
    if ($arg ne '') {
      push @{$line_arg->{'contents'}},
         Texinfo::TreeElement::new({'type' => 'raw', 'text' => $arg});
    }
    if (defined($trailing_space)) {
      push @{$line_arg->{'contents'}},
         Texinfo::TreeElement::new({'type' => 'ignorable_space',
                                    'text' => $trailing_space});
    }
    if (!defined($formal_arg)) {
      # TODO give the argument number ($i + 1)?
      _line_error($self, sprintf(__("bad or empty \@%s formal argument: %s"),
                                 $command, $arg), $source_info);
      $invalid_syntax = 1;
    } else {
      push @formal_args, $formal_arg;
    }
  }

  if (defined($line_arg)) {
    push @{$line_arg->{'contents'}},
        Texinfo::TreeElement::new({'type' => 'ignorable_delimiter',
                                   'text' => '}'});
    if ($args_def =~ s/^(\s+)//) {
      push @{$line_arg->{'contents'}},
          Texinfo::TreeElement::new({'type' => 'ignorable_space',
                                      'text' => $1});
    }
  }

  # accept an @-command after the arguments in case there is a @c or
  # @comment
  if ($args_def =~ /^\s*[^\@]/) {
    my $no_eol_args = $args_def;
    chomp ($no_eol_args);
    _line_error($self, sprintf(__("bad syntax for \@%s argument: %s"),
                               $command, $no_eol_args),
                       $source_info);
    $invalid_syntax = 1;
  }

  if ($args_def ne '') {
    if (!defined($line_arg)) {
      $line_arg = Texinfo::TreeElement::new({'type' => 'argument',
                                             'parent' => $arguments,
                                             'contents' => []});
      push @{$arguments->{'contents'}}, $line_arg;
    }
    push @{$line_arg->{'contents'}},
      Texinfo::TreeElement::new({'type' => 'ignorable_delimiter',
                                 'text' => $args_def});
  }

  if (!$invalid_syntax) {
    $macro->{'extra'}->{'formal_args'} = \@formal_args;
  }

  return $macro;
}

# return true if in a context where paragraphs are to be started.
sub _in_begin_paragraph($$) {
  # we want to avoid
  # brace_arg (also in ct_math), root_line (ct_line),
  # paragraphs (ct_paragraph), line_arg (ct_line, ct_def), balanced_braces
  # (only in ct_math, ct_rawpreformatted, ct_inlineraw),
  # preformatted (ct_preformatted).
  my ($self, $current) = @_;
  return ($begin_paragraph_contexts{_top_context($self)}
          and not ($current->{'type'} eq 'argument'
                   and exists($self->{'brace_commands'}->{
                                $current->{'parent'}->{'cmdname'}})
                   and $self->{'brace_commands'}->{
                    $current->{'parent'}->{'cmdname'}} ne 'context'));
}

# start a paragraph.
sub _begin_paragraph($$) {
  my ($self, $current) = @_;

  # find whether an @indent precedes the paragraph
  my $indent;
  if (exists($current->{'contents'})) {
    my $index = scalar(@{$current->{'contents'}}) -1;
    while ($index >= 0
          and !($current->{'contents'}->[$index]->{'type'} eq 'empty_line'
                or $current->{'contents'}->[$index]->{'type'} eq 'paragraph')
          and !(exists($current->{'contents'}->[$index]->{'cmdname'})
                and $close_paragraph_commands
                         {$current->{'contents'}->[$index]->{'cmdname'}})) {
      my $cmdname = $current->{'contents'}->[$index]->{'cmdname'};
      if (defined($cmdname)
          and ($cmdname eq 'indent' or $cmdname eq 'noindent')) {
        if ($cmdname eq 'indent') {
          $indent = 'paragraph_indent';
        } else {
          $indent = 'paragraph_noindent';
        }
        last;
      }
      $index--;
    }
  }
  push @{$current->{'contents'}},
    Texinfo::TreeElement::new(
          { 'type' => 'paragraph', 'parent' => $current });
  $current = $current->{'contents'}->[-1];
  if ($indent) {
    $current->{'extra'} = {$indent => 1};
  }
  _push_context($self, 'ct_paragraph', undef);
  print STDERR "PARAGRAPH\n" if ($self->{'conf'}->{'DEBUG'});
  return $current;
}

sub _begin_preformatted($$) {
  my ($self, $current) = @_;

  if (_top_context($self) eq 'ct_preformatted') {
    push @{$current->{'contents'}},
          Texinfo::TreeElement::new({ 'type' => 'preformatted',
                                      'parent' => $current });
    $current = $current->{'contents'}->[-1];
    print STDERR "PREFORMATTED\n" if ($self->{'conf'}->{'DEBUG'});
  }
  return $current;
}

# wrapper around _line_warn.  Set source_info to be the source_info of
# the command, corresponding to the opening of the command.
# Call _line_warn with sprintf if needed.
sub _command_warn($$$;@) {
  my $self = shift;
  my $current = shift;
  my $message = shift;

  if (@_) {
    _line_warn($self, sprintf($message, @_), $current->{'source_info'});
  } else {
    _line_warn($self, $message, $current->{'source_info'});
  }
}

sub _command_error($$$;@) {
  my $self = shift;
  my $current = shift;
  my $message = shift;

  if (@_) {
    _line_error($self, sprintf($message, @_), $current->{'source_info'});
  } else {
    _line_error($self, $message, $current->{'source_info'});
  }
}

# register error messages, but otherwise doesn't do much more than
# deleting remaining_args and returning $_[1]->{'parent'}
sub _close_brace_command($$$;$$$) {
  my ($self, $current, $source_info, $closed_block_command,
      $interrupting_command, $missing_brace) = @_;

  delete $current->{'remaining_args'};

  if ($self->{'brace_commands'}->{$current->{'cmdname'}} eq 'context') {
    my $expected_context = 'ct_base';
    _pop_context($self, [$expected_context], $source_info, $current);

    $self->{'nesting_context'}->{'footnote'} -= 1
      if ($current->{'cmdname'} eq 'footnote');
    $self->{'nesting_context'}->{'caption'} -= 1
      if ($current->{'cmdname'} eq 'caption'
        or $current->{'cmdname'} eq 'shortcaption');
  } elsif ($current->{'cmdname'} eq 'inlineraw') {
    _pop_context($self, ['ct_inlineraw'], $source_info, $current,
                 ' inlineraw');
  } elsif ($math_commands{$current->{'cmdname'}}) {
    _pop_context($self, ['ct_math'], $source_info, $current);
  }

  # args are always set except in cases of bogus brace @-commands
  # without argument, maybe only at the end of a document.
  #die ("$current->{'cmdname'} no args\n") if (!$current->{'contents'});

  if (defined($self->{'basic_inline_commands'})
      and $self->{'basic_inline_commands'}->{$current->{'cmdname'}}) {
    my $popped = pop @{$self->{'nesting_context'}->{'basic_inline_stack'}};
    if (!defined($popped)) {
      print STDERR "BUG: popped basic_inline_commands command "
                          ."stack empty: $current->{'cmdname'}\n";
    } elsif ($popped ne $current->{'cmdname'}) {
      print STDERR "BUG: popped basic_inline_commands "
                       ."'$popped': $current->{'cmdname'}\n";
    }
  }

  my $verb_delimiter;
  if ($current->{'cmdname'} eq 'verb') {
    $verb_delimiter = Texinfo::Common::get_verb_delimiter($current);
  }

  if (defined($verb_delimiter)) {
    if ($missing_brace) {
      foreach my $content (@{$current->{'contents'}}) {
        if ($content->{'type'} eq 'argument') {
          push @{$content->{'contents'}},
            Texinfo::TreeElement::new({'text' => $verb_delimiter,
                                    'type' => 'ignorable_delimiter'});
        }
      }

      _command_error($self, $current,
         __("\@%s missing closing delimiter sequence: %s}"),
            $current->{'cmdname'}, $verb_delimiter);
    }
  } else {
    if (defined($closed_block_command)) {
      _command_error($self, $current,
        __("\@end %s seen before \@%s closing brace"),
                  $closed_block_command, $current->{'cmdname'});
    } elsif (defined($interrupting_command)) {
      _command_error($self, $current,
        __("\@%s seen before \@%s closing brace"),
                  $interrupting_command, $current->{'cmdname'});
    } elsif ($missing_brace) {
      _command_error($self, $current,
        __("\@%s missing closing brace"), $current->{'cmdname'});
    }
  }
  $current = $current->{'parent'};
  return $current;
}

sub _in_preformatted_context_not_menu($) {
  my $self = shift;

  for (my $i = scalar(@{$self->{'context_command_stack'}}) -1; $i > 0; $i--) {
    my $context = $self->{'context_stack'}->[$i];
    # allow going through line context, for @*table to find the
    # outside context, and also assuming that they are in the same context
    # in term of preformatted.  Maybe def could be traversed too.
    if ($context ne 'ct_line' and $context ne 'ct_preformatted') {
      return 0;
    }
    my $command_name = $self->{'context_command_stack'}->[$i];
    if (defined($command_name)
        and (not $block_commands{$command_name} eq 'menu')
        and $context eq 'ct_preformatted') {
      return 1;
    }
  }
  return 0;
}

sub _kbd_formatted_as_code($) {
  my $self = shift;

  if ($self->{'kbdinputstyle'} eq 'code') {
    return 1;
  } elsif ($self->{'kbdinputstyle'} eq 'example') {
    if (_in_preformatted_context_not_menu($self)) {
      return 0;
    } else {
      return 1;
    }
  }
  return 0;
}

sub _in_paragraph($$) {
  my ($self, $current) = @_;

  while (exists($current->{'parent'})
         and exists($current->{'parent'}->{'cmdname'})
         and exists($self->{'brace_commands'}
                                      ->{$current->{'parent'}->{'cmdname'}})
         and $self->{'brace_commands'}
                           ->{$current->{'parent'}->{'cmdname'}} ne 'context') {
    $current = $current->{'parent'}->{'parent'};
  }
  if ($current->{'type'} eq 'paragraph') {
    return 1;
  } else {
    return 0;
  }
}

# close brace commands that don't set a new context (ie not @caption, @footnote)
sub _close_all_style_commands($$$;$$) {
  my ($self, $current, $source_info, $closed_block_command,
      $interrupting_command) = @_;

  while (exists($current->{'parent'})
         and exists($current->{'parent'}->{'cmdname'})
         and exists($self->{'brace_commands'}
                                      ->{$current->{'parent'}->{'cmdname'}})
         and $self->{'brace_commands'}
                           ->{$current->{'parent'}->{'cmdname'}} ne 'context') {
    print STDERR "CLOSING(all_style_commands) "
      ."\@$current->{'parent'}->{'cmdname'}\n"
         if ($self->{'conf'}->{'DEBUG'});
    # $current->{'type'} can be 'argument' or 'elided_brace_command_arg'
    if ($current->{'type'} eq 'argument') {
      my $brace_command = $current->{'parent'};
      my $closed_cmdname = $brace_command->{'cmdname'};
      my $brace_command_type = $self->{'brace_commands'}->{$closed_cmdname};

      # spaces not in the argument for these brace commands categories
      if ($brace_command_type eq 'arguments') {
        _isolate_leading_trailing($self, $current);
      } elsif ($brace_command_type eq 'inline') {
        _isolate_leading_trailing($self, $current, 1);
      }
    }

    $current = _close_brace_command($self, $current->{'parent'}, $source_info,
                                    $closed_block_command,
                                    $interrupting_command, 1);
  }

  return $current;
}

# close brace commands except for @caption, @footnote then the paragraph
sub _end_paragraph($$$;$$) {
  my ($self, $current, $source_info, $closed_block_command,
      $interrupting_command) = @_;

  $current = _close_all_style_commands($self, $current, $source_info,
                                       $closed_block_command,
                                       $interrupting_command);
  if ($current->{'type'} eq 'paragraph') {
    print STDERR "CLOSE PARA\n" if ($self->{'conf'}->{'DEBUG'});
    $current = _close_container($self, $current, $source_info);
  }
  return $current;
}

# close brace commands except for @caption, @footnote then the paragraph
# or preformatted
sub _end_paragraph_preformatted($$$;$$) {
  my ($self, $current, $source_info, $closed_block_command,
      $interrupting_command) = @_;

  $current = _close_all_style_commands($self, $current, $source_info,
                                       $closed_block_command,
                                       $interrupting_command);
  if ($current->{'type'} eq 'paragraph') {
    print STDERR "CLOSE PARA\n" if ($self->{'conf'}->{'DEBUG'});
    $current = _close_container($self, $current, $source_info);
  } elsif ($current->{'type'} eq 'preformatted') {
    print STDERR "CLOSE PREFORMATTED\n" if ($self->{'conf'}->{'DEBUG'});
    $current = _close_container($self, $current, $source_info);
  }
  return $current;
}

sub _is_container_empty($) {
  my $current = shift;

  if (exists($current->{'text'})) {
    if ($current->{'text'} eq '') {
      return 1;
    }
  } elsif (not exists($current->{'contents'})) {
    return 1;
  }
  return 0;
}

sub _remove_empty_content($$) {
  my ($self, $current) = @_;

  my ($first_idx, $end_idx)
        = Texinfo::Common::non_leading_trailing_indices($current);
  # remove an empty content that only holds source marks
  if (defined($first_idx)) {
    my $i = $end_idx;
    while ($i >= $first_idx) {
      my $child_element = $current->{'contents'}->[$i];
      if (not exists($child_element->{'cmdname'})
          and _is_container_empty($child_element)) {
        if (exists($child_element->{'source_marks'})) {
          my $destination;
          if ($i > 0) {
            $destination = $current->{'contents'}->[$i -1];
            if (exists($destination->{'text'})) {
              my $additional_length = length($destination->{'text'});
              foreach my $source_mark (@{$child_element->{'source_marks'}}) {
                $source_mark->{'position'} += $additional_length;
              }
            }
          } else {
            $destination = $current;
          }
          _transfer_source_marks($child_element, $destination);
        }
        print STDERR "REMOVE empty child "
         .Texinfo::Common::debug_print_element($child_element)
          .' from '.Texinfo::Common::debug_print_element($current)."\n"
            if ($self->{'conf'}->{'DEBUG'});
        splice(@{$current->{'contents'}}, $i, 1);
        $i--;
      } else {
        last;
      }
    }
  }
  delete $current->{'contents'}
    if (exists($current->{'contents'})
        and scalar(@{$current->{'contents'}}) == 0);
}

sub _close_container($$$) {
  my ($self, $current, $source_info) = @_;

  _remove_empty_content($self, $current);

  if ($current->{'type'} eq 'paragraph') {
    _pop_context($self, ['ct_paragraph'], $source_info, $current);
  }

  # keep the element if not empty
  if (!_is_container_empty($current)) {
    return $current->{'parent'};
  }

  print STDERR "CONTAINER EMPTY "
    .Texinfo::Common::debug_print_element($current, 1)
    .' ('.(exists($current->{'source_marks'})
          ? scalar(@{$current->{'source_marks'}}) : 0)." source marks)\n"
      if ($self->{'conf'}->{'DEBUG'});

  # Keep the element if there are source marks
  if (exists($current->{'source_marks'})) {
    return $current->{'parent'};
  }

  my $element_to_remove = $current;
  $current = $current->{'parent'};

  #if (!exists($current->{'contents'})
  #    or $current->{'contents'}->[-1] ne $element_to_remove) {
  #  die "BUG close_container: unexpected removed not last child";
  #}

  print STDERR "REMOVE empty type "
    .Texinfo::Common::debug_print_element($element_to_remove, 1)."\n"
      if ($self->{'conf'}->{'DEBUG'});
  _pop_element_from_contents($self, $current);

  return $current;
}

# close brace commands except for @caption, @footnote then the preformatted
sub _end_preformatted($$$;$$) {
  my ($self, $current, $source_info, $closed_block_command,
      $interrupting_command) = @_;

  $current = _close_all_style_commands($self, $current, $source_info,
                                       $closed_block_command,
                                       $interrupting_command);

  if ($current->{'type'} eq 'preformatted') {
    print STDERR "CLOSE PREFORMATTED\n" if ($self->{'conf'}->{'DEBUG'});
    $current = _close_container($self, $current, $source_info);
  }
  return $current;
}

# check that there are no text holding environment (currently
# checking only paragraphs and preformatted) in contents
sub _check_no_text($) {
  my $current = shift;

  my $after_paragraph = 0;
  foreach my $content (@{$current->{'contents'}}) {
    if ($content->{'type'} eq 'paragraph') {
      $after_paragraph = 1;
      last;
    } elsif ($content->{'type'} eq 'preformatted') {
      foreach my $preformatted_content (@{$content->{'contents'}}) {
        if ((exists($preformatted_content->{'text'})
             and $preformatted_content->{'text'} =~ /\S/)
            or (exists($preformatted_content->{'cmdname'})
                and ($preformatted_content->{'cmdname'} ne 'c'
                     and $preformatted_content->{'cmdname'} ne 'comment')
                and $preformatted_content->{'type'} ne 'index_entry_command')) {
          $after_paragraph = 1;
          last;
        }
      }
      last if ($after_paragraph);
    }
  }
  return $after_paragraph;
}

# For @table/@ftable/@vtable.
# Collect recent material into a 'table_entry' element, containing
# 'table_term' and 'table_definition' elements.
# $CURRENT is the @table element.
# $NEXT_COMMAND is the command that follows the entry, usually @item.
# If it is @itemx, gather an 'inter_item' element instead.
sub _gather_previous_item($$;$$) {
  my ($self, $current, $next_command, $source_info) = @_;

  # nothing to do in this case.
  if ($current->{'contents'}->[-1]->{'type'} eq 'before_item') {
    if (defined($next_command) and $next_command eq 'itemx') {
      _line_error($self, sprintf(__("\@itemx should not begin \@%s"),
                                $current->{'cmdname'}), $source_info);
    }
    return;
  }
  my $type;
  # if before an itemx, the type is different since there should not be
  # real content, so it may be treated differently
  if ($next_command and $next_command eq 'itemx') {
    $type = 'inter_item';
  } else {
    $type = 'table_definition';
  }

  # Starting from the end, collect everything that is not an item or
  # itemx and put it into the $type.
  my $contents_count = scalar(@{$current->{'contents'}});
  my $begin;
  # >= 2 because first content is the arguments_line
  for (my $position = $contents_count; $position >= 2; $position--) {
    my $content_element = $current->{'contents'}->[$position - 1];
    if (defined($content_element->{'cmdname'})
        and ($content_element->{'cmdname'} eq 'item'
             or ($content_element->{'cmdname'} eq 'itemx'))) {
      $begin = $position;
      last;
    }
  }
  # not 0 because 0 is the arguments_line index
  $begin = 1 if !defined($begin);

  # Find the end
  my $end;
  if (defined($next_command)) {
    # Don't absorb trailing index entries as they are included with a
    # following @item.
    for (my $position = $contents_count; $position >= $begin +1; $position--) {
      my $content_element = $current->{'contents'}->[$position - 1];
      if ($content_element->{'type'} ne 'index_entry_command') {
        $end = $position;
        last;
      }
    }
  }
  $end = $contents_count if !defined($end);

  # Move everything from 'begin' to 'end' to be children of
  # table_after_terms.
  my $table_after_terms;
  if ($end - $begin > 0) {
    my $new_contents = [];
    @{$new_contents} = splice @{$current->{'contents'}},
                              $begin, $end - $begin;
    $table_after_terms
      = Texinfo::TreeElement::new({'type' => $type,
                                   'contents' => $new_contents});
    foreach my $child (@{$new_contents}) {
      # there is no normal text, but text elements at least for empty lines
      $child->{'parent'} = $table_after_terms if (exists($child->{'parent'}));
    }
  }

  if ($type eq 'table_definition') {
    my $before_item;

    # setup a table_entry
    my $table_entry
      = Texinfo::TreeElement::new({'type' => 'table_entry',
                                   'parent' => $current,
                                   'contents' => []});
    my $table_term
      = Texinfo::TreeElement::new({'type' => 'table_term',
                                   'parent' => $table_entry, });
    push @{$table_entry->{'contents'}}, $table_term;

    # We previously collected elements into a table_definition.  Now
    # do the same for a table_term, starting from the beginning of the
    # table_definition going back to the previous table entry or beginning
    # of the table.
    my $contents_count = scalar(@{$current->{'contents'}});
    my $term_begin;
    for (my $i = $begin - 1; $i >= 0; $i--) {
      my $cur_type = $current->{'contents'}->[$i]->{'type'};
      if (
           # reached the beginning of the table
           $cur_type eq 'before_item'
           # reached the previous table entry
           or $cur_type eq 'table_entry') {
        if ($cur_type eq 'before_item') {
          # register the before_item if we reached it in order to
          # reparent some before_item content to the first item
          $before_item = $current->{'contents'}->[$i];
        }
        $term_begin = $i + 1;
        last;
      }
    }
    $term_begin = 0 if !defined($term_begin);

    if ($begin - $term_begin > 0) {
      my $new_contents = [];
      @{$new_contents} = splice @{$current->{'contents'}},
                                $term_begin, $begin - $term_begin;
      $table_term->{'contents'} = $new_contents;
      foreach my $child (@{$new_contents}) {
        # there can only be @item and @itemx here, as everything
        # else following was already gathered, and everything else before
        # was also gathered in table_* containers by previous
        # calls to the function
        $child->{'parent'} = $table_term;
      }
    }
    if (defined($before_item) and exists($before_item->{'contents'})
        and scalar(@{$before_item->{'contents'}})) {
      print STDERR "REPARENT before_item content\n"
         if ($self->{'conf'}->{'DEBUG'});
      # reparent any trailing index entries in the before_item to the
      # beginning of table term
      while (exists($before_item->{'contents'})
             and scalar(@{$before_item->{'contents'}})
             and ($before_item->{'contents'}->[-1]->{'type'}
                                       eq 'index_entry_command'
                  or (exists($before_item->{'contents'}->[-1]->{'cmdname'})
                   and ($before_item->{'contents'}->[-1]->{'cmdname'}
                           eq 'c'
                        or $before_item->{'contents'}->[-1]->{'cmdname'}
                           eq 'comment')))) {
        my $element = _pop_element_from_contents($self, $before_item);
        unshift @{$table_term->{'contents'}}, $element;
        $element->{'parent'} = $table_term;
      }
    }
    if (defined($table_after_terms)) {
      # $table_after_terms necessarily with contents if defined
      push @{$table_entry->{'contents'}}, $table_after_terms;
      $table_after_terms->{'parent'} = $table_entry;
    }
    splice @{$current->{'contents'}}, $term_begin, 0, $table_entry;
  } else {
    # Gathering 'inter_item' between @item and @itemx
    if (defined($table_after_terms)) {
      my $after_paragraph = _check_no_text($table_after_terms);
      # Text between @item and @itemx is only allowed in a few cases:
      # comments, empty lines, or index entries.
      if ($after_paragraph) {
        _line_error($self, __("\@itemx must follow \@item"), $source_info);
      }
      if (scalar(@{$table_after_terms->{'contents'}})) {
        splice @{$current->{'contents'}}, $begin, 0, $table_after_terms;
        $table_after_terms->{'parent'} = $current;
      }
    }
  }
}

# Starting from the end, gather everything util the def_line to put in
# a def_item
sub _gather_def_item($$;$) {
  my ($self, $current, $next_command) = @_;

  my $type;
  # means that we are between a @def*x and a @def
  if (defined($next_command)
      and $next_command ne 'defline' and $next_command ne 'deftypeline') {
    $type = 'inter_def_item';
  } else {
    $type = 'def_item';
  }

  # This may happen for a construct like
  # @deffnx a b @section
  # but otherwise the end of line will lead to the command closing
  return if (!exists($current->{'cmdname'}) or $current->{'cmdname'} =~ /x$/);

  my $contents_count = scalar(@{$current->{'contents'}});
  # For @defline at the beginning of @defblock.
  return if scalar($contents_count == 1
            and $current->{'contents'}->[0]->{'type'} eq 'arguments_line');

  my $def_item = Texinfo::TreeElement::new({'type' => $type,
                                            'parent' => $current,
                                            'contents' => []});
  # remove everything that is not a def_line to put it in the def_item,
  # starting from the end.
  for (my $i = 0; $i < $contents_count; $i++) {
    if ((exists($current->{'contents'}->[-1]->{'extra'})
         and exists($current->{'contents'}->[-1]->{'extra'}->{'def_command'}))
        or $current->{'contents'}->[-1]->{'type'} eq 'arguments_line') {
      last;
    } else {
      my $item_content = _pop_element_from_contents($self, $current);
      # no normal text element, but at least empty lines text elements
      $item_content->{'parent'}
         = $def_item if (exists($item_content->{'parent'}));
      unshift @{$def_item->{'contents'}}, $item_content;
    }
  }
  my $gathered_content_count = scalar(@{$def_item->{'contents'}});
  if ($gathered_content_count) {
    if ($current->{'cmdname'} eq 'defblock'
      # all content between @defblock arguments_line element and
      # first @def*line
        and $gathered_content_count == $contents_count -1) {
      $def_item->{'type'} = 'before_defline';
    }
    push @{$current->{'contents'}}, $def_item;
  }
}

# close formats
sub _close_command_cleanup($$) {
  my ($self, $current) = @_;

  return unless (exists($current->{'cmdname'}));
  # remove the dynamic counters in multitable, they are not of use in the final
  # tree.  Also determine the multitable_body and multitable_head with
  # @item or @headitem rows.
  if ($current->{'cmdname'} eq 'multitable') {
    if (exists($current->{'contents'})) {
      my $in_head_or_rows;
      my @contents = @{$current->{'contents'}};
      $current->{'contents'} = [];
      foreach my $row (@contents) {
        if ($row->{'type'} eq 'row') {
          delete $row->{'cells_count'};
          if ($row->{'contents'}->[0]->{'cmdname'} eq 'headitem') {
            if (!$in_head_or_rows) {
              push @{$current->{'contents'}},
               Texinfo::TreeElement::new({'type' => 'multitable_head',
                                               'parent' => $current});
              $in_head_or_rows = 1;
            }
          } elsif ($row->{'contents'}->[0]->{'cmdname'} eq 'item') {
            if (!defined($in_head_or_rows) or $in_head_or_rows) {
              push @{$current->{'contents'}},
                 Texinfo::TreeElement::new({'type' => 'multitable_body',
                                               'parent' => $current});
              $in_head_or_rows = 0;
            }
          }
          push @{$current->{'contents'}->[-1]->{'contents'}}, $row;
          $row->{'parent'} = $current->{'contents'}->[-1];
        } else {
          push @{$current->{'contents'}}, $row;
          $in_head_or_rows = undef;
        }
      }
    }
  } elsif (exists($block_commands{$current->{'cmdname'}})
           and $block_commands{$current->{'cmdname'}} eq 'item_container') {
    delete $current->{'items_count'};
  }

  # put everything after the last @def*x command in a def_item type container.
  if ($def_commands{$current->{'cmdname'}}
      or $current->{'cmdname'} eq 'defblock') {
    # At this point the end command hasn't been added to the command contents.
    # so checks cannot be done at this point.
    _gather_def_item($self, $current);
  }

  if (exists($block_commands{$current->{'cmdname'}})
      and $block_commands{$current->{'cmdname'}} eq 'item_line') {
    # At this point the end command hasn't been added to the command contents.
    # so checks cannot be done at this point.
    # > 1 for the arguments_line
    if (scalar(@{$current->{'contents'}}) > 1) {
      _gather_previous_item($self, $current);
    }
  }

  # Block commands that contain @item's - e.g. @multitable, @table,
  # @itemize.
  # put end out of before_item, and replace it at the end of the parent.
  # remove empty before_item.
  # warn if not empty before_item, but format is empty
  if ($blockitem_commands{$current->{'cmdname'}}) {
    # > 1 for the arguments_line
    if (scalar(@{$current->{'contents'}} > 1)
        and $current->{'contents'}->[1]->{'type'} eq 'before_item') {
      my $before_item = $current->{'contents'}->[1];
      if (_is_container_empty($before_item)
          and not exists($before_item->{'source_marks'})) {
        # remove empty before_item, leaving out the arguments_line
        splice(@{$current->{'contents'}}, 1, 1);
      } else {
        # The elements that can appear right after arguments_line in a block
        # item command besides before_item are either an @*item or are
        # associated with items.
        # arguments_line is the first content
        if (scalar(@{$current->{'contents'}}) == 2) {
          # no @*item, only before_item.  Warn if before_item is not empty
          my $empty_before_item = 1;
          if (exists($before_item->{'contents'})) {
            foreach my $before_item_content (@{$before_item->{'contents'}}) {
              if (!exists($before_item_content->{'cmdname'})
                 or ($before_item_content->{'cmdname'} ne 'c'
                      and $before_item_content->{'cmdname'} ne 'comment')) {
                $empty_before_item = 0;
                last;
              }
            }
          }
          if (!$empty_before_item) {
            _line_warn($self, sprintf(__("\@%s has text but no \@item"),
                         $current->{'cmdname'}), $current->{'source_info'});
          }
        }
      }
    }
  }
}

sub _pop_block_command_contexts($$$;$) {
  my ($self, $current, $source_info, $context_string) = @_;

  if ($preformatted_commands{$current->{'cmdname'}}
      or $block_commands{$current->{'cmdname'}} eq 'menu') {
    _pop_context($self, ['ct_preformatted'], $source_info, $current,
                        $context_string);
  } elsif ($block_commands{$current->{'cmdname'}} eq 'format_raw') {
    _pop_context($self, ['ct_rawpreformatted'], $source_info, $current,
                        $context_string);
  } elsif ($math_commands{$current->{'cmdname'}}) {
    _pop_context($self, ['ct_math'], $source_info, $current,
                        $context_string);
  } elsif ($block_commands{$current->{'cmdname'}} eq 'region') {
    pop @{$self->{'nesting_context'}->{'regions_stack'}};
  }
}

sub _close_ignored_block_conditional($$) {
  my ($self, $parent) = @_;

  my $conditional = _pop_element_from_contents($self, $parent);
  delete $conditional->{'parent'};
  my $source_mark = {'sourcemark_type' => 'ignored_conditional_block',
                     'element' => $conditional};
  _register_source_mark($self, $parent, $source_mark);
}

sub _argument_command($) {
  my $current = shift;

  if (exists($current->{'parent'}->{'cmdname'})) {
    return $current->{'parent'};
  } elsif (exists($current->{'parent'}->{'parent'})
          and exists($current->{'parent'}->{'parent'}->{'cmdname'})) {
    return $current->{'parent'}->{'parent'};
  }
  return undef;
}

# close the current command, with error messages and give the parent.
# If the last argument is given it is the command being closed if
# hadn't there be an error, currently only block command, used for a
# better error message.
sub _close_current($$$;$$) {
  my ($self, $current, $source_info, $closed_block_command,
      $interrupting_command) = @_;

  # Element is a command
  if (exists($current->{'cmdname'})) {
    my $command = $current->{'cmdname'};
    print STDERR "CLOSING(close_current) \@$command\n"
         if ($self->{'conf'}->{'DEBUG'});
    if (exists($self->{'brace_commands'}->{$command})) {
      $current = _close_brace_command($self, $current, $source_info,
                                      $closed_block_command,
                                      $interrupting_command, 1);
    } elsif (exists($block_commands{$command})) {
      if (defined($closed_block_command)) {
        _line_error($self, sprintf(__("`\@end' expected `%s', but saw `%s'"),
                                   $command, $closed_block_command),
                           $source_info);
      } elsif ($interrupting_command) {
        _line_error($self, sprintf(__("\@%s seen before \@end %s"),
                                  $interrupting_command, $command),
                           $source_info);
      } else {
        _line_error($self, sprintf(__("no matching `\@end %s'"),
                                   $command),
                           $current->{'source_info'});
      }
      _pop_block_command_contexts($self, $current, $source_info);
      # empty non-closed block commands at the end of the document
      delete $current->{'contents'}
        if (exists($current->{'contents'})
            and scalar(@{$current->{'contents'}}) == 0);
      $current = $current->{'parent'};
      if ($block_commands{$command} eq 'conditional') {
        # In ignored conditional.
        _close_ignored_block_conditional($self, $current);
      }
    } else {
      # There @item and @tab commands are closed, and also line commands
      # with invalid content.
      $current = $current->{'parent'};
    }
  } else {
    print STDERR "CLOSING type $current->{'type'}\n"
                             if ($self->{'conf'}->{'DEBUG'});
    if ($current->{'type'} eq 'bracketed_arg') {
      # unclosed bracketed argument
      _command_error($self, $current, __("misplaced {"));
      _isolate_leading_trailing($self, $current);
      $current = $current->{'parent'};
    } elsif ($current->{'type'} eq 'argument') {
      if (exists($current->{'balanced_braces'})) {
        # missing closing brace.  No additional message, a message
        # about erroneous closing should already have been output
        delete($current->{'balanced_braces'});
      }
      my $command = _argument_command($current);
      my $cmdname = $command->{'cmdname'};
      if (exists($block_commands{$cmdname})) {
        $current = _end_line_starting_block($self, $current, $source_info);
      } elsif (exists($line_commands{$cmdname}) or $cmdname eq 'item'
               or $command->{'type'} eq 'index_entry_command') {
        $current = _end_line_misc_line($self, $current, $source_info);
      } else {
        $current = _close_container($self, $current, $source_info);
      }
    } else {
      $current = _close_container($self, $current, $source_info);
    }
  }
  return $current;
}

# a closed_command arg means closing until that command is found.
# no command arg means closing until the root or a root_command
# is found.
sub _close_commands($$$;$$) {
  my ($self, $current, $source_info, $closed_block_command,
      $interrupting_command) = @_;

  # should correspond to a bogus brace @-commands without argument
  # followed by spaces only, and not by newline, at the end of the document
  if (exists($current->{'cmdname'})
      and exists($self->{'brace_commands'}->{$current->{'cmdname'}})) {
    _line_error($self, sprintf(__("\@%s expected braces"),
                       $current->{'cmdname'}), $source_info);
    $current = $current->{'parent'};
  }

  $current = _end_paragraph_preformatted($self, $current, $source_info,
                                         $closed_block_command,
                                         $interrupting_command);

        # stop if the command is found
  while (!(defined($closed_block_command) and exists($current->{'cmdname'})
           and $current->{'cmdname'} eq $closed_block_command)
         and exists($current->{'parent'})
         # Stop if at a type at the root
         and $current->{'type'} ne 'before_node_section'
     # Stop if in a root command
     # or in a context brace_commands and searching for a specific
     # end block command (with $closed_block_command set).
     # This second condition means that a footnote is not closed when
     # looking for the end of a block command, but is closed when
     # completly closing the stack.
         and !(exists($current->{'cmdname'})
               and ($root_commands{$current->{'cmdname'}}
                    or (defined($closed_block_command)
                        and exists($current->{'parent'}->{'cmdname'})
                        and exists($brace_commands{$current->{'parent'}->{'cmdname'}})
                        and $brace_commands{
                                $current->{'parent'}->{'cmdname'}} eq 'context')))) {
    _close_command_cleanup($self, $current);
    $current = _close_current($self, $current, $source_info,
                              $closed_block_command,
                              $interrupting_command);
  }

  my $closed_element;
  if (defined($closed_block_command) and exists($current->{'cmdname'})
      and $current->{'cmdname'} eq $closed_block_command) {

    _pop_block_command_contexts($self, $current, $source_info,
                                "for $closed_block_command");
    $closed_element = $current;
    $current = $current->{'parent'};

    if ($block_commands{$closed_element->{'cmdname'}} eq 'conditional') {
      # In ignored conditional.
      # NOTE since the source mark is registerd at command closing, in
      # case of nested ignored conditionals, the inside conditional will
      # be registered first.  It could probably possible to register
      # the source mark at the opening instead, but it is unclear which is
      # best.
      _close_ignored_block_conditional($self, $current);
    }

  } elsif (defined($closed_block_command)) {
    _line_error($self, sprintf(__("unmatched `%c%s'"),
                       ord('@'), "end $closed_block_command"), $source_info);
  }
  return ($closed_element, $current);
}

# begin paragraph if needed.  If not try to merge with the previous
# content if it is also some text.
# If $TRANSFER_MARKS_ELEMENT is given, also transfer mark sources
# from that element.
sub _merge_text($$$;$) {
  my ($self, $current, $text, $transfer_marks_element) = @_;

  # paragraphs are only started in empty lines or in context brace
  # commands or after no_paragraph commands; if there is nothing in the
  # current element, we cannot be in a case where a paragraph is started.
  # Also, elements could already have something in them, such as
  # ignorable delimiter for brace arg or ignorable leading spaces.
  if (!exists($current->{'contents'})
    # after a delimiter we are on a line or directly in a brace command
    # so no paragraph started
      or $current->{'contents'}->[-1]->{'type'} eq 'ignorable_delimiter') {
    my $new_element = Texinfo::TreeElement::new({'text' => $text,
                                                 'type' => 'normal_text'});
    _transfer_source_marks($transfer_marks_element, $new_element)
      if ($transfer_marks_element);
    $current->{'contents'} = [] if (!exists($current->{'contents'}));
    push @{$current->{'contents'}}, $new_element;
    print STDERR "NEW TEXT (merge): $text|||\n"
                         if ($self->{'conf'}->{'DEBUG'});
    return $current;
  }

  my $last_element = $current->{'contents'}->[-1];

  my $paragraph;

  if ($text =~ /\S/) {
    my $leading_spaces;
    if ($text =~ /^(\s+)/) {
      $leading_spaces = $1;
    }
    my $last_elt_type = $last_element->{'type'};
    # leading spaces elements that can have spaces merged; also
    # to abort an empty line for empty_line
    if ($last_elt_type eq 'empty_line'
        or $last_elt_type eq 'ignorable_space') {
      if ($leading_spaces) {
        print STDERR "MERGE_TEXT ADD leading empty |$leading_spaces|"
                  ." to $last_elt_type\n"
                       if ($self->{'conf'}->{'DEBUG'});

        $last_element->{'text'} .= $leading_spaces;
        $text =~ s/^(\s+)//;
      } elsif ($last_element->{'text'} eq '') {
        # empty leading space.  Reuse it as normal text element.
        # This is different from calling _abort_empty_line and
        # afterwards adding a new element if there are source marks:
        # we avoid an empty element being added by reusing.
        # Note that $popped_element is the same as $last_element.
        my $popped_element = _pop_element_from_contents($self, $current);
        $popped_element->{'type'} = 'normal_text';
        $popped_element->{'text'} = $text;
        if (_in_begin_paragraph($self, $current)) {
          $current = _begin_paragraph($self, $current);
        }
        # do not jump with a goto as in C, as it is not possible
        # in Perl to use a goto to go further than the calling scope
        _transfer_source_marks($transfer_marks_element, $popped_element)
          if ($transfer_marks_element);
        push @{$current->{'contents'}}, $popped_element;
        print STDERR "NEW TEXT (merge): $text|||\n"
                    if ($self->{'conf'}->{'DEBUG'});
        return $current;
      }

      # following is similar to _abort_empty_line, except
      # for the empty text already handled above, and with
      # paragraph opening mixed in
      if ($last_elt_type eq 'empty_line') {
        if (_in_begin_paragraph($self, $current)) {
          $last_element->{'type'} = 'spaces_before_paragraph';
          $paragraph = _begin_paragraph($self, $current);
          $current = $paragraph;
        } else {
          # in that case, we can merge
          $last_element->{'type'} = 'normal_text';
        }
      } else {
        # ignorable leading space, in general in paragraph begin context
        if (_in_begin_paragraph($self, $current)) {
          $current = _begin_paragraph($self, $current);
        }
        # we do not merge special types
        $last_element = undef;
      }
    } else {
      if (_in_begin_paragraph($self, $current)) {
        # NOTE here we are not at the beginning of a line (case handled
        # just above), but in the main context, not already in a
        # paragraph.  This only happens outside of a paragraph after
        # something on a line that does not already starts a
        # paragraph: a no_paragraph command or a non expanded @value.
        $paragraph = _begin_paragraph($self, $current);
        $current = $paragraph;
      }
    }
  }

  # if a paragraph was started we know that there is no leading
  # text to merge with
  if (!defined($paragraph)
      and defined($last_element)
      and exists($last_element->{'text'})
      and $last_element->{'text'} !~ /\n/) {
    # Transfer source marks
    if (defined($transfer_marks_element)
        and exists($transfer_marks_element->{'source_marks'})) {
      my $additional_length = length($current->{'contents'}->[-1]->{'text'});
      foreach my $source_mark (@{$transfer_marks_element->{'source_marks'}}) {
        $source_mark->{'position'} += $additional_length;
      }
      _transfer_source_marks($transfer_marks_element, $last_element);
    }
    # Append text
    print STDERR "MERGED TEXT: $text||| in "
      .Texinfo::Common::debug_print_element($last_element)
      ." last of ".Texinfo::Common::debug_print_element($current)."\n"
         if ($self->{'conf'}->{'DEBUG'});
    $last_element->{'text'} .= $text;
  } else {
    my $new_element = Texinfo::TreeElement::new({'text' => $text,
                                                 'type' => 'normal_text'});
    _transfer_source_marks($transfer_marks_element, $new_element)
      if (defined($transfer_marks_element));
    if (!exists($current->{'contents'})) {
      $current->{'contents'} = [];
    }
    push @{$current->{'contents'}}, $new_element;
    print STDERR "NEW TEXT (merge): $text|||\n"
                         if ($self->{'conf'}->{'DEBUG'});
  }
  return $current;
}

# return the parent if in a item_container command, itemize or enumerate
sub _item_container_parent($) {
  my $current = shift;

  if (((exists($current->{'cmdname'}) and $current->{'cmdname'} eq 'item')
       or $current->{'type'} eq 'before_item')
      and (exists($current->{'parent'})
           and exists($current->{'parent'}->{'cmdname'})
           and defined($block_commands{$current->{'parent'}->{'cmdname'}})
           and $block_commands{$current->{'parent'}->{'cmdname'}} eq 'item_container')) {
    return ($current->{'parent'});
  }
  return undef;
}

# return the parent if in a item_line command, @*table
sub _item_line_parent($) {
  my $current = shift;

  if ($current->{'type'} eq 'before_item' and exists($current->{'parent'})) {
    $current = $current->{'parent'};
  }
  return $current if (exists($current->{'cmdname'})
                      and defined($block_commands{$current->{'cmdname'}})
                      and $block_commands{$current->{'cmdname'}} eq 'item_line');
  return undef;
}

# return the parent if in a multitable
sub _item_multitable_parent($) {
  my $current = shift;

  if ((exists($current->{'cmdname'})
       and ($current->{'cmdname'} eq 'headitem'
            or $current->{'cmdname'} eq 'item'
            or $current->{'cmdname'} eq 'tab'))
      and exists($current->{'parent'})
      and exists($current->{'parent'}->{'parent'})) {
    $current = $current->{'parent'}->{'parent'};
  } elsif ($current->{'type'} eq 'before_item'
           and exists($current->{'parent'})) {
    $current = $current->{'parent'};
  }
  return $current if (exists($current->{'cmdname'})
                      and $current->{'cmdname'} eq 'multitable');
  return undef;
}

sub _encode_file_name($$) {
  my ($self, $file_name) = @_;

  my $encoding;
  my $input_file_name_encoding = $self->{'conf'}->{'INPUT_FILE_NAME_ENCODING'};
  if ($input_file_name_encoding) {
    $encoding = $input_file_name_encoding;
  } elsif ($self->{'conf'}->{'DOC_ENCODING_FOR_INPUT_FILE_NAME'}) {
    $encoding = $self->{'input_file_encoding'};
  } else {
    $encoding = $self->{'conf'}->{'LOCALE_ENCODING'};
  }

  return Texinfo::Common::encode_file_name($file_name, $encoding);
}

sub _save_line_directive($$$) {
  my ($self, $line_nr, $file_name) = @_;

  my $input = $self->{'input'}->[0];
  return if (!defined($input));
  $input->{'input_source_info'}->{'line_nr'} = $line_nr if $line_nr;
  # need to convert to bytes for file name
  if (defined($file_name)) {
    my ($encoded_file_name, $file_name_encoding)
       = _encode_file_name($self, $file_name);
    $input->{'input_source_info'}->{'file_name'} = $encoded_file_name;
  }
}

# returns next text fragment with source information, be it
# pending from a macro expansion or pending text, or read from file.
# $CURRENT is the current container that can be used for source marks.
sub _next_text($;$) {
  my ($self, $current) = @_;

  while (1) {
    my $input = $self->{'input'}->[0];
    if (exists($input->{'th'})) {
      my $texthandle = $input->{'th'};
      my $next_line = <$texthandle>;
      if (defined($next_line)) {
        # need to decode to characters
        $next_line = Encode::decode('utf-8', $next_line);
        $input->{'input_source_info'}->{'line_nr'} += 1
          unless (defined($input->{'input_source_info'}->{'macro'})
                  or defined($input->{'value_flag'}));
        return ($next_line, { %{$input->{'input_source_info'}} });
      }
    } elsif (exists($input->{'fh'})) {
      my $fh = $input->{'fh'};
      my $input_line = <$fh>;
      # Encode::decode tends to consume the input line, so duplicate it
      my $duplicate_input_line = $input_line;
      # Encode::encode with default check argument does not give a
      # warning on incorrect output, contrary to what the documentation says.
      # This has been seen on perl 5.10.1 and 5.36.0.
      # So we call it with FB_CROAK in an eval to get the message first
      # before calling it again to get the result.
      # This suits us as we try to output the same message as the XS parser
      eval { Encode::decode($input->{'file_input_encoding'},
                            $duplicate_input_line, Encode::FB_CROAK); };
      if ($@) {
        # determine the first problematic byte to show it in the error
        # message, like the XS parser
        $duplicate_input_line = $input_line;
        my $partially_decoded = Encode::decode($input->{'file_input_encoding'},
                                      $duplicate_input_line, Encode::FB_QUIET);
        my $error_byte = substr($duplicate_input_line, 0, 1);
        my $file_name;
        if (defined($input->{'input_source_info'}->{'file_name'})) {
          $file_name = $input->{'input_source_info'}->{'file_name'};
        } else {
          $file_name = '';
        }
        warn("${file_name}:"
            . ($input->{'input_source_info'}->{'line_nr'} + 1).
               sprintf(": encoding error at byte 0x%2x\n", ord($error_byte)));
        # show perl message but only with debugging
        print STDERR "input error: $@\n" if ($self->{'conf'}->{'DEBUG'});
      }
      # do the decoding
      my $line = Encode::decode($input->{'file_input_encoding'}, $input_line);
      if (defined($line)) {
        # add an end of line if there is none at the end of file
        if (eof($fh) and $line !~ /\n/) {
          $line .= "\n";
        }
        # DEL as comment character
        if ($line =~ s/\x{7F}(.*\s*)//) {
          # push empty text to place a source mark
          _input_push_text($self, '',
                           $input->{'input_source_info'}->{'line_nr'});
          my $delcomment_source_mark = {'sourcemark_type' => 'delcomment'};
          $delcomment_source_mark->{'line'} = $1 if ($1 ne '');
          $self->{'input'}->[0]->{'input_source_mark'}
             = $delcomment_source_mark;
        }
        $input->{'input_source_info'}->{'line_nr'}++;
        return ($line, { %{$input->{'input_source_info'}} });
      }
    } else {
      # At the end of the input, when some text is demanded, for instance
      # to get new input in case an @include added more input, but there
      # is nothing, we get here.  Also macro arguments ending on the last
      # line will lead to the consumption of the last text, then macro
      # expansion can readd more text, and the end of input will be reached
      # again.  With numerous macros expansions on the last line, this
      # place can be reached more than twice.
      $input->{'after_end_fetch_nr'}++;
      if ($self->{'conf'}->{'DEBUG'} and $input->{'after_end_fetch_nr'} > 1) {
        print STDERR "AFTER END FETCHED INPUT NR: "
                         .$input->{'after_end_fetch_nr'}."\n";
      }
    }
    # Top input source failed.  Close, pop, and try the next one.
    if (exists($input->{'th'})) {
      # End of text reached.
      if (!close($input->{'th'})) {
        my $error_message = $!;
        warn "BUG? close text reference failed: $error_message\n";
      }
      delete $input->{'th'};
      if (defined($input->{'value_flag'})) {
        $self->{'value_expansion_nr'}--;
      } elsif (defined($input->{'macro_name'})) {
        $self->{'macro_expansion_nr'}--;
      }
    } elsif (exists($input->{'fh'})) {
      # Don't close STDIN
      if ($input->{'input_source_info'}->{'file_name'} ne '-') {
        if (!close($input->{'fh'})) {
          # decode for the message, to have character strings in perl
          # that will be encoded on output to the locale encoding.
          # Done differently for the file names in source_info
          # which are byte strings and end up unmodified in output error
          # messages.
          # 'file_name_encoding' should always be defined, as
          # it comes from 'input_file_encoding' which is always
          # defined, possibly to the default value.
          my $file_name_encoding = $input->{'file_name_encoding'};
          my $decoded_file_name = decode($file_name_encoding,
                              $input->{'input_source_info'}->{'file_name'});
          push @{$self->{'document'}->{'parser_error_messages'}},
           Texinfo::Report::document_warn(
                               sprintf(__("error on closing %s: %s"),
                                       $decoded_file_name, $!),
                                    $self->{'conf'}->{'PROGRAM'});
        }
      }
      delete $input->{'fh'};
    }

    if (exists($input->{'input_source_mark'})) {
      if (defined($current)) {
        my $end_source_mark;
        if ($input->{'input_source_mark'}->{'sourcemark_type'} eq 'delcomment') {
          $end_source_mark = $input->{'input_source_mark'};
        } else {
          $end_source_mark
            = { 'sourcemark_type' =>
                 $input->{'input_source_mark'}->{'sourcemark_type'},
                'counter' =>
                 $input->{'input_source_mark'}->{'counter'},
              };
          $end_source_mark->{'status'} = 'end';
        }
        _register_source_mark($self, $current,
                              $end_source_mark);
      } else {
        if ($self->{'conf'}->{'DEBUG'}) {
          print STDERR "INPUT MARK MISSED: "
            ._debug_show_source_mark($input->{'input_source_mark'})."\n";
          cluck();
        }
      }
      delete $input->{'input_source_mark'};
    }
    # keep the first input level to have a permanent source for
    # source_info, even when nothing is returned and the first input
    # file is closed.
    if (scalar(@{$self->{'input'}}) == 1) {
      print STDERR "INPUT FINISHED\n" if ($self->{'conf'}->{'DEBUG'});
      $input->{'after_end_fetch_nr'} = 0
         if (!defined($input->{'after_end_fetch_nr'}));
      return (undef, { %{$input->{'input_source_info'}} });
    } else {
      shift @{$self->{'input'}};
    }
  }
}

# $MACRO is the element in the tree defining the macro.
sub _expand_macro_arguments($$$$$) {
  my ($self, $macro, $line, $source_info, $current) = @_;

  my $braces_level = 1;

  my $args_total = scalar(@{$macro->{'extra'}->{'formal_args'}});
  my $name = $macro->{'extra'}->{'macro_name'};

  my $source_info_orig = $source_info;

  my $argument
    = Texinfo::TreeElement::new({'type' => 'argument',
                                 'contents' => [],
                                 'parent' => $current});
  push @{$current->{'contents'}}, $argument;

  $line =~ s/^(\s*)\{(\s*)//;
  if ($1 ne '') {
    push @{$argument->{'contents'}},
      Texinfo::TreeElement::new({'text' => $1,
                      'type' => 'ignorable_space'});
  }
  push @{$argument->{'contents'}},
    Texinfo::TreeElement::new({'text' => '{',
                            'type' => 'ignorable_delimiter'});
  if ($2 ne '') {
    push @{$argument->{'contents'}},
      Texinfo::TreeElement::new({'text' => $2,
                      'type' => 'ignorable_space'});
  }

  my $argument_content
    = Texinfo::TreeElement::new({'text' => '',
                                 'type' => 'raw'});

  push @{$argument->{'contents'}}, $argument_content;

  my $args_nr = 1;

  while (1) {
    if ($line =~ s/([^\\{},]*)([\\{},])//) {
      my $separator = $2;
      $argument_content->{'text'} .= $1;
      if ($separator eq '\\') {
        if ($line =~ s/^(.)//) {
          my $protected_char = $1;
          if ($protected_char !~ /[\\{},]/) {
            $argument_content->{'text'} .= '\\';
          } else {
            _register_source_mark($self, $argument,
                     {'sourcemark_type' => 'macro_arg_escape_backslash'});
          }
          $argument_content->{'text'} .= $protected_char;
          if ($protected_char eq ',') {
            _line_warn($self, sprintf(
                __("use %s instead of %s in macro arg"), '@comma{}', '\\,'),
              $source_info);
          }
        } else {
          $argument_content->{'text'} .= '\\';
        }
      } elsif ($separator eq ',') {
        if ($braces_level > 1) {
          $argument_content->{'text'} .= $separator;
        } else {
          if ($args_nr < $args_total) {
            _remove_empty_content($self, $argument);

            $argument
              = Texinfo::TreeElement::new({'type' => 'argument',
                                           'contents' => [],
                                           'parent' => $current});
            push @{$current->{'contents'}}, $argument;
            push @{$argument->{'contents'}},
              Texinfo::TreeElement::new({'text' => $separator,
                                'type' => 'ignorable_delimiter'});
            $args_nr++;
            $argument_content
              = Texinfo::TreeElement::new({'text' => '',
                                           'type' => 'raw'});
            $line =~ s/^(\s*)//;
            if ($1 ne '') {
              push @{$argument->{'contents'}},
                    Texinfo::TreeElement::new({'text' => $1,
                                 'type' => 'ignorable_space'});
            }
            push @{$argument->{'contents'}}, $argument_content;
            print STDERR "MACRO NEW ARG\n" if ($self->{'conf'}->{'DEBUG'});
          } else {
            # implicit quoting when there is one argument.
            if ($args_total != 1) {
              _line_error($self, sprintf(__(
                                     "macro `%s' called with too many args"),
                                        $name), $source_info);
            }
            $argument_content->{'text'} .= $separator;
          }
        }
      } elsif ($separator eq '}') {
        $braces_level--;
        if ($braces_level == 0) {
          push @{$argument->{'contents'}},
              Texinfo::TreeElement::new({'text' => $separator,
                                'type' => 'ignorable_delimiter'});

          _remove_empty_content($self, $argument);
          last;
        }
        $argument_content->{'text'} .= $separator;
      } elsif ($separator eq '{') {
        $braces_level++;
        $argument_content->{'text'} .= $separator;
      }
    } else {
      print STDERR "MACRO ARG end of line\n" if ($self->{'conf'}->{'DEBUG'});
      $argument_content->{'text'} .= $line;

      ($line, $source_info) = _next_text($self, $current);
      if (!defined($line)) {
        _line_error($self, sprintf(__("\@%s missing closing brace"),
                                   $name), $source_info_orig);
        _remove_empty_content($self, $argument);
        return ("\n", $source_info);
      }
    }
  }
  if ($args_total == 0
      and ($args_nr > 1
           or !Texinfo::Common::empty_spaces_argument(
                                    $current->{'contents'}->[0]))) {
    _line_error($self, sprintf(__(
           "macro `%s' declared without argument called with an argument"),
                                $name), $source_info);
  }
  print STDERR "END MACRO ARGS EXPANSION\n" if ($self->{'conf'}->{'DEBUG'});
  return ($line, $source_info);
}

sub _expand_linemacro_arguments($$$$$) {
  my ($self, $macro, $line, $source_info, $current) = @_;

  my $braces_level = 0;
  my $argument
    = Texinfo::TreeElement::new({'type' => 'argument',
                                 'contents' => [],
                                 'parent' => $current});
  push @{$current->{'contents'}}, $argument;
  my $argument_content
    = Texinfo::TreeElement::new({'text' => '',
                                 'type' => 'raw',});
  # based on whitespace_chars_except_newline in XS parser
  if ($line =~ s/^([ \t\cK\f]+)//) {
    push @{$argument->{'contents'}},
      Texinfo::TreeElement::new({'text' => $1,
                           'type' => 'ignorable_space'});
  }
  push @{$argument->{'contents'}}, $argument_content;
  my $args_total = scalar(@{$macro->{'extra'}->{'formal_args'}});
  my $name = $macro->{'extra'}->{'macro_name'};

  while (1) {
    # spaces based on whitespace_chars_except_newline in XS parser
    if ($line =~ s/([^{}\@ \t\cK\f]*)([{}\@]|[ \t\cK\f]+)//) {
      my $separator = $2;
      $argument_content->{'text'} .= $1;
      if ($separator eq '@') {
        my ($cmdname, $is_single_letter) = _parse_command_name($line);
        if (defined($cmdname)) {
          # a comment is not part of the arguments
          if ($braces_level <= 0
              and ($cmdname eq 'c' or $cmdname eq 'comment')) {
            $line = $separator.$line;
            last;
          }
          $argument_content->{'text'} .= '@';
          $argument_content->{'text'} .= $cmdname;
          substr($line, 0, length($cmdname)) = '';
          if ((exists($self->{'brace_commands'}->{$cmdname})
               and $self->{'conf'}->{'IGNORE_SPACE_AFTER_BRACED_COMMAND_NAME'})
              or (exists($brace_commands{$cmdname})
                  and $brace_commands{$cmdname} eq 'accent')) {
            $line =~ s/^(\s*)//;
            $argument_content->{'text'} .= $1;
          }
        } else {
          $argument_content->{'text'} .= '@';
        }
      } elsif ($separator eq '}') {
        $braces_level--;
        $argument_content->{'text'} .= $separator;
        if ($braces_level == 0) {
          if (! $argument_content->{'extra'}) {
            $argument_content->{'extra'} = {'toplevel_braces_nr' => 0};
          }
          $argument_content->{'extra'}->{'toplevel_braces_nr'}++;
        }
      } elsif ($separator eq '{') {
        $braces_level++;
        $argument_content->{'text'} .= $separator;
      # spaces
      } else {
        if ($braces_level > 0
            or scalar(@{$current->{'contents'}}) >= $args_total) {
          $argument_content->{'text'} .= $separator;
        } else {
          $argument
            = Texinfo::TreeElement::new({'type' => 'argument',
                                         'contents' => [],
                                         'parent' => $current});
          push @{$current->{'contents'}}, $argument;
          $argument_content
            = Texinfo::TreeElement::new({'text' => '',
                                         'type' => 'raw',});
          push @{$argument->{'contents'}},
                Texinfo::TreeElement::new({'text' => $separator,
                                      'type' => 'ignorable_space'});
          push @{$argument->{'contents'}}, $argument_content;
          print STDERR "LINEMACRO NEW ARG\n" if ($self->{'conf'}->{'DEBUG'});
        }
      }
    } else {
      print STDERR "LINEMACRO ARGS no separator $braces_level '"
              ._debug_protect_eol($line)."'\n" if ($self->{'conf'}->{'DEBUG'});
      if ($braces_level > 0) {
        $argument_content->{'text'} .= $line;

        ($line, $source_info) = _next_text($self, $argument);
        if (!defined($line)) {
          _line_error($self, sprintf(__("\@%s missing closing brace"),
                                     $name), $source_info);
          $line = '';
          last;
        }
      } else {
        $line =~ s/(.*)//;
        $argument_content->{'text'} .= $1;
        if ($line =~ /\n/) {
          # end of macro call with an end of line
          last;
        } else {
          # happens when @ protects the end of line, at the very end
          # of a text fragment and probably with macro expansion
          ($line, $source_info) = _next_text($self, $argument);
          if (!defined($line)) {
            print STDERR "LINEMACRO ARGS end no EOL\n"
               if ($self->{'conf'}->{'DEBUG'});
            $line = '';
            last;
          }
        }
      }
    }
  }
  my $arg_idx = 0;
  foreach my $argument (@{$current->{'contents'}}) {
    my $argument_content;
    # find the argument after separator spaces
    my $j;
    for ($j = 0; $j < scalar(@{$argument->{'contents'}}); $j++) {
      my $content = $argument->{'contents'}->[$j];
      if ($content->{'type'} ne 'ignorable_space') {
        $argument_content = $content;
        last;
      }
    }
    if (exists($argument_content->{'extra'})
        and defined($argument_content->{'extra'}->{'toplevel_braces_nr'})) {
      my $toplevel_braces_nr = $argument_content->{'extra'}->{'toplevel_braces_nr'};
      delete $argument_content->{'extra'};
      if ($toplevel_braces_nr == 1
          and $argument_content->{'text'} =~ /^\{(.*)\}$/s) {
        # separate braces from the text within braces and put them in ignored
        # text elements
        print STDERR "REMOVE braces $arg_idx "
          .Texinfo::Common::debug_print_element($argument_content)."\n"
            if ($self->{'conf'}->{'DEBUG'});
        $argument_content->{'text'} = $1;
        my $opening_brace = Texinfo::TreeElement::new({'text' => '{',
                                     'type' => 'ignorable_delimiter'});
        splice(@{$argument->{'contents'}}, $j, 0, $opening_brace);
        my $closing_brace = Texinfo::TreeElement::new({'text' => '}',
                                     'type' => 'ignorable_delimiter'});
        splice(@{$argument->{'contents'}}, $j+2, 0, $closing_brace);
      }
    }
    $arg_idx++;
  }
  print STDERR "END LINEMACRO ARGS EXPANSION\n" if ($self->{'conf'}->{'DEBUG'});
  return ($line, $source_info);
}

sub _lookup_macro_parameter($$) {
  my ($macro, $name) = @_;

  my $args_array = $macro->{'element'}->{'extra'}->{'formal_args'};
  my $args_total = scalar(@$args_array);
  if ($args_total > 0) {
    my $arg_index;
    for ($arg_index = 0; $arg_index <= $args_total; $arg_index++) {
      if (defined($args_array->[$arg_index])
          and $args_array->[$arg_index] eq $name) {
        return $arg_index;
      }
    }
  }
  return undef
}

# $MACRO is a member of $self->{'macros'}.
sub _expand_macro_body($$$$) {
  my ($self, $macro, $arguments, $source_info) = @_;

  my $macrobody = $macro->{'macrobody'};

  return undef if (!defined($macrobody));

  my $result = '';
  while ($macrobody ne '') {
    if ($macrobody =~ s/^([^\\]*)\\//) {
      $result .= $1;
      if ($macrobody =~ s/^\\//) {
        $result .= '\\';
      } elsif ($macrobody =~ s/^([^\\]*)\\//) {
        my $arg = $1;
        my $formal_arg_index = _lookup_macro_parameter($macro, $arg);
        if (defined($formal_arg_index)) {
          if (defined($arguments)
              and $formal_arg_index < scalar(@$arguments)
              and defined($arguments->[$formal_arg_index])) {
            # the argument cannot have superfluous content, as it is text
            # only, therefore a string is always returned.
            my ($argument, $surplus) = Texinfo::Common::simple_arg_text(
                             $arguments->[$formal_arg_index]);
            $result .= $argument;
          }
        } else {
          my $macro_name = $macro->{'element'}->{'extra'}->{'macro_name'};
          _line_error($self, sprintf(__(
         "\\ in \@%s expansion followed `%s' instead of parameter name or \\"),
             $macro_name, $arg),
             $source_info);
          $result .= '\\' . $arg;
        }
      } else {
        # unpaired backslash
        last;
      }
    } else {
      # End of body.
      last;
    }
  }
  $result .= $macrobody;
  return $result;
}

sub _set_non_ignored_space_in_index_before_command($);

# turn spaces that are ignored before @-commands like @sortas{} and
# @seeentry{} back to regular spaces if there is content after the @-command
sub _set_non_ignored_space_in_index_before_command($) {
  my $content = shift;

  my $pending_spaces_element;
  foreach my $element (@{$content->{'contents'}}) {
    if ($element->{'type'} eq 'internal_spaces_before_brace_in_index') {
      # set to "ignorable_space" in case there are only spaces after
      $element->{'type'} = 'ignorable_space';
      $pending_spaces_element = $element;
    } elsif (defined($pending_spaces_element)
             and not ((exists($element->{'cmdname'})
                       and $in_index_commands{$element->{'cmdname'}})
                      or $element->{'type'} eq 'ignorable_space')
             and (! _check_empty_expansion([$element]))) {
      $pending_spaces_element->{'type'} = 'normal_text';
      $pending_spaces_element = undef;
    }
    # recurse in subentry
    if (exists($element->{'cmdname'})
        and $element->{'cmdname'} eq 'subentry'
        and exists($element->{'contents'})) {
      _set_non_ignored_space_in_index_before_command(
                                        $element->{'contents'}->[0]);
    }
  }
}

sub _pop_element_from_contents($$) {
  my ($self, $parent_element) = @_;

  my $popped_element = pop @{$parent_element->{'contents'}};
  delete $parent_element->{'contents'}
    if (scalar(@{$parent_element->{'contents'}}) == 0);

  return $popped_element;
}

# each time a new line appeared, a container is opened to hold the text
# consisting only of spaces.  This container is removed here, typically
# this is called when non-space happens on a line.
sub _abort_empty_line($$) {
  my ($self, $current) = @_;

  if (exists($current->{'contents'})) {
    my $last_element = $current->{'contents'}->[-1];
    my $type = $last_element->{'type'};
    if ($type eq 'empty_line' or $type eq 'ignorable_space') {
      if ($self->{'conf'}->{'DEBUG'}) {
        print STDERR "ABORT EMPTY in "
           .Texinfo::Common::debug_print_element($current)
            .": $type; |$last_element->{'text'}|\n";
      }

      # remove empty 'empty*before'.
      if ($last_element->{'text'} eq '') {
        my $popped_element = _pop_element_from_contents($self, $current);
        # if first in parent and with source mark, placing a source mark
        # should lead to readding an element for the source mark.  In that
        # case, the type is not readded, such that it is actually relatively
        # similar to the case of an empty line just below, except that an empty
        # text string is left.
        #
        # Note that an empty text string first in parent does not happen often,
        # as it cannot happen in paragraph, as there is some command or text that
        # started the paragraph before, and being first in the main text out of
        # paragraph does not happen often either.  For brace commands there is
        # a brace or comma delimiter.  The situation in which it
        # happens is a macro expansion to an empty string right after an
        # @-command opening (block command).
        if (exists($popped_element->{'source_marks'})) {
          foreach my $source_mark (@{$popped_element->{'source_marks'}}) {
            _place_source_mark($self, $current, $source_mark);
          }
        }
        delete $popped_element->{'source_marks'};
      } elsif ($type eq 'empty_line') {
        if (_in_begin_paragraph($self, $current)) {
          $last_element->{'type'} = 'spaces_before_paragraph';
        } else {
          $last_element->{'type'} = 'normal_text';
        }
      }
    }
  }
}

sub _isolate_trailing_spaces_element($$) {
  my ($element, $type) = @_;

  my $new_space_element;

  if ($element->{'text'} =~ s/(\s+)$//) {
    $new_space_element = Texinfo::TreeElement::new({'text' => $1,
                                                  'type' => $type});
    if (exists($element->{'source_marks'})) {
      my $current_position = length($element->{'text'});
      Texinfo::Common::relocate_source_marks(
                          $element->{'source_marks'}, $new_space_element,
                          $current_position, length($1));
      delete $element->{'source_marks'}
        if (!scalar(@{$element->{'source_marks'}}));
    }
  }
  return $new_space_element;
}

sub _isolate_trailing_space($$) {
  my ($current, $spaces_type) = @_;

  if (exists($current->{'contents'})) {
    my $last_element = $current->{'contents'}->[-1];
    if (exists($last_element->{'text'})
        and $last_element->{'text'} ne '') {
      if ($last_element->{'text'} !~ /\S/) {
        $last_element->{'type'} = $spaces_type;
        return 1;
      } else {
        my $new_space_element
          = _isolate_trailing_spaces_element($last_element, $spaces_type);
        if (defined($new_space_element)) {
          push @{$current->{'contents'}}, $new_space_element;
          return 1;
        }
      }
    }
  }
  return 0;
}

sub _isolate_leading_trailing($$;$) {
  my ($self, $current, $isolate_leading_only) = @_;

  return if (!exists($current->{'contents'}));

  # $current is a container element of type argument, bracketed_arg

  my $content_len = scalar(@{$current->{'contents'}});
  for (my $i = 0; $i < $content_len; $i++) {
    my $content = $current->{'contents'}->[$i];
    if (exists($content->{'text'})) {
      if ($content->{'type'} eq 'ignorable_delimiter') {
      } elsif ($content->{'text'} !~ /\S/) {
        $content->{'type'} = 'ignorable_space';
      } else {
        if ($content->{'text'} =~ s/^(\s+)//) {
          my $new_space_element
            = _new_element_at_begin_reloc($content, $1, 'ignorable_space');
          splice(@{$current->{'contents'}}, $i, 0, $new_space_element);
        }
        last;
      }
    } elsif (! (exists($content->{'cmdname'})
                and ($content->{'cmdname'} eq 'c'
                    or $content->{'cmdname'} eq 'comment'))) {
      last;
    }
  }

  if ($isolate_leading_only) {
    return;
  }

  for (my $i = scalar(@{$current->{'contents'}}) -1; $i >= 0; $i--) {
    my $last_element = $current->{'contents'}->[$i];
    if (exists($last_element->{'text'})) {
      my $e_type = $last_element->{'type'};
      if ($e_type eq 'ignorable_space') {
        return;
      # ignorable_delimiter are not added already for brace commands,
      # nor for bracketed_arg.
      #} elsif ($e_type eq 'ignorable_delimiter') {
      #  next;
      }
      if ($last_element->{'text'} !~ /\S/) {
        # keep "empty_line" as it is relevant information, and
        # should not be ignored in most cases, while ignorable_space should
        if ($e_type ne 'empty_line') {
          $last_element->{'type'} = 'ignorable_space';
        }
      } else {
        my $new_space_element
          = _isolate_trailing_spaces_element($last_element,
                                             'ignorable_space');
        if (defined($new_space_element)) {
          splice(@{$current->{'contents'}}, $i +1, 0, $new_space_element);
        }
        return;
      }
    } elsif (! (exists($last_element->{'cmdname'})
                and ($last_element->{'cmdname'} eq 'c'
                    or $last_element->{'cmdname'} eq 'comment'))) {
      return;
    }
  }
}

# split non-space text elements into strings without [ ] ( ) , put in
# def_line_arg containers and single character strings with one of them
# set as delimiter type
sub _split_element_delimiters($$$$) {
  my ($self, $element, $current, $source_info) = @_;

  if ($element->{'type'} eq 'spaces'
      or $element->{'type'} eq 'bracketed_arg') {
    return $element;
  } elsif (!exists($element->{'text'})) {
    my $new
      = Texinfo::TreeElement::new({'type' => 'def_line_arg',
                                   'parent' => $element->{'parent'},
                                   'contents' => [$element]});
    $element->{'parent'} = $new;
    return $new;
  } else {
    my @elements;
    my $type;
    my $chars = quotemeta '[](),';
    my $text = $element->{'text'};
    my $current_position = 0;
    while (1) {
      if ($text =~ s/^([^$chars]+)//) {
        my $new = Texinfo::TreeElement::new({'type' => 'def_line_arg',
                                             'parent' => $current});
        $new->{'contents'} = [
             Texinfo::TreeElement::new({'text' => $1,
                                        'type' => 'normal_text'})];
        push @elements, $new;
        $current_position = Texinfo::Common::relocate_source_marks(
                              $element->{'source_marks'},
                              $new->{'contents'}->[0],
                              $current_position, length($1));
      } elsif ($text =~ s/^([$chars])//) {
        push @elements,
          Texinfo::TreeElement::new({'text' => $1, 'type' => 'delimiter',});
        $current_position = Texinfo::Common::relocate_source_marks(
                                 $element->{'source_marks'}, $elements[-1],
                                 $current_position, length($1));
      } else {
        last;
      }
    }
    if (exists($element->{'source_marks'})) {
      if (scalar(@{$element->{'source_marks'}})) {
        my $source_marks_str
          = join ('|', map {_debug_show_source_mark($_)}
             (@{$element->{'source_marks'}}));
        _bug_message($self,
  "Remaining source mark in _split_element_delimiters: $source_marks_str",
                          $source_info, $current);
        $element->{'source_marks'} = undef;
      }
      delete $element->{'source_marks'};
    }
    $element = undef;
    return @elements;
  }
}

# split text elements into whitespace and non-whitespace
sub _split_element_def_args($$$$) {
  my ($self, $element, $current, $source_info) = @_;

  if (($element->{'type'} eq 'spaces'
       or $element->{'type'} eq 'ignorable_space')
      and exists($element->{'extra_added_for_definition'})) {
    return $element;
  } elsif (exists($element->{'text'})) {
    my @elements;
    # split at spaces and non-space and alternate.
    # if undef, next type is normal text, otherwise $next_space_type value
    # is the next type, and a space type.
    my $next_space_type;
    # NOTE Non-ascii space is considered as argument here
    my @split_text = split /(?<=\s)(?=\S)|(?<=\S)(?=\s)/, $element->{'text'};
    if ($split_text[0] =~ /^\s*$/) {
      # Start with spaces.
      $next_space_type = 'spaces';
    }
    my $current_position = 0;
    foreach my $t (@split_text) {
      my $e_type;
      if (defined($next_space_type)) {
        $e_type = $next_space_type;
        $next_space_type = undef;
      } else {
        $next_space_type = 'spaces';
        $e_type = 'normal_text';
      }
      my $e = Texinfo::TreeElement::new({'text' => $t, 'type' => $e_type});
      $current_position = Texinfo::Common::relocate_source_marks(
                               $element->{'source_marks'}, $e,
                               $current_position, length($t));
      push @elements, $e;
    }
    if (exists($element->{'source_marks'})) {
      if (scalar(@{$element->{'source_marks'}})) {
        my $source_marks_str
         = join ('|', map {_debug_show_source_mark($_)}
                      @{$element->{'source_marks'}});
        _bug_message($self,
          "Remaining source mark in _split_element_def_args: $source_marks_str",
                          $source_info, $current);
        $element->{'source_marks'} = undef;
      }
      delete $element->{'source_marks'};
    }
    $element = undef;
    return @elements;
  }
  return $element;
}

# the index is set past the gathered or aggregated element.
# The element returned is necessarily a def_line_arg obtained by putting
# together text, containers and commands, or a pre-existing bracketed_arg,
# def_line_arg or untranslated_def_line_arg.
sub _next_bracketed_or_word_agg($$) {
  my ($current, $index_ref) = @_;

  my $num = 0;
  while (1) {
    if (!exists($current->{'contents'})
        or $$index_ref == scalar(@{$current->{'contents'}})) {
      last;
    }
    my $element = $current->{'contents'}->[$$index_ref];
    if ($element->{'type'} eq 'spaces' or $element->{'type'} eq 'delimiter') {
      last if ($num > 0);

      $$index_ref++;
    } else {
      # element is a text, a command element or a bracketed argument
      $$index_ref++;
      $num++;
    }
  }

  return undef if ($num == 0);

  if ($num == 1) {
    my $element = $current->{'contents'}->[$$index_ref -1];
    if ($element->{'type'} eq 'bracketed_arg'
        or $element->{'type'} eq 'def_line_arg'
        or $element->{'type'} eq 'untranslated_def_line_arg') {
      # there is only one bracketed element
      return $element;
    }
  }
  my @gathered_contents
    = splice(@{$current->{'contents'}}, $$index_ref - $num, $num);
  my $new
    = Texinfo::TreeElement::new({'type' => 'def_line_arg',
                                 'parent' => $current,
                                 'contents' => \@gathered_contents});
  foreach my $content (@gathered_contents) {
    # text and @-commands
    $content->{'parent'} = $new if (exists($content->{'parent'}));
  }
  splice (@{$current->{'contents'}}, $$index_ref - $num, 0, ($new));
  $$index_ref = $$index_ref - $num + 1;
  return $new;
}

# definition line parsing
sub _parse_def($$$$) {
  my ($self, $command, $current, $source_info) = @_;

  return {} if (!exists($current->{'contents'}));

  my $contents = $current->{'contents'};

  @$contents = map (_split_element_def_args($self, $_, $current, $source_info),
                   @$contents );

  my $inserted_category = 0;

  # could have used def_aliases, but use code more similar with the XS parser
  if ($def_alias_commands{$command}) {
    my $real_command = $def_aliases{$command};
    my $category;
    my $translation_context;
    my $category_translation_context = $def_map{$command}->{$real_command};
    # if the translation requires a context, $category_translation_context
    # is an array reference, otherwise it is a string.
    if (ref($category_translation_context) eq '') {
      $category = $category_translation_context;
    } else {
      ($translation_context, $category) = @$category_translation_context;
    }

    $inserted_category = 1;
    my $def_line_arg
      = Texinfo::TreeElement::new({'type' => 'def_line_arg',
                                   'parent' => $current});
    my $inserted_type;
    # the category string is an english string (such as Function).  If
    # documentlanguage is set it needs to be translated during the conversion.
    if (defined($self->{'documentlanguage'})) {
      $def_line_arg->{'type'} = 'untranslated_def_line_arg';
      $inserted_type = 'untranslated';
      $def_line_arg->{'extra'} = {};
      foreach my $translation_cmdname (@translation_commands) {
        if (exists($self->{$translation_cmdname})) {
          $def_line_arg->{'extra'}->{$translation_cmdname}
              = $self->{$translation_cmdname};
        }
      }
      if (defined($translation_context)) {
        $def_line_arg->{'extra'}->{'translation_context'}
          = $translation_context;
      }
    } else {
      $inserted_type = 'normal_text';
    }
    my $content = Texinfo::TreeElement::new({'text' => $category,
                                             'type' => $inserted_type});
    @{$def_line_arg->{'contents'}} = ($content);

    unshift @$contents,
     Texinfo::TreeElement::new({ 'text' => ' ',
                                 'type' => 'ignorable_space',
                                 'extra_added_for_definition' => 1,
                               }),
            $def_line_arg;

    $command = $def_aliases{$command};
  }

  my @args;
  my $arg_type;
  my $arg_types_nr;

  @args = @{$def_map{$command}};
  $arg_type = pop @args if ($args[-1] eq 'arg' or $args[-1] eq 'argtype');
  # If $arg_type is not set (for @def* commands that are not documented
  # to take args), everything happens as if arg_type was set to 'arg'.
  $arg_types_nr = scalar(@args);

  my %result;

  # Fill in everything up to the args, collecting adjacent non-whitespace
  # elements into a single element, e.g 'a@i{b}c' with
  # _next_bracketed_or_word_agg and putting the container returned by
  # _next_bracketed_or_word_agg in another container corresponding to
  # the place on the def line (name, category...).
  my $i;
  my $contents_idx = 0;
  # avoid the leading ignorable_leading_space
  $contents_idx++ if ($inserted_category);
  for ($i = 0; $i < $arg_types_nr; $i++) {
    my $element = _next_bracketed_or_word_agg($current, \$contents_idx);
    if ($element) {
      my $new_def_type
        = Texinfo::TreeElement::new({'type' => 'def_'.$args[$i],
                                     'parent' => $element->{'parent'}});
      $new_def_type->{'contents'} = [$element];
      $element->{'parent'} = $new_def_type;
      $current->{'contents'}->[$contents_idx - 1] = $new_def_type;

      $result{$args[$i]} = $new_def_type;
    } else {
      last;
    }
  }
  if ($inserted_category) {
    $current->{'contents'}->[1]->{'extra'} = {'added_for_definition' => 1};
  }

  my @args_results = map (_split_element_delimiters($self, $_, $current,
                                                    $source_info),
                          splice(@{$current->{'contents'}}, $contents_idx,
                                 scalar(@{$current->{'contents'}}) - $contents_idx));

  my $set_type_not_arg = 1;
  # For some commands, alternate between "arg" and "typearg".
  # In that case $set_type_not_arg is both used to set to argtype and
  # to switch sign to switch between arg and argtype
  $set_type_not_arg = -1 if ($arg_type and $arg_type eq 'argtype');

  my $type = $set_type_not_arg;

  for (my $j = 0; $j < scalar(@args_results); $j++) {
    my $content = $args_results[$j];
    my $def_type;
    if ($content->{'type'} eq 'spaces') {
    } elsif ($content->{'type'} eq 'delimiter') {
      $type = $set_type_not_arg;
    } elsif ($content->{'type'} eq 'def_line_arg'
             and exists($content->{'contents'})
             and scalar(@{$content->{'contents'}}) == 1
             and exists($content->{'contents'}->[0]->{'cmdname'})
             and $content->{'contents'}->[0]->{'cmdname'} ne 'code') {
      $def_type = 'def_arg';
      $type = $set_type_not_arg;
    } else {
      if ($type == 1) {
        $def_type = 'def_arg';
      } else {
        $def_type = 'def_typearg';
      }
      $type = $type * $set_type_not_arg;
    }
    if (defined($def_type)) {
      my $new_def_type
        = Texinfo::TreeElement::new({'type' => $def_type,
                              'parent' => $content->{'parent'},});
      $new_def_type->{'contents'} = [$content];
      # can only be def_line_arg or bracketed_arg, the
      # delimiter and space text elements are handled above.
      $content->{'parent'} = $new_def_type;
      $args_results[$j] = $new_def_type;
    }
  }
  push @{$current->{'contents'}}, @args_results;

  _isolate_leading_trailing($self, $current);

  return \%result;
}

# store an index entry.
# $COMMAND_CONTAINER is the name of the @-command the index entry
# is associated with, for instance 'cindex', 'defivar' or 'vtable'.
# $ELEMENT is the element holding more directly the index entry.
# Can be the same as $COMMAND_CONTAINER, but also be different,
# for instance it is @item or @itemx for @vtable and defline type
# for @defivar.
sub _enter_index_entry($$$$) {
  my ($self, $command_container, $element, $source_info) = @_;

  return if $self->{'conf'}->{'NO_INDEX'};

  my $document = $self->{'document'};

  my $index_name = $self->{'command_index'}->{$command_container};
  my $index = $document->{'indices'}->{$index_name};

  if (!exists($index->{'index_entries'})) {
    $index->{'index_entries'} = [];
  }

  my $number = scalar(@{$index->{'index_entries'}}) + 1;

  my $index_entry = { 'index_name'           => $index_name,
                      'entry_element'        => $element,
                      'entry_number'         => $number,
                    };

  $element->{'extra'} = {} if (!exists($element->{'extra'}));

  # gather set txiindex*ignore information
  foreach my $set_variable_and_symbol (@set_flag_index_char_ignore) {
    my ($set_variable, $ignored_char) = @{$set_variable_and_symbol};
    if (exists($self->{'values'}->{$set_variable})) {
      $element->{'extra'}->{'index_ignore_chars'} = ''
         if (!exists($element->{'extra'}->{'index_ignore_chars'}));
      $element->{'extra'}->{'index_ignore_chars'} .= $ignored_char;
    }
  }
  if (@{$self->{'nesting_context'}->{'regions_stack'}} > 0) {
    $element->{'extra'}->{'element_region'}
      = $self->{'nesting_context'}->{'regions_stack'}->[-1];
  } elsif (exists($self->{'current_node'})) {
    my $normalized_node = $self->{'current_node'}->[1];
    $element->{'extra'}->{'element_node'} = $normalized_node;
  } elsif (!exists($self->{'current_section'})) {
    # NOTE depending on the location, format and presence of @printindex,
    # an index entry out of node and sections may be correctly formatted (or
    # rightfully ignored).  For example if there is no printindex and the index
    # formatting is done by texi2any for HTML or Info output, it does not matter
    # that the entry is outside of nodes, as it does not appear anywhere
    # anyway.  When outputting HTML, in most cases the content before the first
    # node or section is output, such that an index entry there is not
    # problematic either.  It could be possible to remove the warning from here
    # and warn only in the converters.  However, in some cases there won't be
    # any warning, for example when both the index entry and the printindex are
    # before @setfilename, while it is good to warn in that case.  Therefore
    # the warning here is kept -- at least until a relevant use case for
    # index entry outside of node and section is reported.
    _line_warn($self, sprintf(__("entry for index `%s' outside of any node"),
                             $index_name), $source_info);
  }

  push @{$index->{'index_entries'}}, $index_entry;

  $element->{'extra'}->{'index_entry'} = [$index_name, $number];
}

sub _parse_float_type($$) {
  my ($current, $element) = @_;

  my $normalized
       = Texinfo::Convert::NodeNameNormalization::convert_to_normalized(
                                                                  $element);
  $current->{'extra'} = {} if (!exists($current->{'extra'}));
  $current->{'extra'}->{'float_type'} = $normalized;
  return $normalized;
}

sub _in_include($) {
  my $self = shift;

  foreach my $input (@{$self->{'input'}}[0..$#{$self->{'input'}}-1]) {
    if (not exists($input->{'th'})) {
      return 1;
    }
  }
  return 0;
}

# Convert the contents of $E to plain text.  Suitable for specifying a file
# name containing an at sign or braces, but no other commands nor element
# types.  Returns $SUPERFLUOUS_ARG if the $E contains other commands or element
# types.
sub _text_contents_to_plain_text($) {
  my $e = shift;

  my ($text, $superfluous_arg) = ('', 0);

  return ($text, $superfluous_arg)
    unless (exists($e->{'contents'}));

  foreach my $c (@{$e->{'contents'}}) {
    # Allow @@, @{ and @} to give a way for @, { and } to appear in
    # filenames (although it's not a good idea to use these characters
    # in filenames).
    if (exists($c->{'text'})) {
      if ($c->{'type'} eq 'ignorable_space'
          or $c->{'type'} eq 'ignorable_delimiter') {
        next;
      }
      $text .= $c->{'text'};
    } elsif (exists($c->{'cmdname'})
        and ($c->{'cmdname'} eq '@'
             or $c->{'cmdname'} eq 'atchar')) {
      $text .= '@';
    } elsif (exists($c->{'cmdname'})
        and ($c->{'cmdname'} eq '{'
             or $c->{'cmdname'} eq 'lbracechar')) {
      $text .= '{';
    } elsif (exists($c->{'cmdname'})
        and ($c->{'cmdname'} eq '}'
             or $c->{'cmdname'} eq 'rbracechar')) {
      $text .= '}';
    } elsif (exists($c->{'cmdname'})
        and ($c->{'cmdname'} eq 'comment'
             or $c->{'cmdname'} eq 'c')) {
    } else {
      $superfluous_arg = 1;
    }
  }
  return ($text, $superfluous_arg);
}

# ALTIMP partly in tta/C/main/structure_list.c (not setting the extra key)
sub _add_to_relations_list($$$) {
  my ($document, $type, $element) = @_;

  my $list_key = $type.'s_list';
  my $number_key = $type.'_number';

  my $relations_info = {'element' => $element};
  push @{$document->{$list_key}}, $relations_info;
  $element->{'extra'} = {} if (!exists($element->{'extra'}));
  $element->{'extra'}->{$number_key} = scalar(@{$document->{$list_key}});
  return $relations_info;
}

# the caller makes sure that $current_node_relations is set
sub _associate_title_command_anchor($$$) {
  my ($current_node_relations, $current, $section_relations) = @_;

  if (not exists($current_node_relations->{'associated_title_command'})) {
    $current_node_relations->{'associated_title_command'} = $current;
    $section_relations->{'associated_anchor_command'}
                        = $current_node_relations;
  }
}

# NOTE @c is allowed inside most brace commands although the result
# will be different from TeX, typically for constructs like
#   @uref{something  @comment a closing brace in comment } some text
#         more argument, other arg}
# the closing brace in @comment is considered as closing the @uref
# command in TeX.
sub _end_line_misc_line($$$) {
  my ($self, $current, $source_info) = @_;

  my $document = $self->{'document'};

  my $command_element;
  # $line_arg is $current only if there is only one argument
  my $line_arg = $current;
  if ($current->{'parent'}->{'type'} eq 'arguments_line') {
    $command_element = $current->{'parent'}->{'parent'};
    my $arguments_line = $command_element->{'contents'}->[0];
    $line_arg = $arguments_line->{'contents'}->[0];
  } else {
    $command_element = $current->{'parent'};
    $line_arg = $command_element->{'contents'}->[0];
  }
  my $command = $command_element->{'cmdname'};
  my $data_cmdname = $command;

  # we are in a command line context, so the @item command information is
  # associated to CM_item_LINE
  $data_cmdname = 'item_LINE' if ($command eq 'item');

  if ($self->{'basic_inline_commands'}
      and $self->{'basic_inline_commands'}->{$data_cmdname}) {
    pop @{$self->{'nesting_context'}->{'basic_inline_stack_on_line'}};
  }

  my $arg_spec = $self->{'line_commands'}->{$data_cmdname};

  if (($arg_spec ne 'specific'
       and exists($commands_args_number{$command})
       and $commands_args_number{$command} > 1)
      or exists($variadic_commands{$command})) {
    delete $command_element->{'remaining_args'};
  }

  if (exists($def_commands{$data_cmdname})) {
    $current = _end_line_def_line($self, $current, $source_info);
    return $current;
  }

  _isolate_leading_trailing($self, $current);

  _pop_context($self, ['ct_line'], $source_info, $current, 'in line_arg');

  $current = $command_element;
  my $misc_cmd = $current;
  my $end_command;
  my $included_file;
  my $include_source_mark;

  print STDERR "MISC END $command\n" #: $arg_spec"
    if ($self->{'conf'}->{'DEBUG'});

  if ($arg_spec eq 'specific') {
    my $args = _parse_line_command_args($self, $current, $source_info);
    if (defined($args)) {
      $current->{'extra'} = {} if (!exists($current->{'extra'}));
      $current->{'extra'}->{'misc_args'} = $args;
    }
  } elsif ($arg_spec eq 'text') {
    my ($text, $superfluous_arg)
      = _text_contents_to_plain_text($current->{'contents'}->[0]);

    if ($text eq '' and $command ne 'documentscript') {
      if (not $superfluous_arg) {
        _command_warn($self, $current,
                             __("\@%s missing argument"), $command);
      }
      # if there is superfluous arg, a more suitable error is issued below.
    } else {
      $current->{'extra'} = {} if (!exists($current->{'extra'}));
      $current->{'extra'}->{'text_arg'} = $text;
      if ($command eq 'end') {
        # REMACRO
        my $remaining_on_line = $text;
        if ($remaining_on_line =~ s/^([[:alnum:]][[:alnum:]-]*)//) {
          $end_command = $1;

          if (!exists $block_commands{$end_command}) {
            _command_warn($self, $current,
                                 __("unknown \@end %s"), $end_command);
            $end_command = undef;
          } else {
            print STDERR "END BLOCK \@end $end_command\n"
                                     if ($self->{'conf'}->{'DEBUG'});
          }
          # non-ASCII spaces are also superfluous arguments.
          # If there is superfluous text after @end argument, set
          # $superfluous_arg such that the error message triggered by an
          # unexpected @-command on the @end line is issued below.  Note
          # that $superfluous_arg may also be true if it was set above.
          if ($end_command and $remaining_on_line =~ /\S/) {
            $superfluous_arg = 1;
          }
        # if $superfluous_arg is set there is a similar and somewhat
        # better error message below
        } elsif (!$superfluous_arg) {
          _command_error($self, $current,
                            __("bad argument to \@%s: %s"),
                            $command, $remaining_on_line);
        }
      } elsif ($superfluous_arg) {
        # @-command effects are ignored, an error message is issued below.
      } elsif ($command eq 'include') {
        # We want Perl binary strings representing sequences of bytes,
        # not character strings in the internal perl encoding.
        my ($file_path, $file_name_encoding) = _encode_file_name($self, $text);
        my ($included_file_path, $use_inc_dir)
             = Texinfo::Common::locate_include_file($file_path,
                                  $self->{'conf'}->{'INCLUDE_DIRECTORIES'});
        if (defined($included_file_path)) {
          my ($status, $error_message)
             = _input_push_file($self, $included_file_path, $file_name_encoding);
          if ($status) {
            $included_file = 1;
            print STDERR "Included $included_file_path\n"
                                          if ($self->{'conf'}->{'DEBUG'});
            $include_source_mark = {'sourcemark_type' => $command,
                                    'status' => 'start'};
            $self->{'input'}->[0]->{'input_source_mark'} = $include_source_mark;
            push @{$document->{'global_info'}->{'included_files'}},
                 $included_file_path;
          } else {
            my $decoded_file_path
                = Encode::decode($file_name_encoding, $included_file_path);
            _command_error($self, $current,
                            __("\@%s: could not open %s: %s"),
                            $command, $decoded_file_path, $error_message);
          }
        } else {
          _command_error($self, $current,
                            __("\@%s: could not find %s"),
                           $command, $text);
        }
      } elsif ($command eq 'verbatiminclude') {
        $current->{'extra'}->{'input_encoding_name'}
               = $document->{'global_info'}->{'input_encoding_name'}
          if (defined($document->{'global_info'}->{'input_encoding_name'}));
        # gather included file for 'included_files'.  No errors, they
        # should be output by converters
        my ($file_path, $file_name_encoding) = _encode_file_name($self, $text);
        my ($included_file_path, $use_inc_dir)
             = Texinfo::Common::locate_include_file($file_path,
                                     $self->{'conf'}->{'INCLUDE_DIRECTORIES'});
        if (defined($included_file_path) and -r $included_file_path) {
          push @{$document->{'global_info'}->{'included_files'}},
                                                  $included_file_path;
        }
      } elsif ($command eq 'documentencoding') {
        # lower case, trim non-ascii characters and keep only alphanumeric
        # characters, - and _.  iconv also seems to trim non alphanumeric
        # non - _ characters
        my $normalized_text = lc($text);
        $normalized_text =~ s/[^[:alnum:]_\-]//;

        if ($normalized_text !~ /[[:alnum:]]/) {
          _command_warn($self, $current,
                               __("bad encoding name `%s'"), $text);
        } else {
          # Warn if the encoding is not one of the encodings supported as an
          # argument to @documentencoding, documented in Texinfo manual
          unless ($canonical_texinfo_encodings{lc($text)}) {
            _command_warn($self, $current,
                     __("encoding `%s' is not a canonical texinfo encoding"),
                                 $text)
          }

          # Set $perl_encoding  -- an encoding name suitable for perl;
          #     $input_encoding -- for output within an HTML file, used
          #                        in most output formats
          my ($perl_encoding, $input_encoding);
          my $conversion_encoding = $normalized_text;
          if (defined($encoding_name_conversion_map{$normalized_text})) {
            $conversion_encoding
                = $encoding_name_conversion_map{$normalized_text};
          }
          my $Encode_encoding_object = find_encoding($conversion_encoding);
          if (defined($Encode_encoding_object)) {
            $perl_encoding = $Encode_encoding_object->name();

            my $Encode_input_encoding_object;
            if ($normalized_text ne $conversion_encoding) {
              # prefer the input encoding associated to the encoding as
              # specified by the user, not the encoding used for decoding
              $Encode_input_encoding_object = find_encoding($normalized_text);
            } else {
              $Encode_input_encoding_object = $Encode_encoding_object;
            }
            # mime_name() is upper-case, our keys are lower case, set to lower case
            $input_encoding = lc($Encode_input_encoding_object->mime_name());
          }

          if (!defined($perl_encoding)) {
            _command_warn($self, $current,
                 __("unhandled encoding name `%s'"), $text);
          } else {
            if ($input_encoding) {
              $document->{'global_info'}->{'input_encoding_name'} = $input_encoding;
              $current->{'extra'}->{'input_encoding_name'} = $input_encoding;
            }

            $self->{'input_file_encoding'} = $perl_encoding;
            foreach my $input (@{$self->{'input'}}) {
              if (exists($input->{'fh'})) {
                $input->{'file_input_encoding'} = $perl_encoding;
              }
            }
          }
        }
      } elsif ($command eq 'documentlanguage') {
        my ($messages, $lang, $region)
          = Texinfo::Common::warn_unknown_language($text);
        if (defined($messages)) {
          foreach my $message(@$messages) {
            _command_warn($self, $current, $message);
          }
        }
        if (!$self->{'set'}->{'documentlanguage'}
            and defined($lang)) {
          $self->{'documentlanguage'} = $text;
          # setting documentlanguage resets documentscript and
          # documentlanguagevariant.
          if (!$self->{'set'}->{'documentscript'}) {
            delete $self->{'documentscript'};
          }
          delete $self->{'documentlanguagevariant'};
          push @{$document->{'commands_info'}->{'language_commands'}},
               $current;
        }
      } elsif ($command eq 'documentscript') {
        # the script name is normalized if found in known script names
        my ($valid_script, $script)
          = Texinfo::Common::analyze_documentscript_argument($text);
        if (!defined($script)) {
          _command_warn($self, $current,
                        __("bad language script argument `%s'"), $text);
        } else {
          if (!$valid_script) {
            _command_warn($self, $current,
                        __("unknown language script name `%s'"), $text);
          }
          if (!$self->{'set'}->{'documentscript'}) {
            if ($script eq '') {
              delete $self->{'documentscript'};
            } else {
              $self->{'documentscript'} = $script;
            }
            push @{$document->{'commands_info'}->{'language_commands'}},
                 $current;
          }
        }
      }
    }
    if ($superfluous_arg) {
      my $texi_line
        = Texinfo::Convert::Texinfo::convert_to_texinfo(
                                           $current->{'contents'}->[0]);
      $texi_line =~ s/^\s*//;
      $texi_line =~ s/\s*$//;

      _command_error($self, $current,
                     __("bad argument to \@%s: %s"),
                     $command, $texi_line);
    }
  } elsif ($command eq 'node') {
    # arguments_line type element
    my $arguments_line = $current->{'contents'}->[0];
    for (my $i = 1; $i < scalar(@{$arguments_line->{'contents'}}); $i++) {
      my $node_line_arg = $arguments_line->{'contents'}->[$i];
      my %arg_label_manual_info;
      Texinfo::Common::parse_node_manual($node_line_arg,
                                         \%arg_label_manual_info);
      if (scalar(keys(%arg_label_manual_info))) {
        # 'node_content' 'manual_content'
        foreach my $label_info (keys(%arg_label_manual_info)) {
          $node_line_arg->{'extra'} = {}
               if (!exists($node_line_arg->{'extra'}));
          $node_line_arg->{'extra'}->{$label_info}
            = $arg_label_manual_info{$label_info};
        }
        if (exists($node_line_arg->{'extra'}->{'node_content'})) {
          my ($begin, $end) = @{$node_line_arg->{'extra'}->{'node_content'}};
          my $node_content = Texinfo::TreeElement::new({
           'type' => 'generic_container',
           'contents'
              => [@{$node_line_arg->{'contents'}}[$begin .. $end]]});
          my $normalized
       = Texinfo::Convert::NodeNameNormalization::convert_to_node_identifier(
                                      $node_content);
          $node_line_arg->{'extra'}->{'normalized_target'} = $normalized;
        }
      }
    }
    if (not defined($line_arg)
        or Texinfo::Common::empty_spaces_argument($line_arg)) {
      _line_error($self,
        sprintf(__("empty argument in \@%s"),
          $current->{'cmdname'}), $current->{'source_info'});
    }
    my $normalized = _check_register_target_element_label($self, $line_arg,
                                                   $current, $source_info);

    my $node_relations;
    if (defined($normalized)) {
      $node_relations
        = _add_to_relations_list($document, 'node', $current);
      $self->{'current_node'} = [$node_relations, $normalized];
    }
    if (exists($self->{'current_part'})) {
      my $part_relations = $self->{'current_part'};
      if (not $part_relations->{'part_associated_section'}
          and $node_relations) {
        # we only associate a part to the following node if the
        # part is not already associate to a sectioning command,
        # but the part can be associated to the sectioning command later
        # if a sectioning command follows the node.
        $node_relations->{'node_preceding_part'} = $part_relations;
        $part_relations->{'part_following_node'} = $node_relations;
      }
    }
  } elsif ($command eq 'listoffloats') {
    _parse_float_type($current, $current->{'contents'}->[0]);
  } else {
    # Handle all the other 'line' commands.  Here just check that they
    # have an argument.  Empty @top and @xrefname are allowed
    if (Texinfo::Common::empty_spaces_argument($line_arg)
        and $command ne 'top' and $command ne 'xrefname'
        and $command ne 'documentlanguagevariant'
        and $command ne 'documentscript') {
      _command_warn($self, $current,
             __("\@%s missing argument"), $command);
    } elsif ($command eq 'documentlanguagevariant') {
      my ($messages, $variants)
        = Texinfo::Common::warn_documentlanguagevariant_arguments(
                                                  $command_element);
      if (defined($messages)) {
        foreach my $message(@$messages) {
          _command_warn($self, $current, $message);
        }
      }
      if (scalar(@$variants)) {
        $self->{'documentlanguagevariant'} = $variants;
      } else {
        delete $self->{'documentlanguagevariant'};
      }
      push @{$document->{'commands_info'}->{'language_commands'}},
           $command_element;
    } else {
      if (($command eq 'item' or $command eq 'itemx')
          and exists($current->{'parent'}->{'cmdname'})
          and ($current->{'parent'}->{'cmdname'} eq 'ftable'
               or $current->{'parent'}->{'cmdname'} eq 'vtable')) {
        _enter_index_entry($self, $current->{'parent'}->{'cmdname'},
                           $current, $source_info);
      } elsif ($self->{'index_entry_commands'}->{$current->{'cmdname'}}) {
        _enter_index_entry($self, $current->{'cmdname'},
                           $current, $source_info);
      }
      # if there is a brace command interrupting an index or subentry
      # command, replace the internal internal_spaces_before_brace_in_index
      # text type with its final type depending on whether there is
      # text after the brace command.
      if (_is_index_element($self, $current)) {
        _set_non_ignored_space_in_index_before_command(
                                          $current->{'contents'}->[0]);
      }
    }
  }
  $current = $current->{'parent'};
  if ($end_command) { # Set above
    # More processing of @end
    print STDERR "END COMMAND $end_command\n" if ($self->{'conf'}->{'DEBUG'});
    # Reparent the "@end" element to be a child of the block element.
    my $end = _pop_element_from_contents($self, $current);
    if ($block_commands{$end_command} ne 'conditional'
        or (exists($current->{'cmdname'})
            and $current->{'cmdname'} eq $end_command)
        or (not scalar(@{$self->{'conditional_stack'}})
            or $self->{'conditional_stack'}->[-1]->[0] ne $end_command)) {
      my $closed_command;
      ($closed_command, $current)
         = _close_commands($self, $current, $source_info, $end_command);
      if (defined($closed_command)) {
        _close_command_cleanup($self, $closed_command);
        $end->{'parent'} = $closed_command;
        push @{$closed_command->{'contents'}}, $end;
      } else {
        # block command not found for @end.  The $end element will
        # not be reparented and thus does not appear in the tree.
        # Remove parents to remove cycles and have the $end subtree released.
        Texinfo::ManipulateTree::tree_remove_parents($end);
      }
      # closing a menu command, but still in a menu. Open a menu_comment
      if (defined($closed_command)
          and $block_commands{$closed_command->{'cmdname'}} eq 'menu'
          and defined(_current_context_command($self))
          and $block_commands{_current_context_command($self)} eq 'menu') {
        print STDERR "CLOSE menu but still in menu context\n"
          if ($self->{'conf'}->{'DEBUG'});
        push @{$current->{'contents'}},
              Texinfo::TreeElement::new({'type' => 'menu_comment',
                                         'parent' => $current,
                                         'contents' => [] });
        $current = $current->{'contents'}->[-1];
      } elsif (defined($closed_command)
               and $closed_command->{'cmdname'} eq 'float') {
        my $caption;
        my $shortcaption;
        foreach my $content (@{$closed_command->{'contents'}}) {
          if (exists($content->{'cmdname'})) {
            if ($content->{'cmdname'} eq 'caption') {
              if ($caption) {
                _command_warn($self, $content,
                           __("ignoring multiple \@%s"), $content->{'cmdname'});
              } else {
                $caption = $content;
              }
            } elsif ($content->{'cmdname'} eq 'shortcaption') {
              if ($shortcaption) {
                _command_warn($self, $content,
                           __("ignoring multiple \@%s"), $content->{'cmdname'});
              } else {
                $shortcaption = $content;
              }
            }
          }
        }
      }

      $current = _begin_preformatted($self, $current)
        if ($close_preformatted_commands{$end_command});
    } else {
      # case of a conditional not ignored
      my $cond_info = pop @{$self->{'conditional_stack'}};
      my ($cond_command, $cond_source_mark) = @$cond_info;
      print STDERR "POP END COND $end_command $cond_command\n"
        if ($self->{'conf'}->{'DEBUG'});
      my $end_source_mark = {'sourcemark_type' =>
                                 $cond_source_mark->{'sourcemark_type'},
                             'counter' =>
                                 $cond_source_mark->{'counter'},
      };
      $end_source_mark->{'status'} = 'end';
      delete $end->{'parent'};
      $end_source_mark->{'element'} = $end;
      _register_source_mark($self, $current, $end_source_mark);
    }
  } else {
    # Ignore @setfilename in included file, as said in the manual.
    if ($included_file
        or ($command eq 'setfilename' and _in_include($self))) {
      my $source_mark;
      if ($included_file) {
        $source_mark = $include_source_mark;
      } else {
        $source_mark = { 'sourcemark_type' => $command };
      }
      # keep the elements, also keeping source marks that are within
      # removed elements.  For the XS parser it is also easier to
      # manage the source mark memory which can stay associated
      # to the element.
      my $removed_element = _pop_element_from_contents($self, $current);
      delete $removed_element->{'parent'};
      $source_mark->{'element'} = $removed_element;
      _register_source_mark($self, $current, $source_mark);
    }
    $current = _begin_preformatted($self, $current)
      if ($close_preformatted_commands{$command});
  }

  if ($command eq 'setfilename'
      and (exists($self->{'current_node'})
           or exists($self->{'current_section'}))) {
    _command_warn($self, $misc_cmd,
             __("\@%s after the first element"), $command);
  # columnfractions
  } elsif ($command eq 'columnfractions') {
    # in a multitable, we are in a block_line_arg
    if (!exists($current->{'parent'})
        or !exists($current->{'parent'}->{'parent'})
        or !exists($current->{'parent'}->{'parent'}->{'cmdname'})
        or $current->{'parent'}->{'parent'}->{'cmdname'} ne 'multitable') {
      _line_error($self,
          sprintf(__("\@%s only meaningful on a \@multitable line"),
             $command), $source_info);
    }
  } elsif ($root_commands{$data_cmdname}) {
    $current = $command_element;
    my $section_relations;

    if ($command ne 'node') {
      $section_relations
        = _add_to_relations_list($document, 'section', $command_element);
    }

    # associate the section (not part) with the current node.
    if ($command ne 'node' and $command ne 'part') {
      # associate section with the current node as its title.
      if (exists($self->{'current_node'})) {
        my $node_relations = $self->{'current_node'}->[0];
        _associate_title_command_anchor($node_relations, $command_element,
                                        $section_relations);
        if (!exists($node_relations->{'associated_section'})) {
          $node_relations->{'associated_section'} = $section_relations;
          $section_relations->{'associated_node'} = $node_relations;
        }
      }
      if (exists($self->{'current_part'})) {
        my $part_relations = $self->{'current_part'};
        $section_relations->{'associated_part'} = $part_relations;
        $part_relations->{'part_associated_section'} = $section_relations;
        if ($command_element->{'cmdname'} eq 'top') {
          _line_warn($self, "\@part should not be associated with \@top",
                          $part_relations->{'element'}->{'source_info'});
        }
        delete $self->{'current_part'};
      }
      $self->{'current_section'} = $section_relations;
    } elsif ($command eq 'part') {
      $self->{'current_part'} = $section_relations;
      if (exists($self->{'current_node'})) {
        my $node_relations = $self->{'current_node'}->[0];
        if (!exists($node_relations->{'associated_section'})) {
          _line_warn($self, sprintf(__(
      "\@node precedes \@%s, but parts may not be associated with nodes"),
                                    $command), $source_info);
        }
      }
    }
    # only *heading as sectioning commands are handled just before
  } elsif ($sectioning_heading_commands{$data_cmdname}
           or $data_cmdname eq 'xrefname') {
    my $heading_relations = _add_to_relations_list($document, 'heading',
                                                   $command_element);
    if (exists($self->{'current_node'})) {
      my $node_relations = $self->{'current_node'}->[0];
      _associate_title_command_anchor($node_relations,
                                    $command_element, $heading_relations);
    }
  }
  return $current;
}

sub _end_line_def_line($$$) {
  my ($self, $current, $source_info) = @_;

  my $def_command;
  my $top_context = _top_context($self);

  my $context_command
   = _pop_context($self, ['ct_def'], $source_info, $current);
  $def_command = $current->{'parent'}->{'extra'}->{'def_command'};

  print STDERR "END DEF LINE $def_command; current "
    .Texinfo::Common::debug_print_element($current, 1)."\n"
      if ($self->{'conf'}->{'DEBUG'});

  my $arguments = _parse_def($self, $def_command, $current, $source_info);

  $current = $current->{'parent'};

  if (scalar(keys(%$arguments)) == 0) {
    _command_warn($self, $current,
                         __('missing category for @%s'),
       $current->{'extra'}->{'original_def_cmdname'});
  } else {
    my $name_element = $arguments->{'name'};
    my $class_element = $arguments->{'class'};

    # do a standard index entry tree
    my $index_entry;
    if (defined($name_element)) {
      my $arg = $name_element->{'contents'}->[0];
      $index_entry = $name_element
       # empty bracketed
        unless ($arg->{'type'} eq 'bracketed_arg'
                and Texinfo::Common::empty_spaces_argument($arg));
    }
    if (defined($index_entry)) {
      # Delay getting the text until converters call
      # Texinfo::Indices::index_content_element
      # in order to avoid calling gdt.
      # We need to store the language as well in case there are multiple
      # languages in the document.
      if (defined($class_element)
          and (exists($Texinfo::Commands::def_class_variable_commands{
                                                      $def_command})
               or exists($Texinfo::Commands::def_class_method_commands{
                                                      $def_command}))) {
        foreach my $translation_cmdname (@translation_commands) {
          if (exists($self->{$translation_cmdname})) {
            $current->{'extra'}->{$translation_cmdname}
                 = $self->{$translation_cmdname};
          }
        }
      }

      _enter_index_entry($self,
        $current->{'extra'}->{'def_command'},
        $current, $source_info)
           if $current->{'extra'}->{'def_command'} ne 'defline'
             and $current->{'extra'}->{'def_command'} ne 'deftypeline';
    } else {
      _command_warn($self, $current,
                           __('missing name for @%s'),
         $current->{'extra'}->{'original_def_cmdname'});
    }
  }
  $current = $current->{'parent'};
  $current = _begin_preformatted($self, $current);

  return $current;
}

sub _end_line_starting_block($$$) {
  my ($self, $current, $source_info) = @_;

  my $document = $self->{'document'};

  my $command;
  if (exists($current->{'parent'}->{'cmdname'})) {
    $command = $current->{'parent'}->{'cmdname'};
  } elsif (exists($current->{'parent'}->{'parent'})
           and exists($current->{'parent'}->{'parent'}->{'cmdname'})) {
    $command = $current->{'parent'}->{'parent'}->{'cmdname'};
  }
  $command = '' if !defined($command);

  if ($self->{'basic_inline_commands'}->{$command}) {
    pop @{$self->{'nesting_context'}->{'basic_inline_stack_block'}};
  }

  if (exists($def_commands{$command})) {
    $current = _end_line_def_line($self, $current, $source_info);
    return $current;
  }

  _isolate_leading_trailing($self, $current);

  my $empty_text;
  _pop_context($self, ['ct_line'], $source_info, $current,
                      'in block_line_arg');

  print STDERR "END BLOCK LINE: "
     .Texinfo::Common::debug_print_element($current, 1)."\n"
       if ($self->{'conf'}->{'DEBUG'});

  # @multitable args
  if ($command eq 'multitable') {
    my $max_columns = 0;
    my $multitable = $current->{'parent'}->{'parent'};
    my $columnfractions = Texinfo::Common::multitable_columnfractions(
                                                     $multitable);
    if (defined($columnfractions)) {
      if (exists($columnfractions->{'extra'})
          and exists($columnfractions->{'extra'}->{'misc_args'})) {
        $max_columns = scalar(@{$columnfractions->{'extra'}->{'misc_args'}});
      }
    } else {
      # determine max columns based on prototypes
      my $arguments_line = $multitable->{'contents'}->[0];
      if (exists($arguments_line->{'contents'})) {
        for (my $i = 0; $i < scalar(@{$arguments_line->{'contents'}}); $i++) {
          my $argument = $arguments_line->{'contents'}->[$i];
          if (exists($argument->{'extra'})
              and $argument->{'extra'}->{'bracketed_prototype'}) {
            $max_columns++;
          } elsif (!Texinfo::Common::empty_spaces_argument($argument)) {
            foreach my $content (@{$argument->{'contents'}}) {
              if (!exists($content->{'text'})) {
                if (!exists($content->{'cmdname'})
                    or ($content->{'cmdname'} ne 'c'
                        and $content->{'cmdname'} ne 'comment')) {
                _command_warn($self, $multitable,
                     __("unexpected argument on \@%s line: %s"),
                     $command,
                     Texinfo::Convert::Texinfo::convert_to_texinfo($content));
                }
              }
            # TODO non ignorable text should be a warning or an error - all prototypes
            # on a @multitable line should be in braces, as documented in the
            # Texinfo manual.
            }
          }
        }
        # current is the last argument.  A new element is added when
        # a closing bracket is found.  The last argument should only
        # contain space (or trailing text) in that case; if the last argument has
        # bracketed_prototype, it means that there was a brace opened and
        # not closed.
        if (exists($current->{'extra'})
            and $current->{'extra'}->{'bracketed_prototype'}) {
          _command_error($self, $current, __("misplaced {"));
        }
      }
      if (!$max_columns) {
        _command_warn($self, $multitable,
                             __("empty multitable"));
      }
    }
    $multitable->{'extra'} = {} if (!exists($multitable->{'extra'}));
    $multitable->{'extra'}->{'max_columns'} = $max_columns;
  }
  $current = $current->{'parent'};
  if ($current->{'type'} eq 'arguments_line') {
    $current = $current->{'parent'};
  }
  delete $current->{'remaining_args'};

  # arguments_line type element
  my $arguments_line = $current->{'contents'}->[0];
  my $block_line_arg = $arguments_line->{'contents'}->[0];

  # @float args
  if ($command eq 'float') {
    if (scalar(@{$arguments_line->{'contents'}} >= 2)) {
      my $float_label_element = $arguments_line->{'contents'}->[1];
      _check_register_target_element_label($self, $float_label_element,
                                           $current, $source_info);
    }

    my $float_type = _parse_float_type($current,
                                       $arguments_line->{'contents'}->[0]);

    my $float_section_relations = $self->{'current_section'};
    push @{$document->{'listoffloats_list'}->{$float_type}},
                         [$current, $float_section_relations];

    # all the commands with @item
  } elsif ($blockitem_commands{$command}) {
    if ($command eq 'enumerate') {
      my ($arg, $surplus)
          = Texinfo::Common::simple_arg_text($block_line_arg);
      if (defined($arg)) {
        if ($surplus) {
          _command_error($self, $current,
                      __("superfluous argument to \@%s"), $command);
        }
        if ($arg ne '' and $arg !~ /^(\d+|[[:alpha:]])$/) {
          _command_error($self, $current,
                      __("bad argument to \@%s"), $command);
        }
      } elsif ($surplus) {
        _command_error($self, $current,
                      __("bad argument to \@%s"), $command);
      }
    } elsif ($command eq 'itemize') {
    # Check if command_as_argument isn't an accent command
      my $command_as_argument
        = Texinfo::Common::block_line_command_as_argument($block_line_arg);
      if (!defined($command_as_argument)) {
        my $arg
          = Texinfo::Common::block_line_argument_command($block_line_arg);
        if (defined($arg)) {
          my $cmdname = $arg->{'cmdname'};
          if (exists($brace_commands{$cmdname})
              and $brace_commands{$cmdname} eq 'accent') {
            _command_warn($self, $current,
                __("accent command `\@%s' not allowed as \@%s argument"),
                $cmdname, $command);
          }
        }
      }

      # if the command as argument does not have braces but it is
      # not a mark (noarg) command, warn
      if (defined($command_as_argument)
          and !exists($command_as_argument->{'contents'})
          and $brace_commands{$command_as_argument->{'cmdname'}} ne 'noarg') {
        my $cmdname = $command_as_argument->{'cmdname'};
        _command_warn($self, $current, __("\@%s expected braces"),
                             $cmdname);
      }
    } elsif ($block_commands{$command} eq 'item_line') {
      my $command_as_argument
        = Texinfo::Common::block_line_command_as_argument($block_line_arg);
      if (!defined($command_as_argument)) {
        if (!Texinfo::Common::empty_spaces_argument($block_line_arg)) {
          my $texi_arg
            = Texinfo::Convert::Texinfo::convert_contents_to_texinfo(
                                                             $block_line_arg);
          _command_error($self, $current,
                                __("bad argument to \@%s: %s"),
                                $command, $texi_arg);
        } else {
          _command_error($self, $current,
                                __("missing \@%s argument"),
                                $command);
        }
      }
      if (defined($command_as_argument)
          and $self->{'brace_commands'}->{$command_as_argument->{'cmdname'}}
                                                                eq 'noarg') {
        _command_error($self, $current,
  __("command \@%s not accepting argument in brace should not be on \@%s line"),
            $command_as_argument->{'cmdname'},
            $current->{'cmdname'});
        $command_as_argument = undef;
      }
    }
    push @{$current->{'contents'}},
      Texinfo::TreeElement::new({'type' => 'before_item',
                                 'parent' => $current});
    $current = $current->{'contents'}->[-1];
  } elsif (not $commands_args_number{$command}
           and not exists($variadic_commands{$command})
           and !Texinfo::Common::empty_spaces_argument($block_line_arg)) {
    # expand the contents to avoid surrounding spaces
    my $texi_arg
      = Texinfo::Convert::Texinfo::convert_contents_to_texinfo(
                                                          $block_line_arg);
    _command_warn($self, $current,
                         __("unexpected argument on \@%s line: %s"),
                         $command, $texi_arg);
  }
  if ($block_commands{$command} eq 'conditional') {
    my $ifvalue_true = 0;
    my $bad_line = 1;
    if ($command eq 'ifclear' or $command eq 'ifset'
        or $command eq 'ifcommanddefined'
        or $command eq 'ifcommandnotdefined') {
      my ($name, $surplus_arg)
        = Texinfo::Common::simple_arg_text($block_line_arg);
      if (!defined($name) or $name !~ /\S/) {
        _line_error($self, sprintf(
            __("\@%s requires a name"), $command), $source_info);
        $bad_line = 0;
      } else {
        if ($command eq 'ifclear' or $command eq 'ifset') {
          # REVALUE
          if ($name =~ /^[\w\-][^\s{\\}~`\^+"<>|@]*$/) {
            if ((exists($self->{'values'}->{$name}) and $command eq 'ifset')
                 or (!exists($self->{'values'}->{$name})
                     and $command eq 'ifclear')) {
              $ifvalue_true = 1;
            }
            print STDERR "CONDITIONAL \@$command $name: $ifvalue_true\n"
                                        if ($self->{'conf'}->{'DEBUG'});
            $bad_line = 0;
          }
        } else { # $command eq 'ifcommanddefined' or 'ifcommandnotdefined'
          # REMACRO
          if ($name =~ /^[[:alnum:]][[:alnum:]\-]*$/) {
            my $command_is_defined = (
              exists($all_commands{$name})
              or defined($self->{'macros'}->{$name})
              or defined($self->{'definfoenclose'}->{$name})
              or exists($self->{'aliases'}->{$name})
              or defined($self->{'index_entry_commands'}->{$name})
            );
            if (($command_is_defined
                 and $command eq 'ifcommanddefined')
                or (! $command_is_defined
                    and $command eq 'ifcommandnotdefined')) {
              $ifvalue_true = 1;
            }
            print STDERR "CONDITIONAL \@$command $name: $ifvalue_true\n"
                                         if ($self->{'conf'}->{'DEBUG'});
            $bad_line = 0;
          }
        }
      }
      _line_error($self, sprintf(
        __("bad name for \@%s"), $command), $source_info)
         if ($bad_line);
    } elsif ($command =~ /^ifnot(.*)/) {
      $ifvalue_true = 1 if !($self->{'expanded_formats_hash'}->{$1}
                     # exception as explained in the texinfo manual
                     or ($1 eq 'info'
                         and $self->{'expanded_formats_hash'}->{'plaintext'}));
      print STDERR "CONDITIONAL \@$command format $1: $ifvalue_true\n"
                                          if ($self->{'conf'}->{'DEBUG'});
    } else {
      die unless ($command =~ /^if(.*)/);
      $ifvalue_true = 1 if ($self->{'expanded_formats_hash'}->{$1}
              or ($1 eq 'info'
                  and $self->{'expanded_formats_hash'}->{'plaintext'}));
      print STDERR "CONDITIONAL \@$command format $1: $ifvalue_true\n"
                                       if ($self->{'conf'}->{'DEBUG'});
    }
    if ($ifvalue_true) {
      my $conditional_element = $current;
      $current = $current->{'parent'};
      my $conditional_command = _pop_element_from_contents($self, $current);
      die "BUG popping\n" if ($conditional_element ne $conditional_command);
      delete $conditional_command->{'parent'};
      my $source_mark = {'sourcemark_type' => 'expanded_conditional_command',
                         'status' => 'start',
                         'element' => $conditional_command};
      _register_source_mark($self, $current, $source_mark);
      print STDERR "PUSH BEGIN COND $command\n"
          if ($self->{'conf'}->{'DEBUG'});
      push @{$self->{'conditional_stack'}}, [$command, $source_mark];
    }
  }
  if ($block_commands{$command} eq 'menu') {
    push @{$current->{'contents'}},
      Texinfo::TreeElement::new({'type' => 'menu_comment',
                                 'parent' => $current,
                                 'contents' => [] });
    $current = $current->{'contents'}->[-1];
    print STDERR "MENU_COMMENT OPEN\n" if ($self->{'conf'}->{'DEBUG'});
  }
  if ($block_commands{$command} eq 'format_raw'
      and $self->{'expanded_formats_hash'}->{$command}) {
    push @{$current->{'contents'}},
      Texinfo::TreeElement::new({ 'type' => 'rawpreformatted',
                                  'parent' => $current });
    $current = $current->{'contents'}->[-1];
  }
  $current = _begin_preformatted($self, $current)
    unless ($block_commands{$command} eq 'raw'
            or $block_commands{$command} eq 'conditional');

  return $current;
}

sub _end_line_menu_entry($$$) {
  my ($self, $current, $source_info) = @_;

  my $empty_menu_entry_node = 0;
  my $end_comment;
  if ($current->{'type'} eq 'menu_entry_node') {
    if (exists($current->{'contents'})
        and exists($current->{'contents'}->[-1]->{'cmdname'})
        and ($current->{'contents'}->[-1]->{'cmdname'} eq 'c'
             or $current->{'contents'}->[-1]->{'cmdname'} eq 'comment')) {
      $end_comment = _pop_element_from_contents($self, $current);
    }
    if (not exists($current->{'contents'})
         # empty if only the end of line or spaces, including non ascii spaces
         or (scalar(@{$current->{'contents'}}) == 1
             and exists($current->{'contents'}->[-1]->{'text'})
             and $current->{'contents'}->[-1]->{'text'} !~ /\S/)) {
      $empty_menu_entry_node = 1;
      push @{$current->{'contents'}}, $end_comment if ($end_comment);
    }
  }
  # we abort the menu entry if there is no node name
  if ($empty_menu_entry_node or $current->{'type'} eq 'menu_entry_name') {
    my $description_or_menu_comment;
    my $menu_type_reopened = 'menu_description';
    print STDERR "FINALLY NOT MENU ENTRY\n" if ($self->{'conf'}->{'DEBUG'});
    my $menu = $current->{'parent'}->{'parent'};
    my $menu_entry = _pop_element_from_contents($self, $menu);
    if (exists($menu->{'contents'})
        and exists($menu->{'contents'}->[-1]->{'type'})
        and $menu->{'contents'}->[-1]->{'type'} eq 'menu_entry') {
      my $entry = $menu->{'contents'}->[-1];
      my $description;
      foreach my $entry_element (reverse(@{$entry->{'contents'}})) {
        if ($entry_element->{'type'} eq 'menu_entry_description') {
          $description = $entry_element;
          last;
        }
      }
      if ($description) {
        $description_or_menu_comment = $description;
      } else {
        # Normally this cannot happen
        _bug_message($self, "no description in menu_entry",
                             $source_info, $current);
        push @{$entry->{'contents'}},
          Texinfo::TreeElement::new({'type' => 'menu_entry_description',
                                     'parent' => $entry, });
        $description_or_menu_comment = $entry->{'contents'}->[-1];
      }
    } elsif (exists($menu->{'contents'})
             and $menu->{'contents'}->[-1]->{'type'} eq 'menu_comment') {
      $description_or_menu_comment = $menu->{'contents'}->[-1];
      $menu_type_reopened = 'menu_comment';
    }
    if ($description_or_menu_comment) {
      $current = $description_or_menu_comment;
      if (exists($current->{'contents'})
          and $current->{'contents'}->[-1]->{'type'} eq 'preformatted') {
        $current = $current->{'contents'}->[-1];
      } else {
        # this should not happen
        _bug_message($self, "description or menu comment not in preformatted",
                            $source_info, $current);
        push @{$current->{'contents'}},
          Texinfo::TreeElement::new({'type' => 'preformatted',
                                     'parent' => $current, });
        $current = $current->{'contents'}->[-1];
      }
    } else {
      push @{$menu->{'contents'}},
        Texinfo::TreeElement::new({'type' => 'menu_comment',
                                   'parent' => $menu,
                                   'contents' => [] });
      $current = $menu->{'contents'}->[-1];
      push @{$current->{'contents'}},
        Texinfo::TreeElement::new({'type' => 'preformatted',
                                   'parent' => $current, });
      $current = $current->{'contents'}->[-1];
      print STDERR "THEN MENU_COMMENT OPEN\n" if ($self->{'conf'}->{'DEBUG'});
    }
    # source marks tested in t/*macro.t macro_in_menu_comment_like_entry
    while (@{$menu_entry->{'contents'}}) {
      my $arg = shift @{$menu_entry->{'contents'}};
      if (exists($arg->{'text'})) {
        $current = _merge_text($self, $current, $arg->{'text'}, $arg);
      } elsif ($arg->{'contents'}) {
        while (@{$arg->{'contents'}}) {
          my $content = shift @{$arg->{'contents'}};
          if (exists($content->{'text'})) {
            $current = _merge_text($self, $current, $content->{'text'},
                                   $content);
            $content = undef;
          } else {
            $content->{'parent'} = $current;
            push @{$current->{'contents'}}, $content;
          }
        }
        $arg->{'contents'} = undef;
      }
      $arg = undef;
    }
    # MENU_COMMENT open
    $menu_entry = undef;
  } else {
    print STDERR "MENU ENTRY END LINE\n" if ($self->{'conf'}->{'DEBUG'});
    $current = $current->{'parent'};
    my $trailing_space;
    my $menu_entry = $current;
    ($current, $trailing_space)
       = _enter_menu_entry_node($self, $current, $source_info);
    # put before the description
    if (defined($trailing_space)) {
      splice(@{$menu_entry->{'contents'}}, -1, 0, $trailing_space);
    }
    if (defined($end_comment)) {
      $end_comment->{'parent'} = $current;
      push @{$current->{'contents'}}, $end_comment;
    }
  }
  return $current;
}

# close constructs and do stuff at end of line (or end of the document)
sub _end_line($$$);
sub _end_line($$$) {
  my ($self, $current, $source_info) = @_;

  my $current_old = $current;

  my $prev_element_type;
  if (exists($current->{'contents'})) {
    my $prev_element = $current->{'contents'}->[-1];
    $prev_element_type = $prev_element->{'type'};
  }

  # a line consisting only of spaces.
  if (defined($prev_element_type)
      and $prev_element_type eq 'empty_line') {
    print STDERR "END EMPTY LINE in "
        . Texinfo::Common::debug_print_element($current)."\n"
          if ($self->{'conf'}->{'DEBUG'});
    if ($current->{'type'} eq 'paragraph') {
      # Remove empty_line element.
      my $empty_line = _pop_element_from_contents($self, $current);
      print STDERR "CLOSE PARA\n" if ($self->{'conf'}->{'DEBUG'});
      $current = _close_container($self, $current, $source_info);
      push @{$current->{'contents'}}, $empty_line;
    } elsif ($current->{'type'} eq 'preformatted'
             and $current->{'parent'}->{'type'} eq 'menu_entry_description')  {
      # happens for an empty line following a menu_description
      my $empty_line = _pop_element_from_contents($self, $current);
      my $preformatted = $current;
      $current = $current->{'parent'};
      if (not exists($preformatted->{'contents'})) {
        my $empty_preformatted = _pop_element_from_contents($self, $current);
        # it should not be possible to have associated source marks
        # as the source marks are either associated to the menu description
        # or to the empty line after the menu description.  Leave a message
        # in case it happens in the future/some unexpected case.
        if (exists($empty_preformatted->{'source_marks'})) {
          print STDERR "BUG: source_marks in menu description preformatted\n";
        }
      }

      # first parent is menu_entry
      $current = $current->{'parent'}->{'parent'};

      push @{$current->{'contents'}},
            Texinfo::TreeElement::new({ 'type' => 'menu_comment',
                                        'parent' => $current,
                                        'contents' => [] });
      $current = $current->{'contents'}->[-1];
      push @{$current->{'contents'}},
            Texinfo::TreeElement::new({ 'type' => 'preformatted',
                                        'parent' => $current,
                                        'contents' => [] });
      $current = $current->{'contents'}->[-1];
      push @{$current->{'contents'}}, $empty_line;
      print STDERR "MENU: END DESCRIPTION, OPEN COMMENT\n"
                                   if ($self->{'conf'}->{'DEBUG'});
    } elsif (_top_context($self) eq 'ct_paragraph') {
      # in a paragraph, but not directly.  For instance an empty line
      # in a style brace @-command
      $current = _end_paragraph($self, $current, $source_info);
    } elsif (_top_context($self) eq 'ct_base') {
      # closes no_paragraph brace commands that are not context brace
      # commands but contain a new line, anchor for example
      $current = _close_all_style_commands($self, $current, $source_info);
    # TODO Close brace commands in more contexts?  Other contexts here could
    # be ct_preformatted, ct_rawpreformatted, ct_math, ct_inlineraw.
    # There are t.*.t tests with empty line in brace command in each of
    # these contexts.
    }

  # end of a menu line.
  } elsif ($current->{'type'} eq 'menu_entry_name'
           or $current->{'type'} eq 'menu_entry_node') {
    $current = _end_line_menu_entry($self, $current, $source_info);
  # block command lines
  } elsif ($current->{'type'} eq 'argument') {
    my $command = _argument_command($current);
    my $cmdname = $command->{'cmdname'};
    if (exists($block_commands{$cmdname})) {
      $current = _end_line_starting_block($self, $current, $source_info);
    } elsif (exists($line_commands{$cmdname}) or $cmdname eq 'item'
             or $command->{'type'} eq 'index_entry_command') {
      # misc command line arguments
      # Never go here if lineraw/noarg/...
      $current = _end_line_misc_line($self, $current, $source_info);
    }
  }

  # this happens if there is a nesting of @-commands on a line, for
  # instance line commands, but also bogus brace commands
  # without args or not closed.   They are reprocessed here.
  my $top_context = _top_context($self);
  if (($top_context eq 'ct_line'
       and defined($self->{'context_command_stack'}->[-1]))
      or $top_context eq 'ct_def') {
    print STDERR "Still opened line/block command $top_context: "
      .Texinfo::Common::debug_print_element($current, 1)."\n"
        if ($self->{'conf'}->{'DEBUG'});

    # should correspond to a bogus brace @-commands without argument
    # followed by spaces only, and not by newline, at the end of the document
    # on a line/def command
    if (exists($current->{'cmdname'})
      and exists($self->{'brace_commands'}->{$current->{'cmdname'}})) {
      _line_error($self, sprintf(__("\@%s expected braces"),
                         $current->{'cmdname'}), $source_info);
      $current = $current->{'parent'};
    }

    if ($top_context eq 'ct_def') {
      while ($current->{'parent'}
            and
             !(exists($current->{'parent'}->{'extra'})
               and exists($current->{'parent'}->{'extra'}->{'def_command'}))) {
        $current = _close_current($self, $current, $source_info);
      }
    } else {
      while (exists($current->{'parent'})) {
        if ($current->{'type'} eq 'argument') {
          my $command = _argument_command($current);
          my $cmdname = $command->{'cmdname'};
          # do not close line here, but let the argument be closed
          # below by the call to end_line.
          if ($command->{'type'} eq 'index_entry_command'
              or exists($line_commands{$cmdname})
              or exists($block_commands{$cmdname})
              or $cmdname eq 'item') {
            last;
          }
        }

        # in addition to brace command argument there could be brace
        # commands not closed.
        $current = _close_current($self, $current, $source_info);
      }
    }

    # check for infinite loop bugs...
    if ($current eq $current_old) {
      my $indent_str = '- ';
      my $tree_msg
            = $indent_str . Texinfo::Common::debug_print_element($current);
      while ($current->{'parent'}) {
        $indent_str = '-'.$indent_str;
        $current = $current->{'parent'};
        $tree_msg
            .= $indent_str . Texinfo::Common::debug_print_element($current);
      }
      _bug_message($self, "Nothing closed while a line context remains\n"
                                                                . $tree_msg,
                          $source_info);
      die;
    }

    $current = _end_line($self, $current, $source_info);
  }
  return $current;
}

sub _check_register_target_element_label($$$$) {
  my ($self, $label_element, $target_element, $source_info) = @_;

  my $normalized;
  if (defined($label_element)
      and !Texinfo::Common::empty_spaces_argument($label_element)) {
    my $external_link
      = Texinfo::Common::parse_node_manual($label_element);
    if ($external_link) {
      _line_error($self, sprintf(__("syntax for an external node used for `%s'"),
       Texinfo::Convert::Texinfo::convert_contents_to_texinfo(
                                                        $label_element)),
                         $source_info);
    }
    $normalized
      = Texinfo::Convert::NodeNameNormalization::convert_to_node_identifier(
          $label_element);
    if ($normalized !~ /[^-]/) {
      _line_error($self, sprintf(__("empty node name after expansion `%s'"),
        Texinfo::Convert::Texinfo::convert_contents_to_texinfo(
                                                        $label_element)),
                                 $target_element->{'source_info'});
      $normalized = undef;
    }
  }
  push @{$self->{'document'}->{'labels_list'}}, [$target_element, $normalized];
  return $normalized;
}

# Return 1 if an element is all whitespace.
# Note that this function isn't completely reliable because it
# doesn't look deep into the element tree.
# Consistent with XS parser
sub _check_empty_expansion($) {
  my $current = shift;

  foreach my $content (@$current) {
    if (!((exists($content->{'cmdname'})
           and ($content->{'cmdname'} eq ' ' or $content->{'cmdname'} eq "\t"
                or $content->{'cmdname'} eq "\n"
                or $content->{'cmdname'} eq 'c'
                or $content->{'cmdname'} eq 'comment'
                or $content->{'cmdname'} eq ':'))
           or (exists($content->{'text'})
               and ($content->{'text'} !~ /\S/
                    or $content->{'type'} eq 'ignorable_delimiter')))) {
      return 0;
    }
  }
  return 1;
}

sub _register_extra_menu_entry_information($$;$) {
  my ($self, $current, $source_info) = @_;

  my $menu_entry_node;
  my $space_element;
  my $contents_nr = scalar(@{$current->{'contents'}});
  for (my $i = 0; $i < $contents_nr; $i++) {
    my $arg = $current->{'contents'}->[$i];
    if ($arg->{'type'} eq 'menu_entry_name') {
      if (not exists($arg->{'contents'})) {
        _line_warn($self, sprintf(__("empty menu entry name in `%s'"),
                   Texinfo::Convert::Texinfo::convert_to_texinfo($current)),
                          $source_info);
      }
    } elsif ($arg->{'type'} eq 'menu_entry_node') {
      my $isolated = _isolate_trailing_space($arg, 'normal_text');
      if ($isolated) {
        $space_element = _pop_element_from_contents($self, $arg);
      }
      if (! exists($arg->{'contents'})) {
        my $format_menu = $self->{'conf'}->{'FORMAT_MENU'};
        if ($format_menu eq 'menu' or $format_menu eq 'menu_no_detailmenu') {
          _line_error($self, __("empty node name in menu entry"), $source_info);
        }
      } else {
        $menu_entry_node = $arg;
        my %parsed_entry_node;
        Texinfo::Common::parse_node_manual($arg, \%parsed_entry_node);
        if (scalar(keys(%parsed_entry_node))) {
          foreach my $label_info (keys(%parsed_entry_node)) {
            $arg->{'extra'} = {} if (!exists($arg->{'extra'}));
            $arg->{'extra'}->{$label_info}
              = $parsed_entry_node{$label_info};
          }
        } else {
          _bug_message($self, "No label info for menu_entry_node contents",
                              $source_info, $current);
        }
      }
    }
  }
  return ($menu_entry_node, $space_element);
}

sub _enter_menu_entry_node($$$) {
  my ($self, $current, $source_info) = @_;

  $current->{'source_info'} = {%$source_info};

  my ($menu_entry_node, $space_element)
    = _register_extra_menu_entry_information($self, $current, $source_info);
  push @{$self->{'document'}->{'internal_references'}}, $menu_entry_node
     if (defined($menu_entry_node));

  my $description
    = Texinfo::TreeElement::new({ 'type' => 'menu_entry_description',
                                  'parent' => $current });
  push @{$current->{'contents'}}, $description;

  $current = $description;
  push @{$current->{'contents'}},
        Texinfo::TreeElement::new({'type' => 'preformatted',
                                   'parent' => $current, });
  $current = $current->{'contents'}->[-1];
  return ($current, $space_element);
}

# If the container can hold a command as an argument, determined as
# parent element taking a command as an argument, like
# @itemize @bullet, and the command as argument being the only content.
sub _parent_of_command_as_argument($) {
  my $current = shift;

  return (defined($current)
      and $current->{'type'} eq 'argument'
      and exists($current->{'parent'})
      and exists($current->{'parent'}->{'parent'})
      and exists($current->{'parent'}->{'parent'}->{'cmdname'})
      and ($current->{'parent'}->{'parent'}->{'cmdname'} eq 'itemize'
           or ($block_commands{$current->{'parent'}->{'parent'}->{'cmdname'}}
               and $block_commands{$current->{'parent'}->{'parent'}->{'cmdname'}}
                                                                eq 'item_line'))
      and (scalar(@{$current->{'contents'}}) == 1
           or (scalar(@{$current->{'contents'}}) == 2
               and exists($current->{'contents'}->[0]->{'text'})
               and $current->{'contents'}->[0]->{'text'} !~ /\S/)));
}

# register command_as_argument_kbd_code
sub _register_command_as_argument($$) {
  my ($self, $cmd_as_arg) = @_;

  if ($cmd_as_arg->{'cmdname'} eq 'kbd'
      and _kbd_formatted_as_code($self)) {
    my $command_element = $cmd_as_arg->{'parent'}->{'parent'}->{'parent'};

    print STDERR "FOR PARENT \@$command_element->{'cmdname'} ".
           "command_as_argument $cmd_as_arg->{'cmdname'}\n"
                if ($self->{'conf'}->{'DEBUG'});

    $command_element->{'extra'} = {}
       if (!exists($command_element->{'extra'}));
    $command_element->{'extra'}->{'command_as_argument_kbd_code'} = 1;
  }
}

sub _is_index_element($$) {
  my ($self, $element) = @_;

  if (!$element->{'cmdname'}
      or (!$self->{'index_entry_commands'}->{$element->{'cmdname'}}
          and $element->{'cmdname'} ne 'subentry')) {
    return 0;
  }
  return 1;
}

# NOTE - this sub has an XS override
sub _parse_command_name {
  my ($line) = @_;
  # REMACRO
  my ($at_command, $single_letter_command)
   = ($line =~ /^([[:alnum:]][[:alnum:]-]*)
                |^(["'~\@&\}\{,\.!\? \t\n\*\-\^`=:\|\/\\])
                /x);

  my $command;
  my $is_single_letter = 0;
  if ($single_letter_command) {
    $command = $single_letter_command;
    $is_single_letter = 1;
  } elsif (defined($at_command) and $at_command ne '') {
    $command = $at_command;
  }
  return ($command, $is_single_letter);
}

# This combines several regular expressions used in '_parse_texi' to
# look at what is next on the remaining part of the line.
# NOTE - this sub has an XS override
sub _parse_texi_regex {
  my ($line) = @_;

  # REMACRO
  my ($arobase, $open_brace, $close_brace, $comma,
      $asterisk, $form_feed, $menu_only_separator, $misc_text)
    = ($line =~ /^(@)
                |^(\{)
                |^(\})
                |^(,)
                |^(\*)
                |^(\f)
                |^([:\t.])
                |^([^{}@,:\t.\n\f]+)
                /x);

  if ($asterisk) {
    ($misc_text) = ($line =~ /^([^{}@,:\t.\n\f]+)/);
  }

  return ($arobase, $open_brace, $close_brace, $comma,
    $asterisk, $form_feed, $menu_only_separator, $misc_text);
}

sub _check_line_directive($$$$) {
  my ($self, $current, $line, $source_info) = @_;

  if ($self->{'conf'}->{'CPP_LINE_DIRECTIVES'}
      and defined($source_info->{'file_name'})
      and $source_info->{'file_name'} ne ''
      and !defined($source_info->{'macro'})
      and $line =~ /^\s*#\s*(line)? (\d+)(( "([^"]+)")(\s+\d+)*)?\s*$/) {
    _save_line_directive($self, int($2), $5);
    my $line_directive_source_mark = {'sourcemark_type' => 'line_directive',
                                      'line' => $line};
    _register_source_mark($self, $current, $line_directive_source_mark);
    return 1;
  }
  return 0;
}

# Check whether $COMMAND can appear within $CURRENT->{'parent'}.
sub _check_valid_nesting($$$$) {
  my ($self, $current, $command, $source_info) = @_;

  my $invalid_parent;
  # error messages for forbidden constructs, like @node in @r,
  # block command on line command, @xref in @anchor or node...
  if (exists($current->{'parent'})) {
    my $parent_command;
    if ($current->{'parent'}->{'type'} eq 'arguments_line') {
      $parent_command = $current->{'parent'}->{'parent'};
    } else {
      $parent_command = $current->{'parent'};
    }
    if (exists($parent_command->{'cmdname'})) {
      if (defined($self->{'valid_nestings'}
                                   ->{$parent_command->{'cmdname'}})
          and !$self->{'valid_nestings'}
                             ->{$parent_command->{'cmdname'}}->{$command}
          # we make sure that we are on a root @-command line and
          # not in contents
          and (!$root_commands{$parent_command->{'cmdname'}}
               or $current->{'type'} eq 'argument')
          # we make sure that we are on a block @-command line and
          # not in contents
          and (!defined($block_commands{$parent_command->{'cmdname'}})
               or $current->{'type'} eq 'argument')
          # we make sure that we are on an @item/@itemx line and
          # not in an @enumerate, @multitable or @itemize @item.
          and (($parent_command->{'cmdname'} ne 'itemx'
                and $parent_command->{'cmdname'} ne 'item')
               or $current->{'type'} eq 'argument')) {
        $invalid_parent = $parent_command->{'cmdname'};
      }
    }
  }

  if (defined($invalid_parent)) {
    _line_warn($self, sprintf(__("\@%s should not appear in \@%s"),
              $command, $invalid_parent), $source_info);
  }
}

sub _check_valid_nesting_context($$$) {
  my ($self, $command, $source_info) = @_;

  if (($command eq 'caption' or $command eq 'shortcaption')
      and $self->{'nesting_context'}->{'caption'}) {
    _line_warn($self, sprintf(
        __("\@%s should not appear anywhere inside caption"),
          $command), $source_info);
    return;
  }

  my $invalid_context;
  if ($command eq 'footnote' and $self->{'nesting_context'}->{'footnote'}) {
    $invalid_context = 'footnote';
  } elsif (defined($self->{'nesting_context'}->{'basic_inline_stack'})
       and @{$self->{'nesting_context'}->{'basic_inline_stack'}} > 0
       and !$in_basic_inline_commands{$command}) {
    $invalid_context
      = $self->{'nesting_context'}->{'basic_inline_stack'}->[-1];
  }

  if ($invalid_context) {
    _line_warn($self, sprintf(
          __("\@%s should not appear anywhere inside \@%s"),
              $command, $invalid_context), $source_info);
    return;
  }

  if (defined($self->{'nesting_context'}->{'basic_inline_stack_on_line'})
       and @{$self->{'nesting_context'}->{'basic_inline_stack_on_line'}} > 0
       and !$in_basic_inline_commands{$command}) {
    $invalid_context
      = $self->{'nesting_context'}->{'basic_inline_stack_on_line'}->[-1];
  } elsif (defined($self->{'nesting_context'}->{'basic_inline_stack_block'})
       and @{$self->{'nesting_context'}->{'basic_inline_stack_block'}} > 0
       and !$in_basic_inline_commands{$command}) {
    $invalid_context
      = $self->{'nesting_context'}->{'basic_inline_stack_block'}->[-1];
  }

  if ($invalid_context
        and $contain_basic_inline_with_refs_commands{$invalid_context}) {
    if ($ok_in_basic_inline_with_refs_commands{$command}) {
      undef $invalid_context;
    }
  }

  if ($invalid_context) {
    _line_warn($self, sprintf(
          __("\@%s should not appear on \@%s line"),
              $command, $invalid_context), $source_info);
    return;
  }

  if (defined($self->{'nesting_context'}->{'regions_stack'})
       and @{$self->{'nesting_context'}->{'regions_stack'}} > 0) {
    if ($not_in_region_commands{$command}) {
      $invalid_context = $self->{'nesting_context'}->{'regions_stack'}->[-1];
    }
  }

  if ($invalid_context) {
    _line_warn($self, sprintf(
          __("\@%s should not appear in \@%s block"),
              $command, $invalid_context), $source_info);
  }
  return;
}

sub _setup_document_root_and_before_node_section() {
  my $before_node_section
    = Texinfo::TreeElement::new({ 'type' => 'before_node_section' });
  my $document_root
    = Texinfo::TreeElement::new({ 'contents' => [$before_node_section],
                                  'type' => 'document_root' });
  $before_node_section->{'parent'} = $document_root;
  return $before_node_section;
}

sub _new_value_element($$;$$) {
  my ($command, $flag, $current, $spaces_element) = @_;

  my $value_elt = Texinfo::TreeElement::new({'cmdname' => $command,
                                             'type' => 'normal_command',
                                             'contents' => [] });
  $value_elt->{'parent'} = $current if (defined($current));
  my $argument
    = Texinfo::TreeElement::new({'type' => 'argument',
                                 'contents' => [], 'parent' => $value_elt});
  push @{$argument->{'contents'}}, $spaces_element
    if (defined($spaces_element));
  push @{$argument->{'contents'}},
    Texinfo::TreeElement::new({'type' => 'ignorable_delimiter',
                               'text' => '{'});
  push @{$value_elt->{'contents'}}, $argument;
  push @{$argument->{'contents'}},
            Texinfo::TreeElement::new({'text' => $flag,
                                       'type' => 'normal_text'});
  push @{$argument->{'contents'}},
    Texinfo::TreeElement::new({'type' => 'ignorable_delimiter',
                               'text' => '}'});
  return $value_elt;
}

sub _handle_macro($$$$$$) {
  my ($self, $current, $line, $source_info, $command, $from_alias) = @_;

  my $expanded_macro = $self->{'macros'}->{$command}->{'element'};

  # It is important to check for expansion before the expansion and
  # not after, as during the expansion, the text may go past the
  # call.  In particular for user defined linemacro which generally
  # get the final new line from following text.
  $self->{'macro_expansion_nr'}++;
  print STDERR "MACRO EXPANSION NUMBER $self->{'macro_expansion_nr'} $command\n"
    if ($self->{'conf'}->{'DEBUG'});

  my $error;
  # TODO use a different counter for linemacro?
  if ($self->{'conf'}->{'MAX_MACRO_CALL_NESTING'}
      and $self->{'macro_expansion_nr'}
                  > $self->{'conf'}->{'MAX_MACRO_CALL_NESTING'}) {
    _line_warn($self, sprintf(__(
  "macro call nested too deeply (set MAX_MACRO_CALL_NESTING to override; current value %d)"),
          $self->{'conf'}->{'MAX_MACRO_CALL_NESTING'}), $source_info);
    $error = 1;
  }

  if ($expanded_macro->{'cmdname'} ne 'rmacro') {
    foreach my $input (@{$self->{'input'}}[0..$#{$self->{'input'}}-1]) {
      if (defined($input->{'input_source_info'}->{'macro'})
          and $input->{'input_source_info'}->{'macro'} eq $command) {
        # TODO different message for linemacro?
        _line_error($self, sprintf(__(
       "recursive call of macro %s is not allowed; use \@rmacro if needed"),
                                   $command), $source_info);
        $error = 1;
        last;
      }
    }
  }

  my $macro_call_element
    = Texinfo::TreeElement::new(
                       {'type' => $expanded_macro->{'cmdname'}.'_call',
                        'cmdname' => $command,
                        'contents' => []});

  if ($from_alias) {
    $macro_call_element->{'extra'} = {}
       if (!exists($macro_call_element->{'extra'}));
    $macro_call_element->{'extra'}->{'alias_of'} = $from_alias;
  }

  if ($expanded_macro->{'cmdname'} eq 'linemacro') {
    ($line, $source_info)
     = _expand_linemacro_arguments($self, $expanded_macro, $line, $source_info,
                                   $macro_call_element);
  } else {
    my $args_number = scalar(@{$expanded_macro->{'extra'}->{'formal_args'}});
    if ($line =~ /^\s*{/) { # } macro with args
      ($line, $source_info)
       = _expand_macro_arguments($self, $expanded_macro, $line, $source_info,
                                 $macro_call_element);
    } elsif (($args_number >= 2) or ($args_number <1)) {
    # as agreed on the bug-texinfo mailing list, no warn when zero
    # arg and not called with {}.
      _line_warn($self, sprintf(__(
   "\@%s defined with zero or more than one argument should be invoked with {}"),
                                $command), $source_info)
         if ($args_number >= 2);
    } else {
      $macro_call_element->{'type'} = $expanded_macro->{'cmdname'}.'_call_line';
      my $arg_elt = Texinfo::TreeElement::new({'type' => 'argument',
                                         'parent' => $macro_call_element});
      push @{$macro_call_element->{'contents'}}, $arg_elt;
      while (1) {
        if ($line eq '') {
          ($line, $source_info) = _next_text($self, $arg_elt);
          if (!defined($line)) {
            $line = '';
            last;
          }
        } else {
          my $has_end_of_line = chomp $line;
          if (not exists($arg_elt->{'contents'})) {
            $arg_elt->{'contents'} = [];
            # if the macro invokation is immediatly followed by a newline,
            # the text element with be empty, and become an empty
            # ignorable_leading_space after trimming leading spaces.
            push @{$arg_elt->{'contents'}},
                  Texinfo::TreeElement::new({'text' => $line,
                                             'type' => 'normal_text'});
          } else {
            $arg_elt->{'contents'}->[0]->{'text'} .= $line;
          }
          if ($has_end_of_line) {
            $line = "\n";
            last;
          } else {
            $line = '';
          }
        }
      }
      _isolate_leading_trailing($self, $arg_elt, 1);
    }
  }

  # Keep the macro_call_element in the tree in source mark even if
  # the macro body is not expanded, in case there are source marks
  # in the macro_call_element.  If the macrobody is not expanded
  # the state of the source mark is not set to start, and there is
  # no source mark for an end of the macro call added.  The location
  # of the source marks could be wrong, but it is more important to
  # have an end for each started sourcemarks, even if the location is
  # approximate.

  delete $macro_call_element->{'contents'}
     if (scalar(@{$macro_call_element->{'contents'}}) == 0);
  my $args = Texinfo::Common::get_non_empty_brace_args($macro_call_element);

  my $sourcemark_type;
  if ($expanded_macro->{'cmdname'} eq 'linemacro') {
    $sourcemark_type = 'linemacro_expansion';
  } else {
    $sourcemark_type = 'macro_expansion';
  }
  my $macro_source_mark = {'sourcemark_type' => $sourcemark_type};
  $macro_source_mark->{'element'} = $macro_call_element;
  _register_source_mark($self, $current, $macro_source_mark);

  if ($error) {
    $self->{'macro_expansion_nr'}--;
    print STDERR "DROPPING CALL OF MACRO $command\n"
      if ($self->{'conf'}->{'DEBUG'});
    # goto funexit in XS parser
    return (undef, $line, $source_info);
  }

  $macro_source_mark->{'status'} = 'start';

  my $expanded = _expand_macro_body($self,
                            $self->{'macros'}->{$command},
                            $args, $source_info);

  my $expanded_macro_text;
  if (defined($expanded)) {
    chomp($expanded);
    $expanded_macro_text = $expanded;
  } else {
    # we want to always have a text for the source mark
    $expanded_macro_text = "";
  }

  print STDERR "MACROBODY: $expanded_macro_text".'||||||'."\n"
    if ($self->{'conf'}->{'DEBUG'});

  # first put the line that was interrupted by the macro call
  # on the input pending text stack
  _input_push_text($self, $line, $source_info->{'line_nr'});

  # Put expansion in front of the current line.
  _input_push_text($self, $expanded_macro_text, $source_info->{'line_nr'},
                   $expanded_macro->{'extra'}->{'macro_name'});

  $self->{'input'}->[0]->{'input_source_mark'} = $macro_source_mark;

  # not really important as line is ignored by the caller if there
  # was no macro expansion error
  $line = '';

 #funexit:
  return ($macro_call_element, $line, $source_info);
}

# to have similar code with the XS parser, the only returned information
# is whether some processing was done.  The line and current element are
# passed by reference. For the current element this is achieved by putting
# the element in an array reference which is passed to the function.
sub _handle_menu_entry_separators($$$$$$) {
  my ($self, $current_array_ref, $line_ref, $source_info, $asterisk,
      $menu_separator) = @_;

  my $current = $current_array_ref->[0];

  my $retval = 1;

  my $last_element;
  if (exists($current->{'contents'})) {
    $last_element = $current->{'contents'}->[-1];
  }

  # maybe a menu entry beginning: a * at the beginning of a menu line
  if ($current->{'type'} eq 'preformatted'
      and ($current->{'parent'}->{'type'} eq 'menu_comment'
           or $current->{'parent'}->{'type'} eq 'menu_entry_description')
      and $asterisk
      and defined($last_element)
      and $last_element->{'type'} eq 'empty_line'
      and $last_element->{'text'} eq '') {
    print STDERR "MENU STAR\n" if ($self->{'conf'}->{'DEBUG'});
    $$line_ref =~ s/^\*//;
    $last_element->{'type'} = 'internal_menu_star';
    $last_element->{'text'} = '*';
  # a space after a * at the beginning of a menu line
  } elsif (defined($last_element)
           and $last_element->{'type'} eq 'internal_menu_star') {
    if ($$line_ref !~ /^\s+/) {
      print STDERR "ABORT MENU STAR before: "
          ._debug_protect_eol($$line_ref)."\n" if ($self->{'conf'}->{'DEBUG'});
      $last_element->{'type'} = 'normal_text';
    } else {
      print STDERR "MENU ENTRY (certainly)\n" if ($self->{'conf'}->{'DEBUG'});
      # this is the menu star collected previously
      my $menu_star_element = _pop_element_from_contents($self, $current);
      $$line_ref =~ s/^(\s+)//;
      my $star_leading_spaces = '*' . $1;

      if ($current->{'type'} eq 'preformatted'
          and $current->{'parent'}->{'type'} eq 'menu_comment') {
        # close preformatted
        $current = _close_container($self, $current, $source_info);
        # close menu_comment
        $current = _close_container($self, $current, $source_info);
      } else {
        # if in the preceding menu entry description, first parent is preformatted,
        # second is the description, third is the menu_entry
        if ($current->{'type'} ne 'preformatted'
            or $current->{'parent'}->{'type'} ne 'menu_entry_description'
            or $current->{'parent'}->{'parent'}->{'type'} ne 'menu_entry'
            or (not $block_commands{$current->{'parent'}->{'parent'}->{'parent'}
                                                  ->{'cmdname'}} eq 'menu')) {
          _bug_message($self, "Not in menu comment nor description",
                               $source_info, $current);
        }
        # close preformatted
        $current = _close_container($self, $current, $source_info);
        # close menu_description
        $current = _close_container($self, $current, $source_info);
        # close menu_entry (which cannot actually be empty).
        $current = _close_container($self, $current, $source_info);
      }

      my $menu_entry
        = Texinfo::TreeElement::new({ 'type' => 'menu_entry',
                                       'parent' => $current, });
      my $leading_text
        = Texinfo::TreeElement::new({ 'type' => 'normal_text',
                                      'text' => $star_leading_spaces,});
      # transfer source marks from removed menu star to leading text
      _transfer_source_marks($menu_star_element, $leading_text);
      my $entry_name
        = Texinfo::TreeElement::new({ 'type' => 'menu_entry_name',
                                      'parent' => $menu_entry });
      push @{$current->{'contents'}}, $menu_entry;
      push @{$menu_entry->{'contents'}}, $leading_text;
      push @{$menu_entry->{'contents'}}, $entry_name;
      $current = $entry_name;
    }
  # After a separator in a menu, end of menu entry node or menu
  # entry name (. must be followed by a space to stop the node).
  } elsif ($menu_separator
           # if menu separator is not ':', it is [,\t.]
           and (($menu_separator ne ':'
                 and $current->{'type'} eq 'menu_entry_node')
                or ($menu_separator eq ':'
                    and $current->{'type'} eq 'menu_entry_name'))) {
    substr($$line_ref, 0, 1) = '';
    $current = $current->{'parent'};
    push @{$current->{'contents'}},
         Texinfo::TreeElement::new({ 'type' => 'normal_text',
                                     'text' => $menu_separator,});
  # after a separator in menu
  } elsif ($current->{'type'} eq 'menu_entry'
           and defined($last_element)
           and $last_element->{'type'} eq 'normal_text') {
    my $trailing_space;
    my $separator = $last_element->{'text'};
    print STDERR "AFTER menu_entry_separator $separator\n"
       if ($self->{'conf'}->{'DEBUG'});
    # Separator is ::.
    if ($separator eq ':' and $$line_ref =~ s/^(:)//) {
      $last_element->{'text'} .= $1;
      # Whitespace following the :: is subsequently appended to
      # the separator.
    # a . not followed by a space.  Not a separator.
    } elsif ($separator eq '.' and $$line_ref =~ /^\S/) {
      my $popped_element = _pop_element_from_contents($self, $current);
      $current = $current->{'contents'}->[-1];
      $current = _merge_text($self, $current, $separator, $popped_element);
    # here we collect spaces following separators.
    # based on whitespace_chars_except_newline in XS parser
    } elsif ($$line_ref =~ s/^([ \t\cK\f]+)//) {
      # NOTE a trailing end of line could be considered to be part
      # of the separator. Right now it is part of the description,
      # since it is catched (in the next while) as one of the case below
      $last_element->{'text'} .= $1;
    # :: after a menu entry name => change to a menu entry node
    } elsif ($separator =~ /^::/) {
      print STDERR "MENU NODE done (change from menu entry name) $separator\n"
          if ($self->{'conf'}->{'DEBUG'});
      # Change from menu_entry_name (i.e. a label)
      # to a menu entry node
      $current->{'contents'}->[-2]->{'type'} = 'menu_entry_node';
      ($current, $trailing_space)
         = _enter_menu_entry_node($self, $current, $source_info);
    # a :, but not ::, after a menu entry name => end of menu entry name
    } elsif ($separator =~ /^:/) {
      print STDERR "MENU ENTRY done $separator\n"
                     if ($self->{'conf'}->{'DEBUG'});
      push @{$current->{'contents'}},
        Texinfo::TreeElement::new({ 'type' => 'menu_entry_node',
                                    'parent' => $current });
      $current = $current->{'contents'}->[-1];
    # anything else corresponds to a separator that does not contain
    # : and is after a menu node (itself following a menu_entry_name)
    } else {
      # NOTE $$line_ref can start with an @-command in that case
      print STDERR "MENU NODE done $separator\n"
                                if ($self->{'conf'}->{'DEBUG'});
      ($current, $trailing_space)
         = _enter_menu_entry_node($self, $current, $source_info);
    }
    # merge a menu_entry_node trailing space with separator
    if (defined($trailing_space)) {
      my $additional_len = length($trailing_space->{'text'});
      $last_element->{'text'} = $trailing_space->{'text'}
                         . $last_element->{'text'};
      if (exists($last_element->{'source_marks'})) {
        foreach my $source_mark (@{$last_element->{'source_marks'}}) {
          $source_mark->{'position'} += $additional_len;
        }
        if (exists($trailing_space->{'source_marks'})) {
          unshift @{$last_element->{'source_marks'}},
                       @{$trailing_space->{'source_marks'}};
          delete $trailing_space->{'source_marks'};
        }
      } else {
        _transfer_source_marks($trailing_space, $last_element);
      }
    }
  } else {
    $retval = 0;
  }

  $current_array_ref->[0] = $current;

  return $retval;
}

# return values:
#     $STILL_MORE_TO_PROCESS: when there is more to process on the line
#     $GET_A_NEW_LINE: when we need to read a new line
#     $FINISHED_TOTALLY: found @bye, end of processing

my $STILL_MORE_TO_PROCESS = 0;
my $GET_A_NEW_LINE = 1;
my $FINISHED_TOTALLY = -1;

sub _handle_other_command($$$$$) {
  my ($self, $current, $command, $line, $source_info) = @_;

  my $retval = $STILL_MORE_TO_PROCESS;

  # symbol skipspace other
  my $arg_spec = $nobrace_commands{$command};
  my $command_e;

  if ($arg_spec ne 'skipspace') {
    $command_e
      = Texinfo::TreeElement::new({'cmdname' => $command,
                                   'type' => 'normal_command',
                                   'parent' => $current});
    push @{$current->{'contents'}}, $command_e;

    if ($in_heading_spec_commands{$command}) {
      # We check that in_heading_spec_commands are in heading_spec_commands by
      # using basic_inline_stack_on_line since heading_spec_commands are
      # contain_basic_inline commands.  We do not check that
      # in_heading_spec_commands are not in context nor special brace commands,
      # so there won't be a warning for @thischapter in @footnote for example.
      # However, heading_spec_commands being contain_basic_inline commands,
      # there should be a warning if they contain most context/special brace
      # commands such as @footnote.
      my $line_context;
      if (defined($self->{'nesting_context'}->{'basic_inline_stack_on_line'})
          and @{$self->{'nesting_context'}->{'basic_inline_stack_on_line'}} > 0) {
        $line_context
          = $self->{'nesting_context'}->{'basic_inline_stack_on_line'}->[-1];
      }
      if (!defined($line_context)
          or !$heading_spec_commands{$line_context}) {
        _line_error($self,
          sprintf(__("\@%s should only appear in heading or footing"),
                $command), $source_info);
      }
    }
    if ($arg_spec eq 'symbol') {
      if ($command eq '\\' and _top_context($self) ne 'ct_math') {
        _line_warn($self, sprintf(
                   __("\@%s should only appear in math context"),
                              $command), $source_info);
      }
      if ($command eq "\n") {
        if (_top_context($self) eq 'ct_line'
            and defined($self->{'context_command_stack'}->[-1])) {
          _line_warn($self,
            "\@ should not occur at end of argument to line command",
            $source_info);
        }

        $current = _end_line($self, $current, $source_info);
        $retval = $GET_A_NEW_LINE;
      }
    } else { # other
      _register_global_command($self, $command_e, $source_info);
      $current = _begin_preformatted($self, $current)
        if ($close_preformatted_commands{$command});
    }
  } else {
    if ($command eq 'item'
        or $command eq 'headitem' or $command eq 'tab') {
      my $parent;
      # @itemize or @enumerate
      if ($parent = _item_container_parent($current)) {
        if ($command eq 'item') {
          print STDERR "ITEM CONTAINER\n" if ($self->{'conf'}->{'DEBUG'});
          $parent->{'items_count'}++;
          $command_e
            = Texinfo::TreeElement::new({ 'cmdname' => $command,
                                          'type' => 'normal_command',
                                          'parent' => $parent,
                                       'extra' =>
                          {'item_number' => $parent->{'items_count'}} });
          push @{$parent->{'contents'}}, $command_e;
          $current = $parent->{'contents'}->[-1];
        } else {
          _line_error($self, sprintf(__(
                        "\@%s not meaningful inside `\@%s' block"),
                           $command, $parent->{'cmdname'}), $source_info);
        }
        $current = _begin_preformatted($self, $current);
      # @*table
      } elsif ($parent = _item_line_parent($current)) {
        # @item and _item_line_parent is explicitly avoided in the if above
        _line_error($self, sprintf(__(
              "\@%s not meaningful inside `\@%s' block"),
            $command, $parent->{'cmdname'}), $source_info);
        $current = _begin_preformatted($self, $current);
      # @multitable
      } elsif ($parent = _item_multitable_parent($current)) {
        if (!$parent->{'extra'}->{'max_columns'}) {
          _line_warn($self,
             sprintf(__("\@%s in empty multitable"),
                     $command), $source_info);
        } elsif ($command eq 'tab') {
          my $row = $parent->{'contents'}->[-1];
          if ($row->{'type'} eq 'before_item') {
            _line_error($self, __("\@tab before \@item"), $source_info);
          } elsif ($row->{'cells_count'} >= $parent->{'extra'}->{'max_columns'}) {
            _line_error($self, sprintf(__(
                    "too many columns in multitable item (max %d)"),
                   $parent->{'extra'}->{'max_columns'}), $source_info);
          } else {
            $row->{'cells_count'}++;
            $command_e
              = Texinfo::TreeElement::new({ 'cmdname' => $command,
                                          'type' => 'normal_command',
                           'parent' => $row,
                           'contents' => [],
                           'extra' =>
                              {'cell_number' => $row->{'cells_count'}} });
            push @{$row->{'contents'}}, $command_e;
            $current = $row->{'contents'}->[-1];
            print STDERR "TAB\n" if ($self->{'conf'}->{'DEBUG'});
          }
        } else {
          print STDERR "ROW\n" if ($self->{'conf'}->{'DEBUG'});
          my $row
            = Texinfo::TreeElement::new({ 'type' => 'row', 'contents' => [],
                                          'cells_count' => 1,
                                          'parent' => $parent });
          push @{$parent->{'contents'}}, $row;
          # Note that the "row_number" extra value
          # isn't actually used anywhere at present.
          # -2 because of the 'arguments_line'
          $row->{'extra'}
              = {'row_number' => scalar(@{$parent->{'contents'}}) - 2};
          $command_e
            = Texinfo::TreeElement::new({ 'cmdname' => $command,
                                          'type' => 'normal_command',
                                          'parent' => $row,
                                          'contents' => [],
                                      'extra' => {'cell_number' => 1}});
          push @{$row->{'contents'}}, $command_e;
          $current = $command_e;
        }
        $current = _begin_preformatted($self, $current);
      } elsif ($command eq 'tab') {
        _line_error($self, __(
                   "ignoring \@tab outside of multitable"), $source_info);
        $current = _begin_preformatted($self, $current);
      } else {
        _line_error($self, sprintf(__(
           "\@%s outside of table or list"), $command), $source_info);
        $current = _begin_preformatted($self, $current);
      }
      $command_e->{'source_info'} = {%$source_info} if (defined($command_e));
    } else {
      $command_e
        = Texinfo::TreeElement::new({ 'cmdname' => $command,
                                      'type' => 'normal_command',
                                      'parent' => $current,
                                  'source_info' => {%$source_info} });
      push @{$current->{'contents'}}, $command_e;
      if (($command eq 'indent' or $command eq 'noindent')
           and _in_paragraph($self, $current)) {
        _line_warn($self, sprintf(__("\@%s is useless inside of a paragraph"),
                                  $command),
                          $source_info);
      }
    }
    # Add an "ignorable_leading_space" element containing the
    # whitespace at the beginning of the rest of the line after skipspaces
    # commands.

    # based on whitespace_chars_except_newline in XS parser
    $line =~ s/^([ \t\cK\f]*)//;
    my $spaces_after_command
      = Texinfo::TreeElement::new({'type' => 'ignorable_space',
                                   'text' => $1,});
    push @{$current->{'contents'}}, $spaces_after_command;
  }
  return ($current, $line, $retval, $command_e);
}

# create a new element and relocate source marks from $TEXT_ELEMENT
# to this element, considering that the text is taken from the
# beginning of $TEXT_ELEMENT text.
sub _new_element_at_begin_reloc($$$) {
  my ($text_element, $text, $type) = @_;

  my $new_e = Texinfo::TreeElement::new({'text' => $text,
                                         'type' => $type});

  if (exists($text_element->{'source_marks'})) {
    my $remaining_source_marks = $text_element->{'source_marks'};
    my $text_len = length($text);
    Texinfo::Common::relocate_source_marks($remaining_source_marks,
                                           $new_e, 0, $text_len);
    if (scalar(@{$remaining_source_marks})) {
      foreach my $source_mark (@{$remaining_source_marks}) {
        $source_mark->{'position'} -= $text_len;
      }
    } else {
      delete $text_element->{'source_marks'};
    }
  }
  return $new_e;
}

sub _add_comment_at_end($$$$) {
  my ($line_args, $text_element, $cmdname, $comment_cmd_text) = @_;

  chomp($comment_cmd_text);
  my $comment_len = length($comment_cmd_text);
  my $text_len;
  if (chomp($text_element->{'text'})) {
    $text_len = length($text_element->{'text'});
    $comment_cmd_text .= "\n";
  } else {
    $text_len = length($text_element->{'text'});
  }

  # determine the length before the comment argument.
  my $command_len = length('@'.$cmdname);

  my $comment = Texinfo::TreeElement::new({'cmdname' => $cmdname,
                                      'type' => 'normal_command',});
  my $comment_line_args
    = Texinfo::TreeElement::new({'type' => 'argument',
                            'parent' => $comment,});
  $comment->{'contents'} = [$comment_line_args];

  my $comment_text_element
     = Texinfo::TreeElement::new(
                      # do not keep the leading @c/@comment
                      {'text' => substr($comment_cmd_text, $command_len),
                                  'type' => 'raw',});
  $comment_line_args->{'contents'} = [$comment_text_element];

  # remove comment text from initial text and relocate source marks
  $text_element->{'text'} = substr($text_element->{'text'},
                               0, $text_len - $comment_len);
  if (exists($text_element->{'source_marks'})) {
    my $remaining_source_marks = $text_element->{'source_marks'};
    # the source marks are first relocated with the leading
    # @c/@comment string
    Texinfo::Common::relocate_source_marks($remaining_source_marks,
            $comment_text_element, $text_len - $comment_len, $comment_len);
    if (!scalar(@$remaining_source_marks)) {
      delete $text_element->{'source_marks'};
    }
    # now remove the leading comment @-command to keep only comment
    # command argument
    my $source_marks = $comment_text_element->{'source_marks'};
    if ($source_marks) {
      foreach my $source_mark (@$source_marks) {
        $source_mark->{'position'} -= $command_len;
        # < 0 should be for source marks within the @-command name
        delete $source_mark->{'position'} if ($source_mark->{'position'} <= 0);
      }
    }
  }

  _isolate_leading_trailing(undef, $comment_line_args);

  push @{$line_args->{'contents'}}, $comment;
}

sub _handle_line_command($$$$$$) {
  my ($self, $current, $command, $data_cmdname, $line, $source_info) = @_;

  my $retval = $STILL_MORE_TO_PROCESS;

  if ($root_commands{$data_cmdname} or $command eq 'bye') {
    $current = _close_commands($self, $current, $source_info, undef,
                               $command);
    # if the root command happens in a Texinfo fragment going through
    # parse_string we are directly in the string document
    # root container (in this case _close_commands returned immediately),
    # and there is no parent for $current.
    # In any other situation, _close_command stops at the preceding
    # root command or in before_node_section, both being in the document
    # root container, so that there is a parent for $current, the document
    # root container.
    if (!exists($current->{'parent'})) {
      if ($current->{'type'} ne 'root_line') {
        _bug_message($self, "no parent element", $source_info, $current);
        die;
      } else {
        # TODO do we want to error out if there is a root command in
        # Texinfo fragment processed with parse_string (and therefore
        # here in root_line)?
        # _line_error($self, sprintf(__(
        #  "\@%s should not appear in Texinfo parsed as a short fragment"),
        #                            $command), $source_info);
      }
    } else {
      # in a root command or before_node_section, get to the document root
      # container.
      $current = $current->{'parent'};
    }
  }

  # text line lineraw special specific
  my $arg_spec = $self->{'line_commands'}->{$data_cmdname};

  my $command_e;

  # all the cases using the raw line
  if ($arg_spec eq 'lineraw') {
    my $ignored = 0;
    if ($command eq 'insertcopying') {
      my $parent = $current;
      while (defined($parent)) {
        if (exists($parent->{'cmdname'})
            and $parent->{'cmdname'} eq 'copying') {
          _line_error($self,
             sprintf(__("\@%s not allowed inside `\@copying' block"),
                     $command), $source_info);
          $ignored = 1;
          last;
        }
        $parent = $parent->{'parent'};
      }
    }

    # prepare tree to gather source marks
    my $misc_line_args
        = Texinfo::TreeElement::new({'type' => 'argument',});
    my $text_element = Texinfo::TreeElement::new({'text' => $line,
                                            'type' => 'raw',});
    $misc_line_args->{'contents'} = [$text_element];

    # if the line is completed, the source info is not the source info
    # of the command anymore, so use another one for the end of the
    # command line.
    my $next_source_info;
    # Complete the line if there was a user macro expansion.  Use
    # text_element text to hold the line because it also makes
    # sure that the source marks are well positioned.
    if ($line !~ /\n/) {
      while (1) {
        my $new_text;
        ($new_text, $next_source_info) = _next_text($self, $misc_line_args);
        if (!defined($new_text)) {
          last;
        }
        $text_element->{'text'} .= $new_text;
        last if ($new_text =~ /\n/);
      }
    } else {
      $next_source_info = $source_info;
    }

    my $global_command;
    if (!$ignored) {
      $command_e = Texinfo::TreeElement::new({'cmdname' => $command,
                                              'type' => 'normal_command',
                                              'parent' => $current});

      $misc_line_args->{'parent'} = $command_e;
      $command_e->{'contents'} = [$misc_line_args];

      if ($text_element->{'text'} !~ /\S/) {
        # nothing else than spaces.  Reuse the text element as space element.
        $text_element->{'type'} = 'ignorable_space';
      } else {
        my $comment_text;

        if ($command ne 'c' and $command ne 'comment'
            and $text_element->{'text'} =~ /(\@(comment|c)((\@|\s+).*)?)$/) {
          $comment_text = $1;
          _add_comment_at_end($misc_line_args, $text_element,
                              $2, $comment_text);
        }

        if (defined($comment_text) and $text_element->{'text'} !~ /\S/) {
          # nothing else than spaces after removing the comment.  Reuse the
          # text element as space element
          $text_element->{'type'} = 'ignorable_space';
        } else {
          _isolate_leading_trailing($self, $misc_line_args);

          if (!$commands_args_number{$command}) {
            # For commands without argument, a bogus argument is in
            # text_element.
            _line_warn($self, sprintf(__(
                         "remaining argument on \@%s line: %s"),
                           $command, $text_element->{'text'}), $source_info);
          }
        }
      }

      _parse_rawline_command($self, $text_element->{'text'}, $command,
                             $source_info, $command_e);

      my $value;
      ($global_command, $value)
        = Texinfo::Common::element_value_equivalent($command_e);
      _register_global_command($self, $command_e, $source_info,
                               $global_command);

      push @{$current->{'contents'}}, $command_e;
    }


    if ($command eq 'raisesections') {
      $self->{'sections_level_modifier'}++;
    } elsif ($command eq 'lowersections') {
      $self->{'sections_level_modifier'}--;
    }

    $line = '';
    $source_info = $next_source_info;

    # This does nothing for the command being processed, as there is
    # no line context setup and current is not a line_args, but it
    # closes a line or block
    # line @-commands the raw line command is on.  For c/comment
    # this corresponds to legitimate constructs, not for other raw
    # line commands.
    $current = _end_line($self, $current, $source_info);

    if ($command eq 'bye') {
      return ($current, $line, $FINISHED_TOTALLY);
      # goto funexit;  # used in XS code
    }
    # Even if _end_line is called, it is not done since current is
    # not line_arg
    $current = _begin_preformatted($self, $current)
      if ($close_preformatted_commands{$command});
    return ($current, $line, $GET_A_NEW_LINE);
    # goto funexit;  # used in XS code
  } else {
    # $arg_spec is text, line or specific
    # @item or @itemx in @table
    if ($command eq 'item' or $command eq 'itemx') {
      my $parent;
      if ($parent = _item_line_parent($current)) {
        print STDERR "ITEM LINE $command\n" if ($self->{'conf'}->{'DEBUG'});
        $current = $parent;
        _gather_previous_item($self, $current, $command, $source_info);
      } else {
        _line_error($self, sprintf(__(
           "\@%s outside of table or list"), $command), $source_info);
        $current = _begin_preformatted($self, $current);
      }
      $command_e = Texinfo::TreeElement::new({'cmdname' => $command,
                                              'type' => 'normal_command',
                                              'parent' => $current });
      push @{$current->{'contents'}}, $command_e;
      $command_e->{'source_info'} = {%$source_info};
    } else {
      my $type;
      if ($self->{'index_entry_commands'}->{$command}) {
        $type = 'index_entry_command';
      } else {
        $type = 'normal_command';
      }
      $command_e = Texinfo::TreeElement::new({'cmdname' => $command,
                                              'type' => $type,
                                              'source_info' => {%$source_info} });
      if ($command eq 'nodedescription') {
        if (exists($self->{'current_node'})) {
          my $node_relations = $self->{'current_node'}->[0];
          $node_relations->{'node_descriptions'} = []
            if (!exists($node_relations->{'node_descriptions'}));
          push @{$node_relations->{'node_descriptions'}}, $command_e;
        }
      } elsif ($command eq 'subentry') {
        my $parent = $current->{'parent'};
        if (!_is_index_element($self, $parent)) {
          _line_warn($self,
            sprintf(__("\@%s should only appear in an index entry"),
                    $command), $source_info);
        }
        my $subentry_level = 1;
        my $current_subentry_parent = $parent;
        while ($subentry_level < 3) {
          if (exists($current_subentry_parent->{'cmdname'})
              and $current_subentry_parent->{'cmdname'} eq 'subentry') {
            $subentry_level++;
            $current_subentry_parent
              = $current_subentry_parent->{'parent'}->{'parent'};
          } else {
            last;
          }
        }
        if ($subentry_level > 2) {
          _line_error($self, __(
      "no more than two levels of index subentry are allowed"),
                   $source_info);
        }
      } elsif ($sectioning_heading_commands{$data_cmdname}) {
        if ($self->{'sections_level_modifier'}) {
          $command_e->{'extra'}
            = {'level_modifier' => $self->{'sections_level_modifier'}};
        }
      }
      push @{$current->{'contents'}}, $command_e;
      $command_e->{'parent'} = $current;
      # def*x
      if ($def_commands{$data_cmdname}) {
        my $base_command = $command;
        $base_command =~ s/x$//;
        my $cmdname = $current->{'cmdname'};
        $cmdname = '' if !defined($cmdname);

        # check that the def*x is first after @def*, no paragraph
        # in-between.
        my $after_paragraph;
        $after_paragraph = _check_no_text($current) if $cmdname ne 'defblock';
        _push_context($self, 'ct_def', $command);
        $current->{'contents'}->[-1]->{'extra'}
          = {'def_command' => $base_command,
             'original_def_cmdname' => $command,
            };
        if (defined($self->{'values'}->{'txidefnamenospace'})) {
          $current->{'contents'}->[-1]{'extra'}
                              ->{'omit_def_name_space'} = 1;
        }
        my $appropriate_command = 0;
        if ($cmdname eq $base_command or $cmdname eq 'defblock') {
          $appropriate_command = 1;
        }
        if ($appropriate_command) {
          # popped element should be the same as $command_e
          _pop_element_from_contents($self, $current);
          _gather_def_item($self, $current, $command);
          push @{$current->{'contents'}}, $command_e;
        }
        if (!$appropriate_command or $after_paragraph) {
          _line_error($self, sprintf(__(
                               "must be after `\@%s' to use `\@%s'"),
                                  $base_command, $command), $source_info);
          $current->{'contents'}->[-1]->{'extra'}->{'not_after_command'} = 1;
        }
      }
    }
    $current = $current->{'contents'}->[-1];
    if ($root_commands{$data_cmdname}) {
      my $arguments_line
        = Texinfo::TreeElement::new({'type' => 'arguments_line',
                                     'parent' => $current});
      $current->{'contents'} = [$arguments_line];
      $arguments_line->{'contents'} = [
             Texinfo::TreeElement::new({ 'type' => 'argument',
                                         'parent' => $arguments_line })];
    } else {# def or line command
      $current->{'contents'} = [
        Texinfo::TreeElement::new({ 'type' => 'argument',
                                    'parent' => $current })];
    }
    if ($self->{'basic_inline_commands'}
        and $self->{'basic_inline_commands'}->{$data_cmdname}) {
      push @{$self->{'nesting_context'}->{'basic_inline_stack_on_line'}},
           $command;
    }

    # 'specific' commands arguments are handled in a specific way.
    # The only other line commands that have a fixed number of arguments
    # and more than one is node, so the following condition only applies
    # to node
    if ($arg_spec ne 'specific'
        and exists($commands_args_number{$command})
        and $commands_args_number{$command} > 1) {
      $current->{'remaining_args'} = $commands_args_number{$command} - 1;
    } elsif (exists($variadic_commands{$command})) {
      # for documentlanguagevariant
      $current->{'remaining_args'} = -1; # unlimited args
    }
    if ($command eq 'author') {
      my $parent = $current;
      my $found;
      while (exists($parent->{'parent'})) {
        $parent = $parent->{'parent'};
        my $parent_cmdname = $parent->{'cmdname'};
        if (defined($parent_cmdname)) {
          if (exists($self->{'brace_commands'}->{$parent_cmdname})
              and $self->{'brace_commands'}->{$parent_cmdname} eq 'context') {
            last;
          } elsif ($parent_cmdname eq 'titlepage'
                   or $parent_cmdname eq 'quotation'
                   or $parent_cmdname eq 'smallquotation'
                   or $parent_cmdname eq 'documentinfo') {
            $found = 1;
            last;
          }
        }
      }
      if (!$found) {
        _line_warn($self, __(
     "\@author not meaningful outside `\@titlepage', `\@documentinfo' and `\@quotation' environments"),
                           $current->{'source_info'});
      }
    } elsif ($command eq 'dircategory' and exists($self->{'current_node'})) {
        _line_warn($self, __("\@dircategory after first node"),
                     $source_info);
    } elsif ($command eq 'printindex') {
      # Record that @printindex occurs in this node so we know it
      # is an index node.
      if (exists($self->{'current_node'})) {
        my $node_relations = $self->{'current_node'}->[0];
        $node_relations->{'element'}->{'extra'} = {}
           if (!exists($node_relations->{'element'}->{'extra'}));
        $node_relations->{'element'}->{'extra'}->{'node_isindex'} = 1;
      }
    }

    if ($def_commands{$data_cmdname}) {
      $current = $current->{'contents'}->[-1];
    } elsif ($root_commands{$data_cmdname}) {
      # arguments_line type element
      my $arguments_line = $current->{'contents'}->[0];
      if ($arguments_line->{'type'} ne 'arguments_line') {
        confess(
  "root command first content is not arguments_line type: $arguments_line->{'type'}");
      }
      $current = $arguments_line->{'contents'}->[-1];
      _push_context($self, 'ct_line', $command);
    } else {
      $current = $current->{'contents'}->[-1];
      _push_context($self, 'ct_line', $command);
    }
  }
  _register_global_command($self, $command_e, $source_info)
    if $command_e;
  if ($command eq 'dircategory') {
    push @{$self->{'document'}->{'commands_info'}->{'dircategory_direntry'}},
         $command_e;
  }
  return ($current, $line, $retval, $command_e);
}

sub _handle_block_command($$$$$) {
  my ($self, $current, $command, $line, $source_info) = @_;

  # a menu command closes a menu_comment, but not the other
  # block commands. This won't catch menu commands buried in
  # other formats (that are incorrect anyway).
  if ($block_commands{$command} eq 'menu'
      and ($current->{'type'} eq 'menu_comment'
           or $current->{'type'} eq 'menu_entry_description')) {

    # This is, in general, caused by @detailmenu within @menu
    if ($current->{'type'} eq 'menu_comment') {
      $current = _close_container($self, $current, $source_info);
    } else { # menu_entry_description
      $current = _close_container($self, $current, $source_info);
      if ($current->{'type'} eq 'menu_entry') {
        $current = $current->{'parent'};
      } else {
        _bug_message($self, "menu description parent not a menu_entry",
                            $source_info, $current);
        die;
      }
    }
  }

  my $block;
  my $block_line_e;

  # the def command holds a line_def* which corresponds with the
  # definition line.  This allows to have a treatement similar
  # with def*x.
  if ($def_commands{$command}) {
    $block = Texinfo::TreeElement::new({ 'parent' => $current,
                                         'cmdname' => $command,
                                         'type' => 'normal_command',
                                         'contents' => [] });
    my $def_line = Texinfo::TreeElement::new({
                     'type' => 'arguments_line',
                     'parent' => $block,
                     'source_info' => {%$source_info},
                     'extra' =>
                       {'def_command' => $command,
                        'original_def_cmdname' => $command,
                       },
                    });
    if (defined($self->{'values'}->{'txidefnamenospace'})) {
      $def_line->{'extra'}->{'omit_def_name_space'} = 1;
    }
    push @{$block->{'contents'}}, $def_line;
    $block_line_e = $def_line;
    _push_context($self, 'ct_def', $command);
  } else {
    $block = Texinfo::TreeElement::new({ 'cmdname' => $command,
                                         'type' => 'normal_command',
                                         'parent' => $current,
             });

    if ($preformatted_commands{$command}) {
      _push_context($self, 'ct_preformatted', $command);
    } elsif ($math_commands{$command}) {
      _push_context($self, 'ct_math', $command);
    } elsif ($block_commands{$command} eq 'format_raw') {
      _push_context($self, 'ct_rawpreformatted', $command);
    } elsif ($block_commands{$command} eq 'region') {
      push @{$self->{'nesting_context'}->{'regions_stack'}}, $command;
    } elsif ($block_commands{$command} eq 'menu') {
      _push_context($self, 'ct_preformatted', $command);
      push @{$self->{'document'}->{'commands_info'}->{'dircategory_direntry'}},
           $block if ($command eq 'direntry');
      if (exists($self->{'current_node'})) {
        if ($command eq 'direntry') {
          my $format_menu = $self->{'conf'}->{'FORMAT_MENU'};
          if ($format_menu eq 'menu' or $format_menu eq 'menu_no_detailmenu') {
            _line_warn($self, __("\@direntry after first node"),
                      $source_info);
          }
        } elsif ($command eq 'menu') {
          if (!(exists($current->{'cmdname'}))
              or $root_commands{$current->{'cmdname'}}) {
            my $node_relations = $self->{'current_node'}->[0];
            $node_relations->{'menus'} = []
              if (!exists($node_relations->{'menus'}));
            push @{$node_relations->{'menus'}}, $block;
          } else {
            _line_warn($self, __("\@menu in invalid context"),
                              $source_info);
          }
        }
      }
    } elsif ($block_commands{$command} eq 'item_container') {
    # cleaner, and more similar to XS parser, but not required, would have
    # been initialized automatically.
      $block->{'items_count'} = 0;
    } elsif ($command eq 'nodedescriptionblock') {
      if (exists($self->{'current_node'})) {
        my $node_relations = $self->{'current_node'}->[0];
        $node_relations->{'node_long_descriptions'} = []
          if (!exists($node_relations->{'node_long_descriptions'}));
        push @{$node_relations->{'node_long_descriptions'}}, $block;
      }
    }

    $block_line_e = $block;
    my $remaining_args = 0;
    if ($commands_args_number{$command}) {
      if ($commands_args_number{$command} - 1 > 0) {
        $remaining_args = $commands_args_number{$command} - 1;
      }
    } elsif (exists($variadic_commands{$command})) {
      $remaining_args = -1; # unlimited args
    }
    $block_line_e->{'remaining_args'} = $remaining_args
      if ($remaining_args);

    _push_context($self, 'ct_line', $command)
  }
  $block->{'source_info'} = {%$source_info};
  push @{$current->{'contents'}}, $block;

  # bla = block line argument
  my $bla_element;

  if (!$def_commands{$command}) {
    my $arguments
      = Texinfo::TreeElement::new({'type' => 'arguments_line',
                                   'parent' => $block_line_e});
    $block_line_e->{'contents'} = [$arguments];
    $bla_element = Texinfo::TreeElement::new({'type' => 'argument',
                                               'parent' => $arguments});
    $arguments->{'contents'} = [$bla_element];
  } else {
    $bla_element = Texinfo::TreeElement::new({'type' => 'argument',
                                              'parent' => $block_line_e});

    $block_line_e->{'contents'} = [$bla_element];
  }

  if ($self->{'basic_inline_commands'}->{$command}) {
    push @{$self->{'nesting_context'}->{'basic_inline_stack_block'}},
         $command;
  }
  _register_global_command($self, $block, $source_info);

  return ($bla_element, $line, $block);
}

sub _handle_brace_command($$$$) {
  my ($self, $current, $command, $source_info) = @_;

  print STDERR "OPEN BRACE \@$command\n"
     if ($self->{'conf'}->{'DEBUG'});

  my $type;
  if ($self->{'definfoenclose'}->{$command}) {
    $type = 'definfoenclose_command';
  } else {
    $type = 'normal_command';
  }
  my $command_e = Texinfo::TreeElement::new({'cmdname' => $command,
                                            'type' => $type,
                                            'parent' => $current,
                                            'source_info' => {%{$source_info}}});
  push @{$current->{'contents'}}, $command_e;
  # can only be sortas, which cannot be definfoenclose'd
  if ($in_index_commands{$command}
      and !_is_index_element($self, $current->{'parent'})) {
    _line_warn($self,
      sprintf(__("\@%s should only appear in an index entry"),
              $command), $source_info);
  } else {
    if ($self->{'definfoenclose'}->{$command}) {
      $command_e->{'extra'} = {} if (!exists($command_e->{'extra'}));
      $command_e->{'extra'}->{'infoenclose_begin'}
        = $self->{'definfoenclose'}->{$command}->[0];
      $command_e->{'extra'}->{'infoenclose_end'}
        = $self->{'definfoenclose'}->{$command}->[1];
    } elsif ($command eq 'kbd'
             and _kbd_formatted_as_code($self)) {
      $command_e->{'extra'} = {} if (!exists($command_e->{'extra'}));
      $command_e->{'extra'}->{'kbd_code'} = 1;
    }
  }
  $current = $command_e;
  return ($current, $command_e);
}

sub _handle_open_brace($$$$) {
  my ($self, $current, $line, $source_info) = @_;

  if (exists($current->{'cmdname'})
       and exists($self->{'brace_commands'}->{$current->{'cmdname'}})) {
    my $command = $current->{'cmdname'};

    if (defined($commands_args_number{$command})
        and $commands_args_number{$command} > 1) {
      $current->{'remaining_args'}
          = $commands_args_number{$command} - 1;
    }

    push @{$self->{'nesting_context'}->{'basic_inline_stack'}}, $command
      if (defined($self->{'basic_inline_commands'})
          and $self->{'basic_inline_commands'}->{$command});

    if (!exists($current->{'contents'})) {
      my $arg = Texinfo::TreeElement::new({'type' => 'argument',
                                          'parent' => $current});
      push @{$current->{'contents'}}, $arg;
      $current = $arg;
    } else {
      # already an argument with leading spaces
      $current = $current->{'contents'}->[0];
    }
    push @{$current->{'contents'}},
          Texinfo::TreeElement::new({'type' => 'ignorable_delimiter',
                                     'text' => '{',});
    if ($command eq 'verb') {
      while ($line eq '') {
        # the delimiter may be in macro expansion
        ($line, $source_info) = _next_text($self, $current);
        # not sure that it may happen, but handle the case if it does
        if (!defined($line)) {
          $line = '';
          last;
        }
      }
      if ($line =~ /^$/) {
        _line_error($self,
            __("\@verb without associated character"), $source_info);
      } else {
        $line =~ s/^(.)//;
        my $delimiter_element = Texinfo::TreeElement::new({'text' => $1,
                                       'type' => 'ignorable_delimiter'});
        push @{$current->{'contents'}}, $delimiter_element;
      }
    } elsif ($self->{'brace_commands'}->{$command} eq 'context') {
      if ($command eq 'caption' or $command eq 'shortcaption') {
        $self->{'nesting_context'}->{'caption'} += 1;
        if (!exists($current->{'parent'}->{'parent'})
            or !exists($current->{'parent'}->{'parent'}->{'cmdname'})
            or $current->{'parent'}->{'parent'}->{'cmdname'} ne 'float') {
          my $float_e = $current->{'parent'};
          while (exists($float_e->{'parent'})
                 and !(exists($float_e->{'cmdname'})
                       and $float_e->{'cmdname'} eq 'float')) {
            $float_e = $float_e->{'parent'};
          }
          if (!(exists($float_e->{'cmdname'})
                and $float_e->{'cmdname'} eq 'float')) {
            _line_error($self, sprintf(__(
               "\@%s is not meaningful outside `\@float' environment"),
                                       $command), $source_info);
          } else {
            _line_warn($self, sprintf(__(
                               "\@%s should be right below `\@float'"),
                                       $command), $source_info);
          }
        }
      } elsif ($command eq 'footnote') {
        $self->{'nesting_context'}->{'footnote'} += 1;
      }

      _push_context($self, 'ct_base', $command);

      # It is important to have a leading space type text element
      # here, even if empty, such that a paragraph is started in
      # merge_text (in most cases this role is played by an empty_line).
      my $spaces_e
        = Texinfo::TreeElement::new({'type' => 'ignorable_space'});
      push @{$current->{'contents'}}, $spaces_e;

      # based on whitespace_chars_except_newline in XS parser
      $line =~ s/([ \t\cK\f]*)//;
      $spaces_e->{'text'} = $1;
    } else {
      if ($command eq 'inlineraw') {
        _push_context($self, 'ct_inlineraw', $command);
      } elsif ($math_commands{$command}) {
        _push_context($self, 'ct_math', $command);
      }
    }
    print STDERR "OPENED \@$current->{'parent'}->{'cmdname'}, remaining: "
      .(defined($current->{'parent'}->{'remaining_args'})
          ? $current->{'parent'}->{'remaining_args'} : '0')
      .' '.Texinfo::Common::debug_print_element($current)."\n"
      #.Texinfo::ManipulateTree::tree_print_details($current)."\n"
       if ($self->{'conf'}->{'DEBUG'});
  } elsif (exists($current->{'parent'})
           and exists($current->{'parent'}->{'parent'})
           and exists($current->{'parent'}->{'parent'}->{'cmdname'})
           and $current->{'parent'}->{'parent'}->{'cmdname'} eq 'multitable') {
    _abort_empty_line($self, $current);
    _isolate_leading_trailing($self, $current, 1);
    # mark multitable prototype argument as being a bracketed_prototype
    $current->{'extra'}->{'bracketed_prototype'} = 1;
    push @{$current->{'contents'}},
        Texinfo::TreeElement::new({'type' => 'ignorable_delimiter',
                                     'text' => '{'});
    # possibly needed for misplaced { errors.
    $current->{'source_info'} = {%$source_info};
    print STDERR "BRACKETED in multitable\n"
                             if ($self->{'conf'}->{'DEBUG'});
  } elsif (exists($current->{'parent'})
           and exists($current->{'parent'}->{'extra'})
           and exists($current->{'parent'}->{'extra'}->{'def_command'})) {
    _abort_empty_line($self, $current);
    my $bracketed_arg = Texinfo::TreeElement::new({'type' => 'bracketed_arg',
                                      'contents' => [], 'parent' => $current});
    push @{$current->{'contents'}}, $bracketed_arg;
    push @{$bracketed_arg->{'contents'}},
          Texinfo::TreeElement::new({'type' => 'ignorable_delimiter',
                                     'text' => '{'});
    $current = $bracketed_arg;
    # we need the line number here in case @ protects end of line
    # and also for misplaced { errors.
    $current->{'source_info'} = {%$source_info};

    print STDERR "BRACKETED in def\n"
                             if ($self->{'conf'}->{'DEBUG'});

  # lone braces accepted right in a rawpreformatted
  } elsif ($current->{'type'} eq 'rawpreformatted') {
    print STDERR "LONE OPEN BRACE in rawpreformatted\n"
       if ($self->{'conf'}->{'DEBUG'});
    # this can happen in an expanded rawpreformatted
    $current = _merge_text($self, $current, '{');
  # matching braces accepted in a rawpreformatted, inline raw or
  # math.  Note that for rawpreformatted, it can only happen
  # within an @-command as { is simply added as seen just above.
  } elsif (_top_context($self) eq 'ct_math'
           or _top_context($self) eq 'ct_rawpreformatted'
           or _top_context($self) eq 'ct_inlineraw') {
    _abort_empty_line($self, $current);
    if (exists($current->{'balanced_braces'})) {
      $current->{'balanced_braces'} += 1;
      print STDERR "BALANCED BRACES $current->{'balanced_braces'}\n"
         if ($self->{'conf'}->{'DEBUG'});
    } else {
      $current->{'balanced_braces'} = 1;
      print STDERR "NEW BALANCED BRACES in math/rawpreformatted/inlineraw\n"
         if ($self->{'conf'}->{'DEBUG'});
    }
    $current = _merge_text($self, $current, '{');
  } else {
    _line_error($self, sprintf(__("misplaced {")), $source_info); #}
  }

  return ($current, $line);
}

sub _handle_close_brace($$$) {
  my ($self, $current, $source_info) = @_;

  print STDERR "CLOSE BRACE\n" if ($self->{'conf'}->{'DEBUG'});
  # For footnote and caption closing, when there is a paragraph inside.
  # This makes the brace command the parent element.
  if (exists($current->{'parent'})
      and $current->{'parent'}->{'type'} eq 'argument'
      and exists($current->{'parent'}->{'parent'})
      and exists($current->{'parent'}->{'parent'}->{'cmdname'})
      and exists($self->{'brace_commands'}->{
         $current->{'parent'}->{'parent'}->{'cmdname'}})
      and $self->{'brace_commands'}->{
         $current->{'parent'}->{'parent'}->{'cmdname'}} eq 'context'
      and $current->{'type'} eq 'paragraph') {
    _abort_empty_line($self, $current);
    print STDERR "IN BRACE_COMMAND_CONTEXT end paragraph\n"
      if ($self->{'conf'}->{'DEBUG'});
    $current = _close_container($self, $current, $source_info);
  }

  if (exists($current->{'balanced_braces'})) {
    # balanced_braces happens in non paragraph context only, so merge_text
    # should not change $current
    $current = _merge_text($self, $current, '}');
    $current->{'balanced_braces'} -= 1;
    if (!$current->{'balanced_braces'}) {
      delete($current->{'balanced_braces'});
      print STDERR "REMOVE BALANCED BRACES\n"
         if ($self->{'conf'}->{'DEBUG'});
    } elsif ($self->{'conf'}->{'DEBUG'}) {
      print STDERR "ONE LESS BALANCED BRACES $current->{'balanced_braces'}\n"
    }
  } elsif (exists($current->{'extra'})
           and $current->{'extra'}->{'bracketed_prototype'}) {
    _abort_empty_line($self, $current);
    push @{$current->{'contents'}},
        Texinfo::TreeElement::new({'type' => 'ignorable_delimiter',
                                   'text' => '}'});

    my $arguments_line = $current->{'parent'};
    my $argument = Texinfo::TreeElement::new({'type' => 'argument',
                                              'parent' => $arguments_line});
    push @{$arguments_line->{'contents'}}, $argument;
    $current = $argument;
  } elsif ($current->{'type'} eq 'bracketed_arg') {
    _abort_empty_line($self, $current);
    _isolate_leading_trailing($self, $current);
    push @{$current->{'contents'}},
        Texinfo::TreeElement::new({'type' => 'ignorable_delimiter',
                                   'text' => '}'});
    $current = $current->{'parent'};
  } elsif (exists($current->{'parent'})
           and exists($current->{'parent'}->{'cmdname'})
           and exists($self->{'brace_commands'}
                                 ->{$current->{'parent'}->{'cmdname'}})) {
    _abort_empty_line($self, $current);

    my $brace_command = $current->{'parent'};
    my $closed_cmdname = $brace_command->{'cmdname'};
    my $brace_command_type = $self->{'brace_commands'}->{$closed_cmdname};

    if ($brace_command_type eq 'arguments') {
      _isolate_leading_trailing($self, $current);
    } elsif (($brace_command_type eq 'inline'
              and $current->{'type'} ne 'elided_brace_command_arg')
             ) {
      _isolate_leading_trailing($self, $current, 1);
    }
    push @{$current->{'contents'}},
         Texinfo::TreeElement::new({'type' => 'ignorable_delimiter',
                                    'text' => '}',});

    print STDERR "CLOSING(brace) \@$closed_cmdname\n"
      if ($self->{'conf'}->{'DEBUG'});

    my $args = Texinfo::Common::get_non_empty_brace_args($brace_command);

    if ($closed_cmdname eq 'anchor'
        or $closed_cmdname eq 'namedanchor') {
      if (!defined($args->[0])) {
        _line_error($self, sprintf(__("empty argument in \@%s"),
                                   $closed_cmdname), $source_info);
      } else {
        my $anchor_id_element = $args->[0];
        _check_register_target_element_label($self, $anchor_id_element,
                                             $brace_command, $source_info);
        # the @anchor element_region information is not used in converters
        if (exists($self->{'nesting_context'})
            and $self->{'nesting_context'}->{'regions_stack'}
            and scalar(@{$self->{'nesting_context'}->{'regions_stack'}}) > 0) {
          $anchor_id_element->{'extra'} = {} if (!$anchor_id_element->{'extra'});
          $anchor_id_element->{'extra'}->{'element_region'}
            = $self->{'nesting_context'}->{'regions_stack'}->[-1];
        }
      }
    } elsif ($ref_commands{$closed_cmdname}) {
      my $ref = $brace_command;
      my $link_or_inforef = ($closed_cmdname eq 'link'
                             or $closed_cmdname eq 'inforef');

      if ($link_or_inforef
           and !defined($args->[0]) and !defined($args->[2])
          or (!$link_or_inforef
           and !defined($args->[0]) and !defined($args->[3])
           and !defined($args->[4]))) {
        _line_warn($self, sprintf(__(
           "command \@%s missing a node or external manual argument"),
                              $closed_cmdname), $source_info);
      } else {
        if (defined($args->[0])) {
          my $arg_label = $args->[0];
          my ($first_idx, $end_idx)
           = Texinfo::Common::non_leading_trailing_indices($arg_label);

          if (defined($first_idx)) {
            $arg_label->{'extra'} = {} if (!exists($arg_label->{'extra'}));
            $arg_label->{'extra'}->{'node_content'} = [$first_idx, $end_idx];
            if (!$link_or_inforef
                 and !defined($args->[3]) and !defined($args->[4])
                or $link_or_inforef and !defined($args->[2])) {
              # we use the @*ref command here and not the label command
              # to have more information for messages
              push @{$self->{'document'}->{'internal_references'}}, $ref;
            }
          }
        }
      }
      if (defined($args->[1])) {
        if (_check_empty_expansion($args->[1]->{'contents'})) {
          _line_warn($self, sprintf(__(
          "in \@%s empty cross reference name after expansion `%s'"),
                $closed_cmdname,
                Texinfo::Convert::Texinfo::convert_contents_to_texinfo(
                                                             $args->[1])),
                  $source_info);
        }
      }
      if (!$link_or_inforef and defined($args->[2])) {
        if (_check_empty_expansion($args->[2]->{'contents'})) {
          _line_warn($self, sprintf(__(
           "in \@%s empty cross reference title after expansion `%s'"),
                $closed_cmdname,
                Texinfo::Convert::Texinfo::convert_contents_to_texinfo(
                                                              $args->[2])),
                  $source_info);
        }
      }
    } elsif ($closed_cmdname eq 'image') {
      my $image = $brace_command;
      if (!defined($args->[0])) {
        _line_error($self,
           __("\@image missing filename argument"), $source_info);
      }
      my $document = $self->{'document'};
      if (defined($document->{'global_info'}->{'input_encoding_name'})) {
        $image->{'extra'} = {} if (!exists($image->{'extra'}));
        $image->{'extra'}->{'input_encoding_name'}
           = $document->{'global_info'}->{'input_encoding_name'};
      }
    } elsif ($closed_cmdname eq 'dotless') {
      my $dotless = $brace_command;
      if (defined($args->[0])) {
        my $dotless_argument
       = Texinfo::Convert::Texinfo::convert_contents_to_texinfo($args->[0]);
        if ($dotless_argument ne 'i' and $dotless_argument ne 'j') {
          _line_error($self, sprintf(
                __("\@dotless expects `i' or `j' as argument, not `%s'"),
              $dotless_argument),
              $source_info);
        }
      }
    } elsif ($explained_commands{$closed_cmdname}
             or ($brace_commands{$closed_cmdname}
                 and $brace_commands{$closed_cmdname} eq 'inline')) {
      if (!defined($args->[0])) {
        _line_warn($self,
           sprintf(__("\@%s missing first argument"),
                   $closed_cmdname), $source_info);
      }
    } elsif ($closed_cmdname eq 'errormsg') {
      my ($arg_text, $surplus_arg) = Texinfo::Common::simple_arg_text($current);
      # We do not warn if $surplus_arg is set, even though the command is
      # incorrectly used, as we want to avoid adding to the error text.
      if (defined($arg_text)) {
        _line_error($self, $arg_text, $source_info);
      }
    } elsif ($closed_cmdname eq 'U') {
      my ($arg_text, $surplus_arg) = Texinfo::Common::simple_arg_text($current);
      if (!defined($arg_text) or $arg_text eq '') {
        _line_warn($self, __("no argument specified for \@U"), $source_info);
      } elsif ($arg_text !~ /^[0-9A-Fa-f]+$/) {
        _line_error($self, sprintf(__(
                    "non-hex digits in argument for \@U: %s"), $arg_text),
                           $source_info);
      } elsif (length($arg_text) < 4) {
        # Perl doesn't mind, but too much trouble to do in TeX.
        _line_warn($self, sprintf(__(
          "fewer than four hex digits in argument for \@U: %s"), $arg_text),
                          $source_info);
      } else {
        if ($surplus_arg) {
          _line_warn($self, sprintf(__(
            "superfluous argument to \@%s"), 'U'), $source_info);
        }
        # we don't want to call hex at all if the value isn't
        # going to fit; so first use eval to check.
        # Since integer overflow is only a warning, have to make
        # warnings fatal for the eval to be effective.
        eval qq!use warnings FATAL => qw(all); hex("$arg_text")!;
        if ($@) {
          # leave clue in case something else went wrong.
          warn "\@U hex($arg_text) eval failed: $@\n"
                             if ($self->{'conf'}->{'DEBUG'});
          # argument likely exceeds size of integer
        }
        # ok, value can be given to hex(), so try it.
        if ($@ or hex($arg_text) > 0x10FFFF) {
          _line_error($self, sprintf(__(
             "argument for \@U exceeds Unicode maximum 0x10FFFF: %s"),
             $arg_text),
                             $source_info);
        }
      }
    } elsif (_parent_of_command_as_argument($brace_command->{'parent'})
             and Texinfo::Common::empty_spaces_argument($current)) {
      _register_command_as_argument($self, $brace_command);
    } elsif ($brace_command_type eq 'noarg') {
      my $start_idx = 0;
      if ($current->{'contents'}->[0]->{'type'} eq 'ignorable_space') {
        $start_idx = 1;
      }
      for (my $i = $start_idx; $i < scalar(@{$current->{'contents'}}); $i++) {
        my $arg = $current->{'contents'}->[$i];
        if ($arg->{'type'} ne 'ignorable_delimiter') {
          _line_warn($self, sprintf(__(
                          "command \@%s does not accept arguments"),
                               $closed_cmdname), $source_info);
          last;
        }
      }
    } elsif ($closed_cmdname eq 'sortas') {
      my $subindex_element = $brace_command->{'parent'}->{'parent'};
      if (defined($subindex_element)
          and _is_index_element($self, $subindex_element)) {
        my ($arg, $superfluous_arg) = _text_contents_to_plain_text($current);
        if (defined($arg)) {
          $subindex_element->{'extra'} = {}
            if (!exists($subindex_element->{'extra'}));
          $subindex_element->{'extra'}->{$closed_cmdname} = $arg;
        }
      }
    }

    _register_global_command($self, $brace_command, $source_info);

    # this should set $current to $brace_command->parent
    $current = _close_brace_command($self, $brace_command,
                                    $source_info);

    if ($command_ignore_space_after{$closed_cmdname}) {
      push @{$current->{'contents'}},
         Texinfo::TreeElement::new({'type' => 'ignorable_space',
                                    'text' => '',});
    }

    $current = _begin_preformatted($self, $current)
       if ($close_preformatted_commands{$closed_cmdname});
  # lone braces accepted right in a rawpreformatted
  } elsif ($current->{'type'} eq 'rawpreformatted') {
    $current = _merge_text($self, $current, '}');
  } else {
    _line_error($self, sprintf(__("misplaced }")), $source_info);
  }
  return $current;
}

sub _handle_comma($$$$) {
  my ($self, $current, $line, $source_info) = @_;

  _abort_empty_line($self, $current);
  _isolate_leading_trailing($self, $current);
  # type corresponds to three possible containers: in brace commands,
  # line of block command (float or example) or line (node).
  #my $type = $current->{'type'};
  #die ("type: $type\n") if ($type ne 'argument');
  my $command_element;
  my $argument = $current->{'parent'};
  if ($argument->{'type'} eq 'arguments_line') {
    $command_element = $argument->{'parent'};
  } else {
    $command_element = $current->{'parent'};
  }

  $command_element->{'remaining_args'}--;

  if ($brace_commands{$command_element->{'cmdname'}}
      and $brace_commands{$command_element->{'cmdname'}} eq 'inline') {
    my $expandp = 0;
    $command_element->{'extra'} = {} if (!exists($command_element->{'extra'}));
    # this means that the comma is right after the first argument
    if ($command_element->{'remaining_args'} + 1
          == $commands_args_number{$command_element->{'cmdname'}} - 1) {
      my $inline_type;
      # get the first argument, which is $current and is before the comma.
      my ($first_idx, $end_idx)
        = Texinfo::Common::non_leading_trailing_indices($current);
      if (defined($first_idx)) {
        for (my $i = $first_idx; $i < $end_idx +1; $i++) {
          my $content = $current->{'contents'}->[$i];
          if (exists($content->{'text'})) {
            $inline_type = $content->{'text'};
            last;
          }
        }
      }

      if (!defined($inline_type) or $inline_type eq '') {
        # condition is missing for some reason
        print STDERR "INLINE COND MISSING\n"
          if ($self->{'conf'}->{'DEBUG'});
      } else {
        print STDERR "INLINE: $inline_type\n" if ($self->{'conf'}->{'DEBUG'});
        if ($inline_format_commands{$command_element->{'cmdname'}}) {
          if ($self->{'expanded_formats_hash'}->{$inline_type}) {
            $expandp = 1;
            $command_element->{'extra'}->{'inline_index'} = 1;
          } else {
            $expandp = 0;
          }
        } elsif (($command_element->{'cmdname'} eq 'inlineifset'
                  and exists($self->{'values'}->{$inline_type}))
                 or ($command_element->{'cmdname'} eq 'inlineifclear'
                     and ! exists($self->{'values'}->{$inline_type}))) {
          $expandp = 1;
          $command_element->{'extra'}->{'inline_index'} = 1;
        } else {
          $expandp = 0;
        }
      }

      # Skip first argument for a false @inlinefmtifelse
      if (!$expandp and $command_element->{'cmdname'} eq 'inlinefmtifelse') {
        $command_element->{'extra'}->{'inline_index'} = 2;

        my $elided_arg_elt
          = Texinfo::TreeElement::new({'type' => 'elided_brace_command_arg',
                                       'contents' => [],
                                       'parent' => $command_element,});
        push @{$command_element->{'contents'}}, $elided_arg_elt;
        push @{$elided_arg_elt->{'contents'}},
          Texinfo::TreeElement::new({'type' => 'ignorable_delimiter',
                                     'text' => ','});
        my $arg_text_e
          = Texinfo::TreeElement::new({'type' => 'raw', 'text' => '',});
        push @{$elided_arg_elt->{'contents'}}, $arg_text_e;

        # Scan forward to get the next argument.
        my $brace_count = 1;
        while ($brace_count > 0) {
          # Forward to next comma or brace
          if ($line =~ s/([^{,}]*)([,{}])//) {
            $arg_text_e->{'text'} .= $1;
            my $delimiter = $2;
            if ($delimiter eq ',') {
              if ($brace_count == 1) {
                $command_element->{'remaining_args'}--;
                last;
              }
              $arg_text_e->{'text'} .= $delimiter;
            } elsif ($delimiter eq '{') {
              $brace_count++;
              $arg_text_e->{'text'} .= $delimiter;
            } elsif ($delimiter eq '}') {
              $brace_count--;
              $arg_text_e->{'text'} .= $delimiter if ($brace_count);
            }
          } else {
            $arg_text_e->{'text'} .= $line;
            ($line, $source_info)
            # there is a test a situation with macro call closing in ignored
            # @inlinefmtifelse first part (not counting the format):
            # t/*macro.t macro_end_call_in_ignored_inlinefmtifelse.
               = _next_text($self, $elided_arg_elt);
            if (not defined($line)) {
              # error - unbalanced brace
              return ($elided_arg_elt, $line, $source_info, $GET_A_NEW_LINE);
              # goto funexit;  # used in XS code
            }
          }
        }
        if ($brace_count == 0) {
          # Second part (not counting the format) is missing.
          $line = '}' . $line;
          return ($elided_arg_elt, $line, $source_info);
          # goto funexit;  # used in XS code
        }
        # start of the second @inlinefmtifelse part (not counting the format)
        # when condition is false.  Keep it.
        $expandp = 1;
      }
    } elsif ($command_element->{'cmdname'} eq 'inlinefmtifelse') {
      # Second part of @inlinefmtifelse (not counting the format) when
      # condition is true. Discard second part.
      $expandp = 0;
    }
    # If this command is not being expanded, add an elided argument,
    # and scan forward to the closing brace.
    if (!$expandp) {
      my $elided_arg_elt
        = Texinfo::TreeElement::new({'type' => 'elided_brace_command_arg',
                                     'contents' => [],
                                     'parent' => $command_element,});
      push @{$command_element->{'contents'}}, $elided_arg_elt;
      push @{$elided_arg_elt->{'contents'}},
        Texinfo::TreeElement::new({'type' => 'ignorable_delimiter',
                                   'text' => ','});
      my $arg_text_e
        = Texinfo::TreeElement::new({'type' => 'raw', 'text' => '',});
      push @{$elided_arg_elt->{'contents'}}, $arg_text_e;

      my $brace_count = 1;
      while ($brace_count > 0) {
        if ($line =~ s/([^{}]*)([{}])//) {
          $arg_text_e->{'text'} .= $1;
          my $delimiter = $2;
          if ($delimiter eq '{') {
            $brace_count++;
            $arg_text_e->{'text'} .= $delimiter;
          } else {
            $brace_count--;
            $arg_text_e->{'text'} .= $delimiter if ($brace_count);
          }
        } else {
          $arg_text_e->{'text'} .= $line;
          # test for a situation with macro call end in ignored
          # @inline* last arg are in
          # t/*macro.t macro_end_call_in_ignored_inlinefmt
          # t/*macro.t macro_end_call_in_ignored_inlineraw
          # t/*macro.t macro_end_call_in_ignored_inlinefmtifelse_else
          ($line, $source_info)
             = _next_text($self, $elided_arg_elt);
          if (not defined($line)) {
            # error - unbalanced brace
            return ($elided_arg_elt, $line, $source_info, $GET_A_NEW_LINE);
            # goto funexit;  # used in XS code
          }
        }
      }
      $line = '}' . $line;
      return ($elided_arg_elt, $line, $source_info);
      # goto funexit;  # used in XS code
    }
  }
  my $new_arg
    = Texinfo::TreeElement::new({'type' => $current->{'type'},
                                 'parent' => $argument,});
  push @{$new_arg->{'contents'}},
    Texinfo::TreeElement::new({'type' => 'ignorable_delimiter',
                               'text' => ','});
  push @{$argument->{'contents'}}, $new_arg;

  return ($new_arg, $line, $source_info);
}

sub _new_macro($$$) {
  my ($self, $name, $current) = @_;

  return if $self->{'conf'}->{'NO_USER_COMMANDS'};

  my $macrobody;
  if (exists($current->{'contents'})) {
    $macrobody =
       Texinfo::Convert::Texinfo::convert_to_texinfo(
         Texinfo::TreeElement::new({'type' => 'generic_container',
                                    'contents' => $current->{'contents'} }));
  }
  $self->{'macros'}->{$name} = {
    'element' => $current,
    'macrobody' => $macrobody
  };
  # FIXME warn replaced alias/..., like for macro/macro?
  delete $self->{'aliases'}->{$name};
  # could be cleaner to delete definfoenclose'd too, but macros
  # are expanded earlier
}

sub _process_macro_block_contents($$) {
  my ($self, $current) = @_;

  my ($line, $source_info) = _next_text($self, $current);

  while (1) {
    if (!defined($line)) {
      # unclosed block
      # Error for unclosed raw block commands (except for the first level)
      while (@{$self->{'macro_block_stack'}}) {
        my $end_macro_block = pop @{$self->{'macro_block_stack'}};
        _line_error($self, sprintf(__("expected \@end %s"), $end_macro_block),
                           $source_info);
      }
      return (undef, $source_info);
    }
    # r?macro may be nested
    if ($line =~ /^\s*\@((line|r)?macro)\s+/) {
      push @{$self->{'macro_block_stack'}}, $1;
      print STDERR "RAW SECOND LEVEL $1 in \@$current->{'cmdname'}\n"
        if ($self->{'conf'}->{'DEBUG'});
    } elsif ($line =~ /^(\s*?)\@end\s+([a-zA-Z][\w-]*)/
             and ((scalar(@{$self->{'macro_block_stack'}}) > 0
                   and $2 eq $self->{'macro_block_stack'}->[-1])
                  or (scalar(@{$self->{'macro_block_stack'}}) == 0
                      and $2 eq $current->{'cmdname'}))) {
      if (scalar(@{$self->{'macro_block_stack'}}) == 0) {
        if ($line =~ s/^(\s+)//) {
          push @{$current->{'contents'}},
            Texinfo::TreeElement::new({ 'text' => $1, 'type' => 'raw' });
          _line_warn($self, sprintf(
                __("\@end %s should only appear at the beginning of a line"),
                                   $current->{'cmdname'}), $source_info);
        }
        if (exists($current->{'extra'})
            and defined($current->{'extra'}->{'macro_name'})) {
          my $name = $current->{'extra'}->{'macro_name'};
          if (exists($self->{'macros'}->{$name})) {
            _line_warn($self, sprintf(__("macro `%s' previously defined"),
                                      $name), $current->{'source_info'});
            _line_warn($self, sprintf(__(
                               "here is the previous definition of `%s'"),
           $name), $self->{'macros'}->{$name}->{'element'}->{'source_info'});
          }
          if ($all_commands{$name}
              or ($name eq 'txiinternalvalue'
                  and $self->{'conf'}->{'accept_internalvalue'})) {
            _line_warn($self, sprintf(__(
                              "redefining Texinfo language command: \@%s"),
                                      $name), $current->{'source_info'});
          }
          if (exists($current->{'extra'})
              and exists($current->{'extra'}->{'formal_args'})) {
            _new_macro($self, $name, $current);
          }
        }
        print STDERR "CLOSED user-defined $current->{'cmdname'}\n"
                                     if ($self->{'conf'}->{'DEBUG'});
        # start a new line for the @end line (without the first spaces on
        # the line that have already been put in a raw container).
        # This is normally done at the beginning of a line, but not here,
        # as we directly got the line.  As the @end is processed just below,
        # an empty line will not appear in the output, but it is needed to
        # avoid a duplicate warning on @end not appearing at the beginning
        # of the line
        push @{$current->{'contents'}},
              Texinfo::TreeElement::new({ 'type' => 'empty_line',
                                          'text' => '',});
        last;
      } else {
        my $closed_cmdname = pop @{$self->{'macro_block_stack'}};
      }
    }
    push @{$current->{'contents'}},
      Texinfo::TreeElement::new({ 'text' => $line, 'type' => 'raw',});

    ($line, $source_info) = _next_text($self, $current);
  }
  return ($line, $source_info);
}

# get input text to until the @end of raw block command, return the
# @end line.
sub _process_raw_block_contents($$) {
  my ($self, $current) = @_;

  my $cmdname = $current->{'cmdname'};

  print STDERR "BLOCK raw or ignored $cmdname\n"
    if ($self->{'conf'}->{'DEBUG'});

  my ($line, $source_info) = _next_text($self, $current);

  my $level = 1;

  while (1) {
    if (!defined($line)) {
      # unclosed block
      # no warning for the top-level @-command, there will be one
      # when closing the command
      while ($level > 1) {
        _line_error($self, sprintf(__("expected \@end %s"), $cmdname),
                           $source_info);
        $level--;
      }
      return (undef, $source_info);
    }
    if ($line =~ /^\s*\@($cmdname)(\@|\s+)/) {
      $level++;
      print STDERR "RAW SECOND LEVEL \@$cmdname\n"
        if ($self->{'conf'}->{'DEBUG'});
    } elsif ($line =~ /^(\s*?)\@end\s+([a-zA-Z][\w-]*)/
             and $2 eq $cmdname) {
      $level--;
      if ($level == 0) {
        if ($line =~ s/^(\s+)//) {
          push @{$current->{'contents'}},
            Texinfo::TreeElement::new({ 'text' => $1, 'type' => 'raw',});
          _line_warn($self, sprintf(
                __("\@end %s should only appear at the beginning of a line"),
                                   $cmdname), $source_info);
        }
        print STDERR "CLOSED raw or ignored $cmdname\n"
                                     if ($self->{'conf'}->{'DEBUG'});
        # start a new line for the @end line (without the first spaces on
        # the line that have already been put in a raw container).
        # This is normally done at the beginning of a line, but not here,
        # as we directly got the line.  As the @end is processed just below,
        # an empty line will not appear in the output, but it is needed to
        # avoid a duplicate warning on @end not appearing at the beginning
        # of the line
        push @{$current->{'contents'}},
              Texinfo::TreeElement::new({ 'type' => 'empty_line',
                                          'text' => '',});
        last;
      }
    }
    push @{$current->{'contents'}},
      Texinfo::TreeElement::new({ 'text' => $line, 'type' => 'raw',});

    ($line, $source_info) = _next_text($self, $current);
  }
  return ($line, $source_info);
}

sub _process_ignored_raw_format_block_contents($$) {
  my ($self, $current) = @_;

  # we proceed with an internal loop here as there cannot be any
  # expansion within an ignored format_raw.  We leave the @end line
  # in line and do not change retval to have the @end line be processed
  # by the following call to process_remaining_on_line
  my ($line, $source_info) = _next_text($self, $current);

  my $e_elided_rawpreformatted
    = Texinfo::TreeElement::new({'type' => 'elided_rawpreformatted',
                                 'parent' => $current });
  push @{$current->{'contents'}}, $e_elided_rawpreformatted;
  while (1) {
  # A source mark here is tested in t/*macro.t macro_end_call_in_ignored_raw
    if (!defined($line)) {
      # unclosed block
      return ($line, $source_info);
    } elsif ($line =~ /^\s*\@end\s+$current->{'cmdname'}/) {
      print STDERR "CLOSED ignored raw preformated $current->{'cmdname'}\n"
        if ($self->{'conf'}->{'DEBUG'});
      last;
    } else {
      my $raw_text
        = Texinfo::TreeElement::new({'type' => 'raw', 'text' => $line,});
      push @{$e_elided_rawpreformatted->{'contents'}}, $raw_text;
    }
    ($line, $source_info) = _next_text($self, $e_elided_rawpreformatted);
  }
  # start a new line for the @end line, this is normally done
  # at the beginning of a line, but not here, as we directly
  # got the line.
  # based on whitespace_chars_except_newline in XS parser
  $line =~ s/^([ \t\cK\f]*)//;
  push @{$current->{'contents'}},
        Texinfo::TreeElement::new({ 'type' => 'empty_line',
                                    'text' => $1,});
  return ($line, $source_info);
}

sub _process_remaining_on_line($$$$) {
  my ($self, $current, $line, $source_info) = @_;

  my $retval = $STILL_MORE_TO_PROCESS;

  #print STDERR "PROCESS "._debug_protect_eol($line)."\n"
  #    if ($self->{'conf'}->{'DEBUG'});

  # this mostly happens in the following cases:
  #   after expansion of user defined macro that doesn't end with EOL
  #   after a protection of @\n in @def* line
  #   at the end of an expanded Texinfo fragment
  while ($line eq '') {
    print STDERR "EMPTY TEXT in: "
     .Texinfo::Common::debug_print_element($current)."\n"
      if ($self->{'conf'}->{'DEBUG'});
    ($line, $source_info) = _next_text($self, $current);
    if (!defined($line)) {
      # End of the file or of a text fragment.
      print STDERR "NO MORE LINE for empty text\n"
                            if ($self->{'conf'}->{'DEBUG'});
      return ($current, $line, $source_info, $retval);
      # goto funexit;  # used in XS code
    }
    # this shows beginning of lines (right after 'empty_line') with
    # _next_text obtained.  This new text therefore does not
    # go through _parse_texi code that happens at the beginning
    # of lines, mostly checking cpp directives.
    # elsif ($current->{'contents'} and @{$current->{'contents'}}
    #        and $current->{'contents'}->[-1]->{'type'} eq 'empty_line'
    #        and $line ne '') {
    #  my $macro_name = '';
    #  $macro_name = $source_info->{'macro'}
    #                   if (defined($source_info->{'macro'}));
    #  print STDERR "New text in empty line $source_info->{'line_nr'}.$macro_name !$line!\n";
    #}
  }

  my $command_length;
  my @line_parsing = _parse_texi_regex($line);
  my ($arobase, $open_brace, $close_brace, $comma,
      $asterisk, $form_feed, $menu_only_separator, $misc_text)
        = @line_parsing;
  my $menu_separator = $comma;
  $menu_separator = $menu_only_separator if (!$comma);
  print STDERR "PARSED: "
    .join(', ',map {!defined($_) ? 'UNDEF' : "'$_'"} @line_parsing)."\n"
       if ($self->{'conf'}->{'DEBUG'} and $self->{'conf'}->{'DEBUG'} > 3);

  my $macro_call_element;
  my $command;
  my $at_command;
  my $from_alias;
  if ($arobase) {

    my $is_single_letter;
    my $command_string = $line;
    substr($command_string, 0, 1) = '';
    ($command, $is_single_letter) = _parse_command_name($command_string);

    if (defined($command)) {
      $command_length = length($command) +1;
    } else {
      substr($line, 0, 1) = '';
      # @ was followed by gibberish or by nothing, for instance at the
      # very end of a string/file.
      _line_error($self, __("unexpected \@"), $source_info);
      return ($current, $line, $source_info, $retval);
      # goto funexit;  # used in XS code
    }

    if (! $is_single_letter) {
      if (exists($self->{'aliases'}->{$command})) {
        $from_alias = $command;
        $command = $self->{'aliases'}->{$from_alias};
      }

      # handle user defined macros before anything else since
      # their expansion may lead to changes in the line
      if ($self->{'macros'}->{$command}) {
        my $arg_line = $line;
        substr($arg_line, 0, $command_length) = '';

        ($macro_call_element, $arg_line, $source_info)
          = _handle_macro($self, $current, $arg_line, $source_info, $command,
                          $from_alias);
        $line = $arg_line;
        if ($macro_call_element) {
          # directly get the following input (macro expansion text) instead
          # of going through the next call of process_remaining_on_line and
          # the processing of empty text.  No difference in output, more
          # efficient.

          ($line, $source_info) = _next_text($self, $current);

        }
        return ($current, $line, $source_info, $retval);
        # goto funexit;  # used in XS code
      }
      # expand value if it can change the line.  It considered again
      # together with other commands below for all the other cases
      # which may need a well formed tree, which is not needed here, and
      # early value expansion may be needed to provide with an argument.
      if ($command eq 'value') {
        my $remaining_line = $line;
        substr($remaining_line, 0, $command_length) = '';
        my $spaces_element;
        if ($self->{'conf'}->{'IGNORE_SPACE_AFTER_BRACED_COMMAND_NAME'}
            and $remaining_line =~ s/^(\s+)//) {
          $spaces_element = Texinfo::TreeElement::new({'text' => $1,
                                          'type' => 'ignorable_space'});
        }
        # REVALUE
        if ($remaining_line =~ s/^{([\w\-][^\s{\\}~`\^+"<>|@]*)}//) {
          my $value = $1;
          if (exists($self->{'values'}->{$value})) {
            if ($self->{'conf'}->{'MAX_MACRO_CALL_NESTING'}
                and $self->{'value_expansion_nr'}
                         >= $self->{'conf'}->{'MAX_MACRO_CALL_NESTING'}) {
              _line_warn($self, sprintf(__(
 "value call nested too deeply (set MAX_MACRO_CALL_NESTING to override; current value %d)"),
                       $self->{'conf'}->{'MAX_MACRO_CALL_NESTING'}), $source_info);
              $line = $remaining_line;
              return ($current, $line, $source_info, $retval);
              # goto funexit;  # used in XS code
            }
            $self->{'value_expansion_nr'}++;
            _input_push_text($self, $remaining_line, $source_info->{'line_nr'});
            _input_push_text($self, $self->{'values'}->{$value},
                             $source_info->{'line_nr'}, undef, $value);
            my $sm_value_element = _new_value_element($command, $value, undef,
                                                      $spaces_element);
            my $value_source_mark = {'sourcemark_type' => 'value_expansion',
                                     'status' => 'start',
                                     'line' => $self->{'values'}->{$value},
                                     'element' => $sm_value_element};
            _register_source_mark($self, $current, $value_source_mark);
            $self->{'input'}->[0]->{'input_source_mark'} = $value_source_mark;
            $line = '';
            return ($current, $line, $source_info, $retval);
            # goto funexit;  # used in XS code
          }
        }
      }
    }
  }

  # special case for @-command as argument of @itemize or @*table.
  # The normal case for those are to be identifier only, not a true command
  # with argument, so can be followed by anything.  If followed by
  # braces, will be handled as a normal brace command.
  #
  # Need to be done as early as possible such that no other condition
  # prevail and lead to a missed command
  if (exists($current->{'cmdname'})
      and exists($self->{'brace_commands'}->{$current->{'cmdname'}})
      and not $self->{'brace_commands'}->{$current->{'cmdname'}} eq 'accent'
      and !$open_brace
      and _parent_of_command_as_argument($current->{'parent'})) {
    _register_command_as_argument($self, $current);
    $current = $current->{'parent'};
  }

  # command but before an opening brace, otherwise $current
  # would be an argument type and not the command, and a new
  # @-command was found.  This means that the $current->{'cmdname'}
  # argument (an opening brace, or a character after spaces for
  # accent commands) was not found and there is already a new command.
  if (defined($command)
      and exists($current->{'cmdname'})
      and exists($self->{'brace_commands'}->{$current->{'cmdname'}})) {
    _line_error($self, sprintf(__("\@%s expected braces"),
                       $current->{'cmdname'}), $source_info);
    $current = $current->{'parent'};
  }

  # handle unknown @-command
  if (defined($command) and !$all_commands{$command}
      and !$self->{'definfoenclose'}->{$command}
      and !$self->{'index_entry_commands'}->{$command}
      # @txiinternalvalue is invalid unless accept_internalvalue is set
      and !($command eq 'txiinternalvalue'
            and $self->{'conf'}->{'accept_internalvalue'})
      and !$macro_call_element) {
    _line_error($self, sprintf(__("unknown command `%s'"),
                                  $command), $source_info);
    substr($line, 0, $command_length) = '';
    return ($current, $line, $source_info, $retval);
    # goto funexit;  # used in XS code
  }

  # this is used to pass $current to a function that can modify
  # it by replacing the array content.
  my @current_array_for_ref = ($current);

  # Brace commands not followed immediately by a brace
  # opening.  In particular cases that may lead to "command closing"
  # or following character association with an @-command, for accent
  # commands.

  # This condition can only happen immediately after the command opening,
  # otherwise the current element is in the 'contents' and not right in the
  # command container.
  if (exists($current->{'cmdname'})
      and exists($self->{'brace_commands'}->{$current->{'cmdname'}})
      and !$open_brace) {

    print STDERR "BRACE CMD: no brace after \@$current->{'cmdname'}"
       ."||| "._debug_protect_eol($line)."\n"
           if ($self->{'conf'}->{'DEBUG'});

    # Note that non ascii spaces do not count as spaces
    if ($line =~ /^(\s+)/
        and ($self->{'brace_commands'}->{$current->{'cmdname'}} eq 'accent'
             or $self->{'conf'}->{'IGNORE_SPACE_AFTER_BRACED_COMMAND_NAME'})) {
      my $added_space = $1;
      my $additional_newline;
      if ($added_space =~ /\n/) {
        _line_warn($self, sprintf(
           __("command `\@%s' must not be followed by new line"),
           $current->{'cmdname'}), $source_info);
        my $top_context = _top_context($self);
        if (($top_context eq 'ct_line'
             and defined($self->{'context_command_stack'}->[-1]))
            or $top_context eq 'ct_def') {
          # do not consider the end of line to be possibly between
          # the @-command and the opening brace if at the end of a
          # line or block @-command.
          $current = $current->{'parent'};
          $current = _merge_text($self, $current, $added_space);
          _isolate_leading_trailing($self, $current);
          $current = _end_line($self, $current, $source_info);
          return ($current, $line, $source_info, $GET_A_NEW_LINE);
          # goto funexit;  # used in XS code
        }
        $additional_newline = 1;
      }
      if (!exists($current->{'contents'})) {
        # We add the argument of the brace command, but do not set
        # current to the argument right now, such that it can be determined
        # that the opening brace or argument has not been seen yet
        my $argument = Texinfo::TreeElement::new({'type' => 'argument',
                                   'contents' => [], 'parent' => $current});
        push @{$current->{'contents'}}, $argument;
        $line =~ s/^(\s+)//;
        my $spaces_after_command = $1;
        push @{$argument->{'contents'}},
          Texinfo::TreeElement::new({'text' => $spaces_after_command,
                                     'type' => 'ignorable_space'});
        if ($self->{'conf'}->{'DEBUG'}) {
          my $spaces_after_command_str = $spaces_after_command;
          $spaces_after_command_str =~ s/\n/\\n/g;
          print STDERR "BRACE CMD before brace init spaces ".
                 "'$spaces_after_command_str'\n";
        }
      } else {
        # contents, at this point can only be for argument with
        # space after command before arg
        my $space_after_cmd_before_arg
          = $current->{'contents'}->[0]->{'contents'}->[0];
        if ($additional_newline
            and $space_after_cmd_before_arg->{'text'} =~ /\n/) {
          # only ignore spaces and one newline, two newlines lead to
          # an empty line before the brace or argument which is incorrect.
          print STDERR "BRACE CMD before brace second newline stops spaces\n"
            if $self->{'conf'}->{'DEBUG'};
          _line_error($self, sprintf(__("\@%s expected braces"),
                             $current->{'cmdname'}), $source_info);
          $current = $current->{'parent'};
        } else {
          $line =~ s/^(\s+)//;
          $space_after_cmd_before_arg->{'text'} .= $added_space;
          print STDERR "BRACE CMD before brace add spaces '$added_space'\n"
            if $self->{'conf'}->{'DEBUG'};
        }
      }
    # special case for accent commands, use following character except @
    # as argument.  Note that since we checked before that there isn't
    # an @-command opening, there should not be an @ anyway.  The line
    # may possibly be empty in some specific case, without end of line.
    } elsif ($brace_commands{$current->{'cmdname'}} eq 'accent'
             and $line =~ s/^([^@])//) {
      my $arg_char = $1;
      print STDERR "ACCENT \@$current->{'cmdname'} following_arg: $arg_char\n"
        if ($self->{'conf'}->{'DEBUG'});
      my $following_arg;
      if (!exists($current->{'contents'})) {
        $following_arg
          = Texinfo::TreeElement::new({'type' => 'argument',
                       'contents' => [], 'parent' => $current});
        push @{$current->{'contents'}}, $following_arg;
      } else {
        $following_arg = $current->{'contents'}->[0];
      }
      my $accent_arg
        = Texinfo::TreeElement::new({'text' => $arg_char,
                                     'type' => 'normal_text'});
      push @{$following_arg->{'contents'}}, $accent_arg;

      if ($current->{'cmdname'} eq 'dotless'
          and $arg_char ne 'i' and $arg_char ne 'j') {
        _line_error($self, sprintf(
                  __("\@dotless expects `i' or `j' as argument, not `%s'"),
                                   $arg_char),
                           $source_info);
      }
      $current = $current->{'parent'};
    } else {
      _line_error($self, sprintf(__("\@%s expected braces"),
                         $current->{'cmdname'}), $source_info);
      $current = $current->{'parent'};
    }
  } elsif (_handle_menu_entry_separators($self, \@current_array_for_ref,
                                         \$line, $source_info, $asterisk,
                                         $menu_separator)) {
    $current = $current_array_for_ref[0];
  # Any other @-command.
  } elsif (defined($command)) {
    substr($line, 0, $command_length) = '';

    print STDERR "COMMAND \@".Texinfo::Common::debug_command_name($command)
                  ."\n" if ($self->{'conf'}->{'DEBUG'});

    # @value not expanded (expansion is done above), and @txiinternalvalue
    if ($command eq 'value' or $command eq 'txiinternalvalue') {
      my $spaces_element;
      if ($self->{'conf'}->{'IGNORE_SPACE_AFTER_BRACED_COMMAND_NAME'}
          and $line =~ s/^(\s+)//) {
        $spaces_element = Texinfo::TreeElement::new({'text' => $1,
                                  'type' => 'ignorable_space'});
      }
      # REVALUE
      if ($line =~ s/^{([\w\-][^\s{\\}~`\^+"<>|@]*)}//) {
        my $value = $1;
        if ($command eq 'value') {
          if (not exists($self->{'values'}->{$value})) {
            _abort_empty_line($self, $current);

            _line_warn($self,
               sprintf(__("undefined flag: %s"), $value), $source_info);

            # caller should expand something along
            # cdt($self, '@{No value for `{value}\'@}',
            #                            {'value' => ...});
            my $new_element = _new_value_element($command, $value, $current,
                                                 $spaces_element);
            push @{$current->{'contents'}}, $new_element;
          # expansion of value already done above
          #} else {
          }
        } else {
          # txiinternalvalue
          _abort_empty_line($self, $current);
          my $new_element = _new_value_element($command, $value, $current,
                                               $spaces_element);
          push @{$current->{'contents'}}, $new_element;
        }
      } else {
        _line_error($self, sprintf(__("bad syntax for \@%s"),
                             $command), $source_info);
      }
      return ($current, $line, $source_info, $retval);
      # goto funexit;  # used in XS code
    }

    if (defined($deprecated_commands{$command})
        and (!defined($self->{'warned_deprecated_commands'}->{$command})
             or ($self->{'warned_deprecated_commands'}->{$command} < 2))) {
       _line_warn($self, sprintf(__("\@%s is obsolete"),
                                 $command), $source_info);
      if (++($self->{'warned_deprecated_commands'}->{$command}) == 2) {
        _line_warn($self, sprintf(__("further warnings for \@%s suppressed"),
                                  $command),
                   $source_info, 1);
      }
    }

    # special case with @ followed by a newline protecting end of lines
    # in @def*
    if (_top_context($self) eq 'ct_def' and $command eq "\n") {
      my $line_continuation_source_mark
        = { 'sourcemark_type' => 'defline_continuation' };
      _register_source_mark($self, $current, $line_continuation_source_mark);
      ($line, $source_info) = _next_text($self, $current);
      return ($current, $line, $source_info, $retval);
    }

    # warn on not appearing at line beginning.  Need to do before closing
    # paragraph as it also closes the empty line
    my $last_element;
    if (exists($current->{'contents'})) {
      $last_element = $current->{'contents'}->[-1];
    }
    if ((!defined($last_element)
         or $last_element->{'type'} ne 'empty_line')
        and $begin_line_commands{$command}) {
      _line_warn($self,
          sprintf(__("\@%s should only appear at the beginning of a line"),
                  $command), $source_info);
    }

    _abort_empty_line($self, $current);

    if ($close_paragraph_not_preformatted{$command}) {
      $current = _end_paragraph($self, $current, $source_info);
    } elsif ($close_preformatted_commands{$command}) {
      $current = _end_paragraph_preformatted($self, $current, $source_info);
    }

    # command used to get command data.  Needed for the multicategory
    # @item command
    my $data_cmdname = $command;
    # cannot check parent before closing paragraph/preformatted
    $data_cmdname = 'item_LINE'
      if ($command eq 'item' and _item_line_parent($current));

    _check_valid_nesting($self, $current, $command, $source_info);
    _check_valid_nesting_context($self, $command, $source_info);

    if ($in_index_commands{$command}
        # it is important to check if in an index command, as otherwise
        # the internal space type is not processed and remains as is in
        # the final tree.
        and _is_index_element($self, $current->{'parent'})) {
      if ($command eq 'subentry') {
        # isolate spaces appearing before the @subentry
        _isolate_trailing_space($current, 'ignorable_space');
      } else {
        # an internal and temporary space type that is converted to
        # a normal space if followed by text or a
        # "ignorable_space" if followed by spaces only when the
        # index or subentry command is done.
        _isolate_trailing_space($current,
                                'internal_spaces_before_brace_in_index');
      }
    }

    unless ($self->{'no_paragraph_commands'}->{$data_cmdname}) {
      if (_in_begin_paragraph($self, $current)) {
        $current = _begin_paragraph($self, $current);
      }
    }

    my $command_element;

    if (defined($nobrace_commands{$data_cmdname})) {
      ($current, $line, $retval, $command_element)
        = _handle_other_command($self, $current, $command, $line, $source_info);

    } elsif (defined($self->{'line_commands'}->{$data_cmdname})) {
      # line commands
      ($current, $line, $retval, $command_element)
       = _handle_line_command($self, $current, $command, $data_cmdname, $line,
                              $source_info);

      # we can only be in an ignored format_raw if we are directly in
      # the command, as a rawpreformatted container is immediatly added in a non
      # ignored format_raw.  Followed by a comment
      if (exists($current->{'cmdname'})
          and $block_commands{$current->{'cmdname'}}
          and $block_commands{$current->{'cmdname'}} eq 'format_raw') {
        ($line, $source_info)
           = _process_ignored_raw_format_block_contents($self, $current);
        $retval = $STILL_MORE_TO_PROCESS;
      # in a 'raw' verbatim or ignore or ignored conditional followed by
      # a comment
      } elsif ($retval == $GET_A_NEW_LINE
          and exists($current->{'cmdname'})
          and $block_commands{$current->{'cmdname'}}
          and ($block_commands{$current->{'cmdname'}} eq 'raw'
               or $block_commands{$current->{'cmdname'}} eq 'conditional')) {
        ($line, $source_info) = _process_raw_block_contents($self, $current);
        $retval = $STILL_MORE_TO_PROCESS;
      }
    } elsif (exists($block_commands{$data_cmdname})) {
      if ($command eq 'macro' or $command eq 'rmacro'
          or $command eq 'linemacro') {
        $command_element = _parse_macro_command_line($self, $command, $line,
                                                     $current, $source_info);
        push @{$current->{'contents'}}, $command_element;
        $current = $command_element;
        ($line, $source_info) = _process_macro_block_contents($self, $current);
      } else {
        # @-command with matching @end opening
        ($current, $line, $command_element)
          = _handle_block_command($self, $current, $command, $line, $source_info);
      }

    } elsif (exists($self->{'brace_commands'}->{$data_cmdname})) {
      ($current, $command_element)
        = _handle_brace_command($self, $current, $command, $source_info);
    }

    if (defined($from_alias) and $command_element) {
      $command_element->{'extra'} = {}
        if (!exists($command_element->{'extra'}));
      $command_element->{'extra'}->{'alias_of'} = $from_alias;
    }
  } elsif ($open_brace) {
    substr($line, 0, 1) = '';
    ($current, $line)
       = _handle_open_brace($self, $current, $line, $source_info);
    # in @verb
    if (exists($current->{'parent'})
        and exists($current->{'parent'}->{'cmdname'})
        and $current->{'parent'}->{'cmdname'} eq 'verb') {
      my $verb_delimiter
         = Texinfo::Common::get_verb_delimiter($current->{'parent'});
      my $char;
      if (defined($verb_delimiter)) {
        $char = quotemeta($verb_delimiter);
      } else {
        $char = '';
      }
      while (1) {
        if ($line =~ s/^(.*?)$char\}/\}/) {
          push @{$current->{'contents'}},
            Texinfo::TreeElement::new({'text' => $1, 'type' => 'raw'})
              if ($1 ne '');
          if (defined($verb_delimiter)) {
            push @{$current->{'contents'}},
              Texinfo::TreeElement::new({'text' => $verb_delimiter,
                                         'type' => 'ignorable_delimiter'});
          }
          print STDERR "END VERB\n" if ($self->{'conf'}->{'DEBUG'});
          last;
        }
        push @{$current->{'contents'}},
          Texinfo::TreeElement::new({'text' => $line, 'type' => 'raw'});
        print STDERR "LINE VERB: "._debug_protect_eol($line)."\n"
              if ($self->{'conf'}->{'DEBUG'});
        ($line, $source_info) = _next_text($self, $current);
        if (!defined($line)) {
          return ($current, $line, $source_info, $retval);
        }
      }
    }
  } elsif ($close_brace) {
    substr($line, 0, 1) = '';
    $current = _handle_close_brace($self, $current, $source_info);

  } elsif ($comma) {
    substr ($line, 0, 1) = '';
    if ((exists($current->{'parent'})
         and $current->{'parent'}->{'remaining_args'})
        or (exists($current->{'parent'})
            and exists($current->{'parent'}->{'parent'})
            and $current->{'parent'}->{'parent'}->{'remaining_args'})) {
      ($current, $line, $source_info)
         = _handle_comma($self, $current, $line, $source_info);
    } elsif ($current->{'type'} eq 'argument'
             # this avoids detecting the comma in @cindex as being on the
             # node line in the following case:
             # @node some node
             #
             # @cindex a, b
             and !exists($current->{'parent'}->{'cmdname'})
             and exists($current->{'parent'}->{'parent'})
             and exists($current->{'parent'}->{'parent'}->{'cmdname'})
             and $current->{'parent'}->{'parent'}->{'cmdname'} eq 'node') {
      _line_warn($self, __("superfluous arguments for node"), $source_info);
    } else {
      $current = _merge_text($self, $current, $comma);
    }
  } elsif ($form_feed) {
    substr($line, 0, 1) = '';
    print STDERR "FORM FEED in "
          .Texinfo::Common::debug_print_element($current, 1).": "
           ._debug_protect_eol($line)."\n"
      if ($self->{'conf'}->{'DEBUG'});
    if ($current->{'type'} eq 'paragraph') {
      # A form feed stops and restart a paragraph.
      $current = _close_container($self, $current, $source_info);
      my $line_feed
        = Texinfo::TreeElement::new({'type' => 'empty_line',
                                     'text' => $form_feed,});
      push @{$current->{'contents'}}, $line_feed;
      my $empty_line
        = Texinfo::TreeElement::new({ 'type' => 'empty_line', 'text' => '',});
      push @{$current->{'contents'}}, $empty_line;
    } else {
      $current = _merge_text($self, $current, $form_feed);
    }
  } elsif ($menu_only_separator) {
    substr($line, 0, 1) = '';
    $current = _merge_text($self, $current, $menu_only_separator);
  # Misc text except end of line
  } elsif (defined($misc_text)) {
    #print STDERR "MISC TEXT: $misc_text\n" if ($self->{'conf'}->{'DEBUG'});
    substr($line, 0, length($misc_text)) = '';
    $current = _merge_text($self, $current, $misc_text);
  # end of line
  } else {
    print STDERR "END LINE "
        .Texinfo::Common::debug_print_element($current, 1)."\n"
          if ($self->{'conf'}->{'DEBUG'});
    if ($line =~ s/^(\n)//) {
      $current = _merge_text($self, $current, $1);
    } elsif ($line =~ s/^\0+//) {
      # NOTE this does not happen with _parse_texi_regex Perl implementation
      # as a NUL byte ends up in misc_text.  The XS override cannot pass
      # NUL as strings and cannot therefore put NUL in misc_text, therefore
      # if there are NUL in string we end up here.
      # Also we could have called _merge_text instead of discarding the NUL
      # to be more like _parse_texi_regex Perl, but it should not matter as
      # NUL in input is invalid.  In addition the XS Parser, in general, does
      # something different with NUL.
      return ($current, $line, $source_info, $retval);
    } else {
      _bug_message($self, "Should be at end of line but have `$line'",
                          $source_info, $current);
      die;
    }
    $current = _end_line($self, $current, $source_info);

    # we can only be in an ignored format_raw if we are directly in
    # the command, as a rawpreformatted container is immediatly added in a non
    # ignored format_raw
    if (exists($current->{'cmdname'})
        and $block_commands{$current->{'cmdname'}}
        and $block_commands{$current->{'cmdname'}} eq 'format_raw') {
      ($line, $source_info)
         = _process_ignored_raw_format_block_contents($self, $current);
    # in a 'raw' verbatim or ignore or ignored conditional followed by an
    # end of line
    } elsif (exists($current->{'cmdname'})
             and $block_commands{$current->{'cmdname'}}
             and ($block_commands{$current->{'cmdname'}} eq 'raw'
                  or $block_commands{$current->{'cmdname'}} eq 'conditional')) {
      ($line, $source_info) = _process_raw_block_contents($self, $current);
    } else {
      $retval = $GET_A_NEW_LINE;
    }
  }

 funexit:
  return ($current, $line, $source_info, $retval);
}

# the main subroutine
sub _parse_texi($$) {
  my ($self, $current) = @_;

  my $source_info;
  my $status;
  my $line;

  my $document = $self->{'document'};

 NEXT_LINE:
  while (1) {
    #my $line;
    ($line, $source_info) = _next_text($self, $current);
    if (!defined($line)) {
      print STDERR "NEXT_LINE NO MORE\n" if ($self->{'conf'}->{'DEBUG'});
      last;
    }
    #print STDERR "NCTX @{$self->{'nesting_context'}->{'basic_inline_stack_on_line'}}|$line"
    #  if ($self->{'nesting_context'} and $self->{'nesting_context'}->{'basic_inline_stack_on_line'});

    if ($self->{'conf'}->{'DEBUG'}) {
      my $additional_debug = '';
      if (0) {
        my $source_info_text = '';
        my $macro_name = '';
        $macro_name = $source_info->{'macro'}
                       if (defined($source_info->{'macro'}));
        $source_info_text = "$source_info->{'line_nr'}.$macro_name"
          if ($source_info);
        my @cond_commands = map {$_->[0]} @{$self->{'conditional_stack'}};
        $additional_debug = '('.join('|', _get_context_stack($self))
          .":@cond_commands:$source_info_text)";
      }
      print STDERR "NEW LINE${additional_debug} "
                    . _debug_protect_eol($line)."\n";
      #print STDERR "  $current: "
      #             .Texinfo::Common::debug_print_element($current)."\n";
    }

    # This almost never happens in the tests, because empty lines are mostly
    # generated within a line.
    #if ($line eq '') {
    #  print STDERR "IGNORE EMPTY LINE\n"
    #     if ($self->{'conf'}->{'DEBUG'})
    #  next;
    #}

    next NEXT_LINE if _check_line_directive($self, $current, $line,
                                            $source_info);

    # based on whitespace_chars_except_newline in XS parser
    $line =~ s/^([ \t\cK\f]*)//;
    push @{$current->{'contents'}},
          Texinfo::TreeElement::new({ 'type' => 'empty_line',
                                      'text' => $1,});
    while (1) {
      ($current, $line, $source_info, $status)
         = _process_remaining_on_line($self, $current, $line, $source_info);
      if ($status == $GET_A_NEW_LINE) {
        print STDERR "GET_A_NEW_LINE\n" if ($self->{'conf'}->{'DEBUG'});
        last;
      } elsif ($status == $FINISHED_TOTALLY) {
        print STDERR "FINISHED_TOTALLY\n" if ($self->{'conf'}->{'DEBUG'});
        goto finished_totally;
      }
      # can happen if there is macro expansion at the end of a text fragment
      # or if at the end of a text fragment.
      if (! defined($line)) {
        print STDERR "END LINE in line loop STILL_MORE_TO_PROCESS\n"
                                            if ($self->{'conf'}->{'DEBUG'});
        # If we are in an empty line, we want to end the line as usual.
        # If we are after an opening brace or comma or after an empty
        # string, there won't be any more output to abort those unfinished
        # constructs, so we call abort_empty_line here
        if (not (exists($current->{'contents'})
                 and $current->{'contents'}->[-1]->{'type'} eq 'empty_line'
                 and $current->{'contents'}->[-1]->{'text'} ne '')) {
          _abort_empty_line($self, $current);
        }
        $current = _end_line($self, $current, $source_info);
        # It may happen that there was an @include file on the line, it
        # was pushed to input in _end_line, its contents will be picked up at
        # NEXT_LINE.  Normally, macro and value expansion cannot be triggered
        # by _end_line, so cannot lead to more input being available after
        # an undefined line.
        # Because there can still be content with an include file expansion,
        # need to go to NEXT_LINE, even though for any other situation
        # there is no input anymore.
        last;
      }
    }
  }
 finished_totally:

  while (@{$self->{'conditional_stack'}}) {
    my $cond_info = pop @{$self->{'conditional_stack'}};
    my ($cond_command, $cond_source_mark) = @$cond_info;
    _line_error($self, sprintf(__("expected \@end %s"), $cond_command),
                      $source_info);
  }
  $current = _close_commands($self, $current, $source_info);

  # Make sure we are at the very top - we could have stopped at a root
  # command element (@node, @top, @section), with the document root still
  # to go.  (This happens if the file didn't end with "@bye".)
  while (exists($current->{'parent'})) {
    $current = $current->{'parent'};
  }

  _pop_context($self, ['ct_base', 'ct_line'], $source_info, $current);
  my @context_stack = _get_context_stack($self);
  if (scalar(@context_stack) != 0) {
    die(_bug_message($self, "CONTEXT_STACK not empty at _parse_texi end: "
           .join('|', @context_stack)));
  }

  # Gather text after @bye
  if (defined($line) and $status == $FINISHED_TOTALLY) {
    print STDERR "GATHER AFTER BYE\n" if ($self->{'conf'}->{'DEBUG'});
    my $element_after_bye
      = Texinfo::TreeElement::new({'type' => 'after_end',
                                   'parent' => $current});
    while (1) {
      my $line;
      ($line, $source_info) = _next_text($self, $element_after_bye);
      last if (!defined($line));
      push @{$element_after_bye->{'contents'}},
        Texinfo::TreeElement::new({'text' => $line,
                                   'type' => 'raw',});
    }
    if (exists($element_after_bye->{'contents'})) {
      push @{$current->{'contents'}}, $element_after_bye;
    }
  }

  # check that there is only one empty input remaining and remove
  # it such that it is not re-used by following parser calls.
  my $empty_last_input = shift(@{$self->{'input'}});
  if (exists($empty_last_input->{'th'}) or exists($empty_last_input->{'fh'})
      or exists($empty_last_input->{'source_mark'})
      or scalar(@{$self->{'input'}})) {
    my $msg = '';
    $msg .= 'th set, ' if (exists($empty_last_input->{'th'}));
    $msg .= 'fh set, ' if (exists($empty_last_input->{'fh'}));
    $msg .= 'mark, ' if (exists($empty_last_input->{'source_mark'}));
    $msg .= scalar(@{$self->{'input'}}).' input, '
      if (scalar(@{$self->{'input'}}));

    _bug_message($self, "Non empty last input at the end: $msg\n");
    die;
  }

  delete $self->{'current_node'};
  delete $self->{'current_section'};
  delete $self->{'current_part'};

  # update merged_in for merging hapening after first index merge
  foreach my $index_name (keys(%{$document->{'indices'}})) {
    my $index_info = $document->{'indices'}->{$index_name};
    if (exists($index_info->{'merged_in'})) {
      my $ultimate_idx
           = Texinfo::Common::ultimate_index($document->{'indices'},
                                                         $index_info);
      $index_info->{'merged_in'} = $ultimate_idx->{'name'};
    }
  }

  $document->register_tree($current);

  return $document;
}

# parse special rawline @-commands, unmacro, set, clear.
sub _parse_rawline_command($$$$$) {
  my ($self, $line, $command, $source_info, $element) = @_;

  if ($command eq 'set') {
    # REVALUE
    #if ($line =~ /^([\w\-][^\s{\\}~`\^+"<>|@]*)((\s+)(.+)|(\s+))?$/) {
    # TODO the trailing spaces are not in the value, which does not
    # seems to be what the manual says:
    #   "The value is the remainder of the input line, and can contain
    #    anything."
    if ($line =~ /^([\w\-][^\s{\\}~`\^+"<>|@]*)((\s+)(.*?))?$/) {
      my $name = $1;
      my $arg = $4;
      if (!defined($arg)) {
        $arg = '';
      } else {
        # add the value argument

        my $idx;
        my $line_arg = $element->{'contents'}->[0];
        my $content_nr = scalar(@{$line_arg->{'contents'}});
        for (my $i = 0; $i < $content_nr; $i++) {
          my $content = $line_arg->{'contents'}->[$i];
          if ($content->{'type'} eq 'raw') {
            $idx = $i;
            last;
          }
        }
        # start with the remaining of the line, without leading space, with
        # possibly trailing space and comment.
        my $argument
          = Texinfo::TreeElement::new({'type' => 'argument',
                                       'parent' => $element});
        $argument->{'contents'} = [splice(@{$line_arg->{'contents'}},
                                                $idx, $content_nr - $idx)];
        # new element for the name
        my $name_e = _new_element_at_begin_reloc(
          $argument->{'contents'}->[0], $name, 'raw');
        push @{$line_arg->{'contents'}}, $name_e;

        # new element for the spaces before the value
        my $space_e = _new_element_at_begin_reloc(
          $argument->{'contents'}->[0], $3, 'ignorable_space');

        # reset the argument text with the argument only
        $argument->{'contents'}->[0]->{'text'} = $arg;
        unshift @{$argument->{'contents'}}, $space_e;
        foreach my $content (@{$argument->{'contents'}}) {
          # not actually useful, as there are only text elements
          $content->{'parent'} = $argument
            if (exists($content->{'parent'}));
        }
        push @{$element->{'contents'}}, $argument;
      }
      $self->{'values'}->{$name} = $arg;
    } elsif ($line !~ /\S/) {
      _line_error($self, __("\@set requires a name"), $source_info);
    } else {
      _line_error($self, sprintf(
                    __("bad name for \@%s"), $command), $source_info);
    }
  } elsif ($command eq 'clear') {
    # REVALUE
    if ($line =~ /^([\w\-][^\s{\\}~`\^+"<>|@]*)$/) {
      my $arg = $1;
      delete $self->{'values'}->{$arg};
    } elsif ($line !~ /\S/) {
      _line_error($self, __("\@clear requires a name"), $source_info);
    } else {
      _line_error($self, sprintf(
                    __("bad name for \@%s"), $command), $source_info);
    }
  } elsif ($command eq 'unmacro') {
    # REMACRO
    if ($line =~ /^([[:alnum:]][[:alnum:]\-]*)$/) {
      my $arg = $1;
      delete $self->{'macros'}->{$arg};
      print STDERR "UNMACRO $arg\n" if ($self->{'conf'}->{'DEBUG'});
    } elsif ($line !~ /\S/) {
      _line_error($self, __("\@unmacro requires a name"), $source_info);
    } else {
      _line_error($self, sprintf(
                    __("bad name for \@%s"), $command), $source_info);
    }
  }
}

# at the end of an @-command line with arguments, parse the resulting
# text, to collect aliases, definfoenclose and collect errors on
# wrong arguments.
sub _parse_line_command_args($$$) {
  my ($self, $line_command, $source_info) = @_;

  my $args;

  my $command = $line_command->{'cmdname'};
  my $line_arg;
  if ($root_commands{$command}) {
    # arguments_line type element
    my $arguments_line = $line_command->{'contents'}->[0];
    $line_arg = $arguments_line->{'contents'}->[0];
  } else {
    $line_arg = $line_command->{'contents'}->[0];
  }

  my ($line, $surplus_arg)
     = Texinfo::Common::simple_arg_text($line_arg);

  if (!defined($line)) {
    # output only one error message.  As a consequence, this error
    # cannot actually happen as all cases with line undef also have
    # surplus_arg.
    if (!$surplus_arg) {
      _line_error($self, sprintf(__("bad argument to \@%s"),
         $command), $source_info);
    }
  } elsif ($line eq '') {
    _command_error($self, $line_command,
               __("\@%s missing argument"), $command);
  }

  if ($surplus_arg) {
    _line_error($self, sprintf(__("superfluous argument to \@%s"),
                $command), $source_info);
  }

  return if (!defined($line) or $line eq '');

  if ($command eq 'alias') {
    # REMACRO
    if ($self->{'conf'}->{'NO_USER_COMMANDS'}) {
      # do nothing
    } elsif ($line =~ s/^([[:alnum:]][[:alnum:]-]*)(\s*=\s*)([[:alnum:]][[:alnum:]-]*)$//) {
      my $new_command = $1;
      my $existing_command = $3;
      $args = [$1, $3];
      if (exists($block_commands{$existing_command})) {
        _line_warn($self, sprintf(
                           __("environment command %s as argument to \@alias"),
                           $existing_command), $source_info);
      }

      if (exists($self->{'aliases'}->{$existing_command})) {
        if ($self->{'aliases'}->{$existing_command} ne $new_command) {
          $existing_command = $self->{'aliases'}->{$existing_command};
        } else {
          _line_warn($self, sprintf(
                __("recursive alias definition of %s through %s ignored"),
                      $new_command, $existing_command), $source_info);
        }
      }
      $self->{'aliases'}->{$new_command} = $existing_command;
      # FIXME warn replaced macro/definfoenclose..., like for macro/macro?
      # could be cleaner to unset macro and definfoenclosed, but
      # not needed in practice as alias are substituted the earliest.
    } else {
      _line_error($self, sprintf(
                          __("bad argument to \@%s"), $command), $source_info);
    }

  } elsif ($command eq 'definfoenclose') {
    # REMACRO
    if ($self->{'conf'}->{'NO_USER_COMMANDS'}) {
      # do nothing
    # NOTE Non-ascii space is considered as argument here
    } elsif ($line =~ s/^([[:alnum:]][[:alnum:]\-]*)\s*,\s*([^\s,]*)\s*,\s*([^\s,]*)$//) {
      $args = [$1, $2, $3 ];
      my ($cmd_name, $begin, $end) = ($1, $2, $3);
      if ($all_commands{$cmd_name}
          and (!$brace_commands{$cmd_name}
               or ($brace_commands{$cmd_name} ne 'style_code'
                   and $brace_commands{$cmd_name} ne 'style_no_code'
                   and $brace_commands{$cmd_name} ne 'style_other'))) {
        _line_error($self, sprintf(
                    __("cannot redefine with \@definfoenclose: %s"),
                                   $cmd_name), $source_info);
      } else {
        $self->{'definfoenclose'}->{$cmd_name} = [ $begin, $end ];
        print STDERR "DEFINFOENCLOSE \@$cmd_name: $begin, $end\n"
               if ($self->{'conf'}->{'DEBUG'});
        # FIXME warn replaced alias/macro/..., like for macro/macro?
        delete $self->{'macros'}->{$cmd_name};
        delete $self->{'aliases'}->{$cmd_name};
        # unset @def*index effect
        delete $self->{'line_commands'}->{$cmd_name};
        delete $self->{'no_paragraph_commands'}->{$cmd_name};
        delete $self->{'basic_inline_commands'}->{$cmd_name};
        delete $self->{'index_entry_commands'}->{$cmd_name};
        delete $self->{'command_index'}->{$cmd_name};
        # consistent with XS parser, value not actually used anywhere.
        $self->{'brace_commands'}->{$cmd_name} = 'style_other';
        # this allows to obtain the same result as the XS parser which checks
        # dynamically the brace_commands type
        $self->{'valid_nestings'}->{$cmd_name} = \%in_full_text_commands;
        # note that a built-in command previously in a hash classifying the
        # @-command otherwise will remain there, possibly having specific effects.
      }
    } else {
      _line_error($self, sprintf(__("bad argument to \@definfoenclose")),
                         $source_info);
    }
  } elsif ($command eq 'columnfractions') {
    my @possible_fractions = split (/\s+/, $line);
    if (!@possible_fractions) {
      _line_error($self, __("empty \@columnfractions"),
                         $source_info);
    } else {
      foreach my $fraction (@possible_fractions) {
        if ($fraction =~ /^\d*\.\d+$|^\d+\.?$/) {
          push @$args, $fraction;
        } else {
          _line_error($self, sprintf(
                              __("column fraction not a number: %s"),
                              $fraction), $source_info);
        }
      }
    }
  } elsif ($command eq 'sp') {
    if ($line =~ /^(\d+)$/) {
      $args = [$1];
    } else {
      _line_error($self, sprintf(__("\@sp arg must be numeric, not `%s'"),
                                 $line), $source_info);
    }
  } elsif ($command eq 'defindex' || $command eq 'defcodeindex') {
    # REMACRO
    if ($self->{'conf'}->{'NO_USER_COMMANDS'}
        or $self->{'conf'}->{'NO_INDEX'}) {
      # do nothing
    } elsif ($line =~ /^([[:alnum:]][[:alnum:]\-]*)$/) {
      my $name = $1;
      if ($forbidden_index_name{$name}) {
        _line_error($self, sprintf(
                             __("reserved index name %s"), $name), $source_info);
      } else {
        my $document = $self->{'document'};
        my $in_code = 0;
        $in_code = 1 if ($command eq 'defcodeindex');
        $args = [$name];
        if (!exists($document->{'indices'}->{$name})) {
          $document->{'indices'}->{$name} = {'in_code' => $in_code};
        }
        if (!exists($document->{'indices'}->{$name}->{'name'})) {
          $document->{'indices'}->{$name}->{'name'} = $name;
        }
        my $index_cmdname = $name.'index';
        # FIXME warn replaced alias/macro/..., like for macro/macro?
        delete $self->{'macros'}->{$index_cmdname};
        delete $self->{'aliases'}->{$index_cmdname};
        # unset definfoenclose effect
        delete $self->{'definfoenclose'}->{$index_cmdname};
        delete $self->{'brace_commands'}->{$index_cmdname};
        delete $self->{'valid_nestings'}->{$index_cmdname};
        $self->{'line_commands'}->{$index_cmdname} = 'line';
        $self->{'no_paragraph_commands'}->{$index_cmdname} = 1;
        $self->{'basic_inline_commands'}->{$index_cmdname} = 1;
        $self->{'index_entry_commands'}->{$index_cmdname} = $name;
        $self->{'command_index'}->{$index_cmdname} = $name;
      }
    } else {
      _line_error($self, sprintf(
                __("bad argument to \@%s: %s"), $command, $line), $source_info);
    }
  } elsif ($command eq 'synindex' || $command eq 'syncodeindex') {
    # REMACRO
    if ($line =~ /^([[:alnum:]][[:alnum:]\-]*)\s+([[:alnum:]][[:alnum:]\-]*)$/) {
      if ($self->{'conf'}->{'NO_INDEX'}) {
        # do nothing
      } else {
        my $document = $self->{'document'};
        my $index_name_from = $1;
        my $index_name_to = $2;
        my $index_from = $document->{'indices'}->{$index_name_from};
        my $index_to = $document->{'indices'}->{$index_name_to};
        _line_error($self, sprintf(__("unknown source index in \@%s: %s"),
                                   $command, $index_name_from), $source_info)
          unless (defined($index_from));
        _line_error($self, sprintf(__("unknown destination index in \@%s: %s"),
                                   $command, $index_name_to), $source_info)
          unless (defined($index_to));
        if (defined($index_from) and defined($index_to)) {
          my $current_to
               = Texinfo::Common::ultimate_index($document->{'indices'},
                                                         $index_to);
          # find the merged indices recursively avoiding loops
          if ($current_to->{'name'} ne $index_name_from) {
            my $in_code = 0;
            $in_code = 1 if ($command eq 'syncodeindex');
            $index_from->{'in_code'} = $in_code;
            $index_from->{'merged_in'} = $current_to->{'name'};
            $args = [$index_name_from, $index_name_to];
          } else {
            _line_warn($self, sprintf(__(
                           "\@%s leads to a merging of %s in itself, ignoring"),
                               $command, $index_name_from), $source_info);
          }
        }
      }
    } else {
      _line_error($self, sprintf(__("bad argument to \@%s: %s"),
                                $command, $line), $source_info);
    }
  } elsif ($command eq 'printindex') {
    if ($self->{'conf'}->{'NO_INDEX'}) {
      # do nothing
    # REMACRO
    } elsif ($line =~ /^([[:alnum:]][[:alnum:]\-]*)$/) {
      my $document = $self->{'document'};
      my $name = $1;
      if (!exists($document->{'indices'}->{$name})) {
        _line_error($self, sprintf(__("unknown index `%s' in \@printindex"),
                                    $name), $source_info);
      } else {
        my $idx = $document->{'indices'}->{$name};
        if (exists($idx->{'merged_in'})) {
          my $ultimate_idx
            = Texinfo::Common::ultimate_index($document->{'indices'}, $idx);
          _line_warn($self, sprintf(__(
                       "printing an index `%s' merged in another one, `%s'"),
                                   $name, $ultimate_idx->{'name'}),
                           $source_info);
        }
        if (!exists($self->{'current_node'})
            and !exists($self->{'current_section'})
            and !scalar(@{$self->{'nesting_context'}->{'regions_stack'}})) {
          _line_warn($self, sprintf(__(
                     "printindex before document beginning: \@printindex %s"),
                                    $name), $source_info);
        }
        $args = [$name];
      }
    } else {
      _line_error($self, sprintf(
               __("bad argument to \@%s: %s"), $command, $line), $source_info);
    }
  } elsif ($command eq 'fonttextsize') {
    if ($line eq '10' or $line eq '11') {
      $args = [$line];
    } else {
      _line_error($self, sprintf(__(
                        "Only \@fonttextsize 10 or 11 is supported, not `%s'"),
                                 $line), $source_info);
    }
  } elsif ($command eq 'footnotestyle') {
    if ($line eq 'separate' or $line eq 'end') {
      $args = [$line];
    } else {
      _line_error($self, sprintf(__(
                   "\@footnotestyle arg must be `separate' or `end', not `%s'"),
                                 $line), $source_info);
    }
  } elsif ($command eq 'setchapternewpage') {
    if ($line eq 'on' or $line eq 'off' or $line eq 'odd') {
      $args = [$line];
    } else {
      _line_error($self, sprintf(__(
              "\@setchapternewpage arg must be `on', `off' or `odd', not `%s'"),
                                 $line), $source_info);
    }
  } elsif ($command eq 'need') { # only a warning
    if (($line =~ /^(\d+(\.\d*)?)$/) or
             ($line =~ /^(\.\d+)$/)) {
      $args = [$1];
    } else {
      _line_error($self, sprintf(__("bad argument to \@need: %s"),
                                 $line), $source_info);
    }
  } elsif ($command eq 'paragraphindent') {
    if ($line =~ /^([\w\-]+)$/) {
      my $value = $1;
      if ($value =~ /^(\d+)$/ or $value eq 'none' or $value eq 'asis'
          or $value eq '-2') {
        $args = [$1];
      } else {
        _line_error($self, sprintf(__(
           "\@paragraphindent arg must be numeric/`none'/`asis', not `%s'"),
                                             $value), $source_info);
      }
    } else {
      _line_error($self, sprintf(__(
             "\@paragraphindent arg must be numeric/`none'/`asis', not `%s'"),
                                           $line), $source_info);
    }
  } elsif ($command eq 'firstparagraphindent') {
    if ($line eq 'none' or $line eq 'insert') {
      $args = [$line];
    } else {
      _line_error($self, sprintf(__(
         "\@firstparagraphindent arg must be `none' or `insert', not `%s'"),
                                           $line), $source_info);
    }
  } elsif ($command eq 'exampleindent') {
    if ($line =~ /^(\d+)$/) {
      $args = [$1];
    } elsif ($line =~ /^(asis)$/) {
      $args = [$1];
    } else {
      _line_error($self, sprintf(__(
           "\@exampleindent arg must be numeric/`asis', not `%s'"),
                                         $line), $source_info);
    }
  } elsif ($command eq 'frenchspacing'
           or $command eq 'xrefautomaticsectiontitle'
           or $command eq 'codequoteundirected'
           or $command eq 'codequotebacktick'
           or $command eq 'deftypefnnewline'
           or $command eq 'microtype') {
    if ($line eq 'on' or $line eq 'off') {
      $args = [$line];
    } else {
      _line_error($self, sprintf(__("expected \@%s on or off, not `%s'"),
                                         $command, $line), $source_info);
    }
  } elsif ($command eq 'kbdinputstyle') {
    if ($line eq 'code' or $line eq 'example' or $line eq 'distinct') {
      $self->{'kbdinputstyle'} = $line;
      $args = [$line];
    } else {
      _line_error($self, sprintf(__(
      "\@kbdinputstyle arg must be `code'/`example'/`distinct', not `%s'"),
                                           $line), $source_info);
    }
  } elsif ($command eq 'allowcodebreaks') {
    if ($line eq 'true' or $line eq 'false') {
      $args = [$line];
    } else {
      _line_error($self, sprintf(__(
               "\@allowcodebreaks arg must be `true' or `false', not `%s'"),
                                           $line), $source_info);
    }
  } elsif ($command eq 'urefbreakstyle') {
    if ($line eq 'after' or $line eq 'before' or $line eq 'none') {
      $args = [$line];
    } else {
      _line_error($self, sprintf(__(
         "\@urefbreakstyle arg must be `after'/`before'/`none', not `%s'"),
                                           $line), $source_info);
    }
  } elsif ($command eq 'headings') {
    if ($line eq 'off' or $line eq 'on' or $line eq 'single'
       or $line eq 'double' or  $line eq 'singleafter' or $line eq 'doubleafter') {
      $args = [$line];
    } else {
      _line_error($self, sprintf(__("bad argument to \@%s: %s"),
                                 $command, $line), $source_info);
    }
  } elsif (grep {$_ eq $command} ('everyheadingmarks', 'everyfootingmarks',
                                  'evenheadingmarks', 'oddheadingmarks',
                                  'evenfootingmarks', 'oddfootingmarks')) {
    if ($line eq 'top' or $line eq 'bottom') {
      $args = [$line];
    } else {
      _line_error($self, sprintf(__(
                      "\@%s arg must be `top' or `bottom', not `%s'"),
                                $command, $line), $source_info);
    }
  }
  return $args;
}

1;
