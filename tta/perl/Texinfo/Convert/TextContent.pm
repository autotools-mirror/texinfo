# TextContent.pm: return the text contents stripped of commands
#
# Copyright 2012-2026 Free Software Foundation, Inc.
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

package Texinfo::Convert::TextContent;

use 5.006;
use strict;
use warnings;

# To check if there is no erroneous autovivification
#no autovivification qw(fetch delete exists store strict);

use Carp qw(confess cluck);

use Texinfo::Commands;
use Texinfo::CommandsValues;
use Texinfo::Convert::Utils;
use Texinfo::Convert::Text;
use Texinfo::Convert::Converter;

our @ISA = qw(Texinfo::Convert::Converter);

our $VERSION = '7.3dev';


my %ignored_brace_commands;
# Handle better @errormsg?
foreach my $ignored_brace_command ('hyphenation', 'errormsg') {
  $ignored_brace_commands{$ignored_brace_command} = 1;
}
my %ignored_block_commands;
foreach my $ignored_command (
  'html', 'tex', 'xml', 'docbook', 'latex', 'ignore', 'macro', 'rmacro',
  'linemacro') {
  $ignored_block_commands{$ignored_command} = 1;
}

my %ignored_types;

foreach my $type (
            'spaces_before_paragraph',
            'space_after_cmd_before_arg',
            'ignorable_leading_space',
            'ignorable_space_after',
            'ignorable_delimiter',
    ) {
  $ignored_types{$type} = 1;
}

foreach my $type (
            'after_end',
            'before_beginning',
            'index_entry_command',
            ) {
  $ignored_types{$type} = 1;
}

my %defaults = (
  # Customization option variables
  'FORMAT_MENU'          => 'menu',
  # different from the default, which is undef
  'OUTFILE'              => '-',
);

sub converter_defaults($;$) {
  return \%defaults;
}

my %formatted_line_commands = %Texinfo::Commands::formatted_line_commands;
foreach my $def_command (keys(%Texinfo::Commands::def_commands)) {
  if ($Texinfo::Commands::line_commands{$def_command}) {
    $formatted_line_commands{$def_command} = 1;
  }
}

sub converter_initialize($) {
  my $self = shift;

  %{$self->{'formatted_line_commands'}}
    = %formatted_line_commands;
  if ($self->get_conf('TEXTCONTENT_COMMENT')) {
    $self->{'formatted_line_commands'}->{'c'} = 1;
    $self->{'formatted_line_commands'}->{'comment'} = 1;
  }
}

sub output($$) {
  my ($self, $document) = @_;

  return $self->output_tree($document);
}

sub convert_tree($$) {
  my ($self, $root) = @_;

  return $self->_convert($root);
}

sub convert($$) {
  my ($self, $document) = @_;

  my $root = $document->tree();

  return $self->_convert($root);
}

sub _item_line_parent($) {
  my $current = shift;

  if ($current->{'type'} eq 'before_item' and exists($current->{'parent'})) {
    $current = $current->{'parent'};
  }
  return $current if (exists($current->{'cmdname'})
    and exists($Texinfo::Commands::block_commands{$current->{'cmdname'}})
    and $Texinfo::Commands::block_commands{$current->{'cmdname'}} eq 'item_line');
  return undef;
}

# also in ParserNonXS.pm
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

sub _convert($$);

sub _convert($$) {
  my ($self, $element) = @_;

  # determine name used to check command properties
  my $data_cmdname;
  if (exists($element->{'cmdname'})) {
    if ($element->{'cmdname'} eq 'item'
        and _item_line_parent($element)) {
      $data_cmdname = 'item_LINE';
    } else {
      $data_cmdname = $element->{'cmdname'};
    }
  }

  return ''
   if (exists($ignored_types{$element->{'type'}})
          or ($element->{'type'} eq 'arguments_line'
              and exists($Texinfo::Commands::blockitem_commands{
                                $element->{'parent'}->{'cmdname'}}))
          or (exists($element->{'cmdname'})
             and (exists($ignored_brace_commands{$element->{'cmdname'}})
                 or (exists($ignored_block_commands{$element->{'cmdname'}})
                     and !(exists($self->{'expanded_formats'})
                           and $self->{'expanded_formats'}->{$element->{'cmdname'}}))
                 or ($element->{'cmdname'} eq 'menu'
                     and $self->get_conf('FORMAT_MENU') eq 'nomenu')
             # here ignore most of the line commands
                 or (exists($Texinfo::Commands::line_commands{
                                          $element->{'cmdname'}})
                     and !exists(
                      $self->{'formatted_line_commands'}->{$data_cmdname})))));
  if (exists($element->{'text'})) {
    return $element->{'text'};
  }

  if (exists($element->{'cmdname'})) {
    if (exists($Texinfo::CommandsValues::nobrace_symbol_text{
                                                    $element->{'cmdname'}})) {
      return $Texinfo::CommandsValues::nobrace_symbol_text{
                                                        $element->{'cmdname'}};
    } elsif ($element->{'cmdname'} eq 'today') {
      if ($self->get_conf('TEST')) {
        return 'a sunny day';
      }
      my($sec, $min, $hour, $mday, $mon, $year, $wday, $yday, $isdst)
        = localtime(time);
      $year += ($year < 70) ? 2000 : 1900;
      return "$Texinfo::Convert::Utils::month_name[$mon] $mday, $year";
    } elsif (defined($Texinfo::CommandsValues::text_brace_no_arg_commands{
                                                      $element->{'cmdname'}})) {
      return Texinfo::Convert::Text::brace_no_arg_command($element, undef);
    } elsif (exists($Texinfo::Commands::brace_commands{$element->{'cmdname'}})
             and $Texinfo::Commands::brace_commands{$element->{'cmdname'}}
                      eq 'accent') {
      my $result = Texinfo::Convert::Text::text_accents($element,
                  $self->{'convert_text_options'}->{'enabled_encoding'});
      return $result;
    }
  }
  my $result = '';
  if (exists($element->{'contents'})) {
    my $contents_nr = scalar(@{$element->{'contents'}});

    my $start = 0;
    if ($start < $contents_nr and exists($element->{'cmdname'})
        and exists($Texinfo::Commands::brace_commands{$element->{'cmdname'}})
        and $Texinfo::Commands::brace_commands{$element->{'cmdname'}} eq 'inline') {
      if (exists($Texinfo::Commands::inline_format_commands{$element->{'cmdname'}})) {
        $start++ if ($element->{'contents'}->[0]->{'type'}
                                           eq 'space_after_cmd_before_arg');
        my $format;
        my $format_arg = $element->{'contents'}->[$start];
        if (exists($format_arg->{'contents'})) {
          foreach my $content (@{$format_arg->{'contents'}}) {
            if ($content->{'type'} ne 'ignorable_leading_space'
                and exists($content->{'text'})) {
              $format = $content->{'text'};
              last;
            }
          }
        }
        # past first argument
        $start++;
        if (defined($format)
            and $self->{'expanded_formats'}->{$format}) {
          if ($element->{'cmdname'} eq 'inlinefmtifelse'
              and $contents_nr > $start+1) {
            # expand only the second arg
            $contents_nr = $start+1;
          }
        } else {# should be correct both for inlinefmtifelse (third arg)
                # and other commands (past contents_nr => ignored)
          $start++;
        }
      } elsif (!exists($element->{'extra'})
               or ! $element->{'extra'}->{'inline_index'}) {
        $start++;
      }
    }
    for (my $i = $start; $i < $contents_nr; $i++) {
      my $content = $element->{'contents'}->[$i];
      $result .= _convert($self, $content);
      if ($content->{'type'} eq 'argument' and $result =~ /\S/) {
        my $command = _argument_command($content);
        my $cmdname = $command->{'cmdname'};
        if (exists($Texinfo::Commands::block_commands{$cmdname})
            or exists($Texinfo::Commands::line_commands{$cmdname})
            or $cmdname eq 'item'
            or $command->{'type'} eq 'index_entry_command') {
          my ($end_spaces, $end_line, $end_comment)
           = $self->comment_end_line_end_space($content);
          $result .= $end_spaces . $end_line;
          if (defined($end_comment)
              and !exists($self->{'formatted_line_commands'}->{
                                         $end_comment->{'cmdname'}})) {
            $result .= "\n";
          }
        }
      }
    }
  }

  return $result;
}

1;
