# Translations.pm: translate strings in output.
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
#
# ALTIMP C/main/translations.c

# This code is used for output documents strings translations, not for
# error messages translations.

package Texinfo::Translations;

use 5.006;
use strict;
use warnings;

# To check if there is no erroneous autovivification
#no autovivification qw(fetch delete exists store strict);

use Encode;
use POSIX qw(setlocale LC_ALL LC_MESSAGES);
use Carp qw(cluck confess);

use Locale::Messages;

use Storable qw(dclone);

use Texinfo::Configure;

use Texinfo::XSLoader;

use Texinfo::Documentlanguages;

use Texinfo::TreeElement;

# for __() analyze_documentlanguage_argument
use Texinfo::Common;

use Texinfo::Convert::Unicode;

# to load a parser
use Texinfo::Parser;

use Texinfo::ManipulateTree;

our $VERSION = '7.3dev';

BEGIN {
  my $shared_library_name = "TranslationsXS";
  # Currently there are is no real overriding in XS, the following comment is
  # more for the cases of some being added in the future, as it was in the
  # past.  In the mean time, no need to load strings through XS if they are not
  # used.
  ## We want the Perl setup_output_strings function implementation to be
  ## called if use_libintl_perl_in_xs.  Also avoids the complication of going
  ## through XS and then back to Perl through a call of Perl function
  ## from C.
  if ($Texinfo::Configure::use_libintl_perl_in_xs eq 'yes'
      # Before Perl 5.38.0 getenv/setenv and similar cannot be reliably used in
      # XS and could lead to memory corruption, depending on the platform.
      # (also determined in configure).
      or $] < 5.038
     ) {
    undef $shared_library_name;
  }
  Texinfo::XSLoader::init (
    "Texinfo::Translations",
    "Texinfo::TranslationsNonXS",
    $shared_library_name,
    undef,
    ['texinfo', 'texinfoxs'],
  );
}

# we want a reliable way to switch locale for the document
# strings translations so we don't use the system gettext.
Locale::Messages->select_package ('gettext_pp');

# i18n

my $messages_textdomain = 'texinfo';
our $strings_textdomain = 'texinfo_document';

# TODO remove second argument?  In that case remove the equivalent in
# C code too.  Right now, it is not possible to actually set a
# different domain, but it could theoretically be useful if users
# want to use their domain.  In that case, it should be settable
# simultaneously in Perl and C.
# Check if it could be useful for SWIG interface, maybe?
sub setup_output_strings($;$) {
  my ($localesdir, $in_strings_textdomain) = @_;

  _XS_setup_output_strings($localesdir, $in_strings_textdomain);

  if (defined($in_strings_textdomain)) {
    $Texinfo::Translations::strings_textdomain = $in_strings_textdomain;
  }
  if (defined($localesdir)) {
    Locale::Messages::bindtextdomain(
       $Texinfo::Translations::strings_textdomain, $localesdir);
  } else {
    warn 'WARNING: string textdomain directory undefined'."\n";
  }
}

# libintl converts between encodings but doesn't decode them into the
# perl internal format.
sub _decode_i18n_string($$) {
  my ($string, $encoding) = @_;

  #if (!defined($encoding)) {
  #  confess("_decode_i18n_string $string undef encoding\n");
  #}
  return Encode::decode($encoding, $string);
}

my $working_locale;

my $no_local_found_error_output;

# Unused
sub _switch_messages_locale() {
  my $locale;

  if (defined($working_locale)) {
    $locale = POSIX::setlocale(LC_MESSAGES, $working_locale);
  }
  if (!defined($locale)) {
    $locale = POSIX::setlocale(LC_MESSAGES, "en_US.UTF-8");
  }
  if (!defined($locale)) {
    $locale = POSIX::setlocale(LC_MESSAGES, "en_US")
  }
  # try the output of 'locale -a' (but only once)
  our $locale_command;
  if (!defined($locale) and !defined($locale_command)) {
    # we ignore the errors as we have a more general warning message below
    # and we are not really interested by locale errors
    $locale_command = "locale -a 2>/dev/null";
    my @local_command_locales = split("\n", `$locale_command`);
    if ($? == 0) {
      foreach my $try (@local_command_locales) {
        # Exclude "C", "C.UTF-8" (or similar) and "POSIX"
        next if $try eq 'C' or $try eq 'POSIX' or $try =~ /^C\./;
        $locale = POSIX::setlocale(LC_MESSAGES, $try);
        last if (defined($locale));
      }
    }
  }
  if (defined($locale)) {
    # NOTE according to perllocale on the setlocal return value:
    #  "on some platforms the string is opaque, not something that most
    #   people would be able to decipher as to what locale it means"
    # Therefore, the following comparisons may not be useful on those
    # platforms.
    if ($locale ne 'C' and $locale ne 'POSIX' and $locale !~ /^C\./) {
      $working_locale = $locale;
    } elsif (!defined($working_locale)) {
      # There is no access to converter/document/... so the warning
      # is unconditionally output here and now.  This may be
      # annoying if the user cannot fix the issue, but let's wait for
      # actual cases
      warn
  __("Cannot switch to a locale compatible with document strings translations")."\n";
      $working_locale = $locale;
    }
  } else {
    if (!$no_local_found_error_output) {
      warn
    __("Cannot find a locale compatible with document strings translations")."\n";
      $no_local_found_error_output = 1;
    }
  }
}

# TODO document?
# called from C/main/call_perl_function.c
sub translate_string($$;$) {
  my ($string, $language_env, $translation_context) = @_;

  my ($saved_LC_MESSAGES, $saved_LANGUAGE);

  # we switch to gettext_dumb to use a gettext implementation that
  # does not use the current locale information at all.
  Locale::Messages->select_package('gettext_dumb');
  $saved_LANGUAGE = $ENV{'LANGUAGE'};

  Locale::Messages::textdomain($strings_textdomain);

  Locale::Messages::bind_textdomain_codeset($strings_textdomain, 'UTF-8');
  Locale::Messages::bind_textdomain_filter($strings_textdomain,
                          \&_decode_i18n_string, 'UTF-8');
  # Previously we used the encoding used for input or output to be converted
  # to and then decoded to the perl internal encoding.  But it should be safer
  # to use UTF-8 as we cannot know in advance if the encoding actually used
  # is compatible with the specified encoding, while it should be compatible
  # with UTF-8.  If there are actually characters that cannot be encoded in the
  # output encoding issues will still show up when encoding to output, though.
  # Should be more similar with code used in XS modules, too.
  # As a side note, the best could have been to directly decode using the
  # charset used in the po/gmo files, but it does not seems to be available.

  Locale::Messages::nl_putenv("LANGUAGE=$language_env");

  my $translated_string;
  if (defined($translation_context)) {
    $translated_string = Locale::Messages::pgettext($translation_context,
                                                     $string);
  } else {
    $translated_string = Locale::Messages::gettext($string);
  }

  #print STDERR "TRANSLATED($language_env): '$string' (".
  #           (defined($translation_context) ? $translation_context : '(null)')
  #           .") '$translated_string'\n";

  # switch back for error messages translation
  Locale::Messages->select_package('gettext_pp');

  Locale::Messages::textdomain($messages_textdomain);

  if (!defined($saved_LANGUAGE)) {
    delete ($ENV{'LANGUAGE'});
  } else {
    $ENV{'LANGUAGE'} = $saved_LANGUAGE;
  }

  return $translated_string;
}

# TODO document?
sub get_lang_info_xpg_locale($) {
  my $lang_info = shift;

  return '' if (!defined($lang_info) or !exists($lang_info->{'lang'}));
  my $xpg_locale = $lang_info->{'lang'};
  if (exists($lang_info->{'region'})) {
    $xpg_locale .= '_'.$lang_info->{'region'};
  }
  if (exists($lang_info->{'script'})
      and exists($Texinfo::Documentlanguages::documentscript_XPG_script{
                                                $lang_info->{'script'}})) {
    $xpg_locale .=
      '@'.$Texinfo::Documentlanguages::documentscript_XPG_script{
                                                $lang_info->{'script'}};
  } elsif (exists($lang_info->{'variants'})) {
    $xpg_locale .= '@'.$lang_info->{'variants'}->[0];
  }
  return $xpg_locale;
}

sub _lang_info_bcp47_locale($) {
  my $lang_info = shift;

  return "" if (!exists($lang_info->{'lang'}));

  my $bcp47_locale = $lang_info->{'lang'};
  if (exists($lang_info->{'script'})) {
    $bcp47_locale .= '-'.$lang_info->{'script'};
  }
  if (exists($lang_info->{'region'})) {
    $bcp47_locale .= '-'.$lang_info->{'region'};
  }
  if (exists($lang_info->{'variants'})) {
    $bcp47_locale .= '-'.join('-', @{$lang_info->{'variants'}});
  }
  return $bcp47_locale;
}

sub _init_lang_translation($) {
  my $lang_info = shift;

  my $language_env;
  if (exists($lang_info->{'lang'})) {
    my $xpg_locale = get_lang_info_xpg_locale($lang_info);
    if ($xpg_locale ne $lang_info->{'lang'}) {
  # NOTE gettext should already try the main language if it follows the
  # optional logic proposed in POSIX gettext description.  We nevertheless
  # add the main language if the gettext implementation does not or does
  # not get the main language.
      $language_env = "${xpg_locale}:$lang_info->{'lang'}";
    } else {
      $language_env = $lang_info->{'lang'};
    }
  } else {
    $language_env = "";
  }

  return [$lang_info, $language_env, {}];
}

sub _set_lang_info_translation($$) {
  my ($translations_cache, $lang_info) = @_;

  my $bcp47_locale = _lang_info_bcp47_locale($lang_info);
  $lang_info->{'bcp47_locale'} = $bcp47_locale;

  if (exists($translations_cache->{$bcp47_locale})) {
    return $translations_cache->{$bcp47_locale};
  }

  my $new_lang_translations = _init_lang_translation($lang_info);
  $translations_cache->{$bcp47_locale} = $new_lang_translations;

  return $new_lang_translations;
}

sub new_element_language_translation($$) {
  my ($translations_cache, $element) = @_;

  my $documentlanguage = $element->{'extra'}->{'documentlanguage'};

  if (!defined($documentlanguage)) {
    return undef;
  }

  my ($lang_code, $region_code)
    = Texinfo::Common::analyze_documentlanguage_argument($documentlanguage);

  return undef if (!defined($lang_code));

  my %lang_info = ('lang' => $lang_code);
  $lang_info{'region'} = $region_code if (defined($region_code));

  my $documentscript = $element->{'extra'}->{'documentscript'};
  my $language_variants
    = $element->{'extra'}->{'documentlanguagevariant'};

  if (defined($documentscript)) {
    my ($valid_script, $script)
      = Texinfo::Common::analyze_documentscript_argument($documentscript);
    # script should be well-formatted, otherwise it would not have been
    # collected.  We account for the possibility of a malformed documentscript
    # unexpectedly passed.
    $lang_info{'script'} = $script if (defined($script) and $script ne '');
  }

  if (defined($language_variants)) {
    $lang_info{'variants'} = [@$language_variants];
  }

  return _set_lang_info_translation($translations_cache, \%lang_info);
}

# TODO document?
# Do nothing if $DOCUMENTLANGUAGE is undef.
#
# resets script and language variants.
sub set_translations_documentlanguage($$$) {
  my ($translations_cache, $documentlanguage, $current_lang_translations) = @_;

  my %lang_info;

  my ($lang_code, $region_code)
    = Texinfo::Common::analyze_documentlanguage_argument($documentlanguage);

  return $current_lang_translations if (!defined($lang_code));

  $lang_info{'lang'} = $lang_code;
  if (defined($region_code)) {
    $lang_info{'region'} = $region_code;
  }

  return _set_lang_info_translation($translations_cache, \%lang_info);
}

# TODO document?
sub set_translations_documentscript($$$) {
  my ($translations_cache, $documentscript, $current_lang_translations) = @_;

  my %lang_info;

  my ($valid_script, $script)
    = Texinfo::Common::analyze_documentscript_argument($documentscript);

  return $current_lang_translations if (!defined($script));

  if (defined($current_lang_translations)) {
    # copy lang info
    my $current_lang_info = $current_lang_translations->[0];
    %lang_info = %$current_lang_info;
  }

  if ($script eq "") {
    delete $lang_info{'script'};
  } else {
    $lang_info{'script'} = $script;
  }

  return _set_lang_info_translation($translations_cache, \%lang_info);
}

# TODO document?
sub set_translations_documentlanguagevariant($$$) {
  my ($translations_cache, $documentlanguagevariant,
      $current_lang_translations) = @_;

  my %lang_info;

  return $current_lang_translations if (!defined($documentlanguagevariant));

  if (defined($current_lang_translations)) {
    my $current_lang_info = $current_lang_translations->[0];
    # copy lang info
    %lang_info = %$current_lang_info;
  }

  if (scalar(@$documentlanguagevariant) == 0) {
    delete $lang_info{'variants'};
  } else {
    $lang_info{'variants'} = [@$documentlanguagevariant];
  }

  return _set_lang_info_translation($translations_cache, \%lang_info);
}

# The aim of this function is to redo the succession of language related
# commands set in the preamble, starting from the situation before manual
# conversion.  This is needed because some command reset other commands.
# SET_DOCUMENTLANGUAGE and SET_DOCUMENTSCRIPT are used to set initial values.
# Commands in LANGUAGE_COMMAND_ELEMENTS array are rerun.
sub set_preamble_language_commands($$$$) {
  my ($language_command_elements, $translations_cache,
      $set_documentlanguage, $set_documentscript) = @_;

  my $lang_translations;

  if (defined($set_documentlanguage)) {
    $lang_translations
      = set_translations_documentlanguage($translations_cache,
                                      $set_documentlanguage,
                                      $lang_translations);
  }
  if (defined($set_documentscript)) {
    $lang_translations
      = set_translations_documentscript($translations_cache,
                                      $set_documentscript,
                                      $lang_translations);
  }

  if (defined($language_command_elements)) {
    foreach my $lang_cmd_spec (@$language_command_elements) {
      my ($cmdname, $value) = @$lang_cmd_spec;
      if ($cmdname eq 'documentlanguagevariant') {
        $lang_translations
          = set_translations_documentlanguagevariant($translations_cache,
              $value, $lang_translations);
      } elsif ($cmdname eq 'documentlanguage') {
        $lang_translations
              = set_translations_documentlanguage($translations_cache,
                $value, $lang_translations);
      } else {
        $lang_translations
          = set_translations_documentscript($translations_cache,
             $value, $lang_translations);
      }
    }
  }

  return $lang_translations;
}

# Return an array reference with a translated string.
# The LANG_TRANSLATIONS argument holds the current language information,
# including the string that can be used as gettext lang selection LANGUAGE,
# and possibly an hash that is used to hold translations already done for
# that language information.
# There is no such hash if the language information is passed from C.
# If the language information is undef or the language is an empty string,
# no translation is needed.
sub cache_translate_string($$;$$) {
  my ($string, $lang_translations, $translation_context, $debug_level) = @_;

  #if (!defined($string)) {
  #  confess("cache_translate_string: undef string\n");
  #}

  $debug_level = 0 if (!defined($debug_level));

  my $translations;

  my $translation_context_str;

  if (!defined($lang_translations)) {
    # unknown language, use default translated string and tree cache
    # associated to the empty string.
    $translations
      = $Texinfo::Translations::converters_translation_cache->{''}->[2];
    # the context is not useful in that case.
    $translation_context_str = '';
  } else {
    $translations = $lang_translations->[2];

    if (defined($translation_context)) {
      $translation_context_str = $translation_context;
    } else {
      $translation_context_str = '';
    }
  }

  if (exists($translations->{$translation_context_str})) {
    if (exists($translations->{$translation_context_str}->{$string})) {
      # return cached translation and tree
      if ($debug_level >= 2) {
        my $translated_string
          = $translations->{$translation_context_str}->{$string}->[0];
        if (defined($translated_string)) {
          my $cached_lang = '';
          if (defined($lang_translations)) {
            $cached_lang = $lang_translations->[0]->{'bcp47_locale'};
          }
          print STDERR "CacheT [$cached_lang] hit ".
             "'$string-$translation_context_str' '$translated_string'\n";
        } else {
          print STDERR "CacheT [] hit ".
            "'$string-". (defined($translation_context) ?
                   $translation_context : '')."'\n";
        }
      }
      return $translations->{$translation_context_str}->{$string};
    }
  } else {
    $translations->{$translation_context_str} = {};
  }

  my $strings_cache = $translations->{$translation_context_str};

  # no translation, but still needed to setup caching for the associated
  # tree
  if (!defined($lang_translations)
      or $lang_translations->[0]->{'bcp47_locale'} eq '') {
    if ($debug_level >= 2) {
       print STDERR "CacheT [] new ".
             "'$string-" . (defined($translation_context) ?
                   $translation_context : '')."'\n";
    }
    my $result = [undef];
    $strings_cache->{$string} = $result;
    return $result;
  }

  my $translated_string = translate_string($string, $lang_translations->[1],
                                           $translation_context);

  if ($debug_level >= 2) {
     print STDERR "CacheT [".$lang_translations->[0]->{'bcp47_locale'}."] new ".
             "'$string-$translation_context_str' '$translated_string'\n";
  }
  my $result = [$translated_string];

  $strings_cache->{$string} = $result;

  #print STDERR "_GDT '$string' '$translated_string'\n";
  return $result;
}

# Cache translations in a hash to avoid having to go through the locale
# system rigmarole every time.
# Unknown language is preset.
our $converters_translation_cache = {'' => [{'bcp47_locale' => ''}, '', {}]};

# Get document translation - handle translations of in-document strings.
# Return a parsed Texinfo tree.
# The LANG_TRANSLATIONS argument holds information on the current language
# and associated translated strings.
# NOTE If called from a converter, the language will in general be set from
# document language related @-commands, primarily documentlanguage, when
# encountered.  Before the first @documentlanguage, it could depend on the
# converter.  Some do not set the language before @documentlanguage is
# encountered, some set based on @documentlanguage and other language
# related @-commands from the preamble.
# $REPLACED_SUBSTRINGS associates identifiers that can be present in the
# translation (in braces as is usual in Perl gettext) to Texinfo trees
# that should be inserted where the identifiers appear in the translation.
# $TRANSLATED_STRING_METHOD is optional.  If set, it is called instead of
# cache_translate_string.  This is used for HTML to get user-defined
# translations.
# $TRANSLATED_STRING_METHOD takes $CUSTOMIZATION_INFORMATION as first argument
# in addition to other cache_translate_string arguments.
sub gdt($;$$$$$$) {
  my ($string, $lang_translations, $replaced_substrings,
      $translation_context, $debug_level, $customization_information,
      $translate_string_method) = @_;

  $debug_level = 0 if (!defined($debug_level));

  my $result_tree;
  my $translated_string_tree;
  if (defined($translate_string_method)) {
    $translated_string_tree
           = &$translate_string_method($customization_information,
                                       $string, $lang_translations,
                                       $translation_context);
  } else {
    $translated_string_tree
     = cache_translate_string($string, $lang_translations,
                              $translation_context, $debug_level);
  }

  # No need to convert the string resulting from the translation more
  # than once as we should get the same every time.  The non-substituted
  # tree is therefore cached in $translated_string_tree (as second element).
  if (scalar(@$translated_string_tree) == 1) {
    my $translated_string = $translated_string_tree->[0];
    $translated_string = $string if (!defined($translated_string));

    if ($debug_level >= 2) {
      print STDERR "TreeT convert '$translated_string'\n";
    }

    # is there are $replaced_substrings, the corresponding braced identifiers
    # found in the $translated_string are put in an internal @-command.
    # The $translated_string is parsed into a Texinfo tree.
    my $tree
      = _replace_convert_substrings($translated_string, $replaced_substrings,
                                    $debug_level);
    # Cache the non-substituted tree in translated_string_tree.
    push @$translated_string_tree, $tree;
  } elsif ($debug_level >= 2) {
    print STDERR "TreeT reuse '$string'\n";
  }

  # TODO maybe dclone could be more efficient, but we want to have the same
  # detailed tree as with C, (probably only really useful if TEST is set).
  # Another issue is that dclone doesn't weaken the parent reference.
  #$result_tree = dclone($translated_string_tree->[1]);
  $result_tree
    = Texinfo::ManipulateTree::copy_element_tree($translated_string_tree->[1]);

  if (defined($replaced_substrings)) {
    $result_tree = _substitute_substrings_in_tree($result_tree,
                                                  $replaced_substrings);
  }

  if ($debug_level) {
    my $translated_string = $translated_string_tree->[0];
    $translated_string = $string if (!defined($translated_string));

    print STDERR "RESULT GDT: '$string' '$translated_string' '".
       Texinfo::Convert::Texinfo::convert_to_texinfo($result_tree)."'\n";
  }
  return $result_tree;
}

# Get document translation - handle translations of in-document strings.
# In general for already converted strings that do not need to go through
# a Texinfo tree.
sub gdt_string($;$$$$$$) {
  my ($string, $lang_translations, $replaced_substrings,
      $translation_context, $debug_level,
      $customization_information, $translate_string_method) = @_;

  my $translated_string;
  if (defined($translate_string_method)) {
    $translated_string
           = &$translate_string_method($customization_information,
                                       $string, $lang_translations,
                                       $translation_context);
  } else {
    $translated_string
      = cache_translate_string($string, $lang_translations,
                               $translation_context, $debug_level);
  }

  my $converted_string = $translated_string->[0];
  $converted_string = $string if (!defined($converted_string));
  if (defined($debug_level) and $debug_level >= 2) {
    print STDERR "StringT '$converted_string'\n";
  }
  return _replace_substrings ($converted_string, $replaced_substrings);
}

sub _replace_substrings($;$) {
  my ($translated_string, $replaced_substrings) = @_;

  my $translation_result = $translated_string;

  if (defined($replaced_substrings) and ref($replaced_substrings) ne '') {
    my $re = join '|', map { quotemeta $_ } keys %$replaced_substrings;
    $translation_result
  =~ s/\{($re)\}/defined $replaced_substrings->{$1} ? $replaced_substrings->{$1} : "{$1}"/ge;
  }
  return $translation_result;
}

sub _replace_convert_substrings($;$$) {
  my ($translated_string, $replaced_substrings, $debug_level) = @_;

  my $texinfo_line;

  # we change the substituted brace-enclosed strings to internal
  # values marked by @txiinternalvalue such that their location
  # in the Texinfo tree can be marked.  They are substituted
  # after the parsing in the final tree.
  # Using a special command that is invalid unless a special
  # configuration is set means that there should be no clash
  # with @-commands used in translations.
  if (defined($replaced_substrings) and ref($replaced_substrings) ne '') {
    $texinfo_line = $translated_string;
    my $re = join '|', map { quotemeta $_ } keys %$replaced_substrings;
    $texinfo_line =~ s/\{($re)\}/\@txiinternalvalue\{$1\}/g;
  }

  # accept @txiinternalvalue as a valid Texinfo command, used to mark
  # location in tree of substituted brace enclosed strings.
  my $parser_conf = {'accept_internalvalue' => 1,
           # Ignore index and user-defined commands.
                     'NO_INDEX' => 1,
                     'NO_USER_COMMANDS' => 1,};

  # set parser debug level to one less than $debug_level
  if (defined($debug_level)) {
    my $parser_debug_level = $debug_level;
    if ($parser_debug_level > 0) {
      $parser_debug_level--;
    }
    $parser_conf->{'DEBUG'} = $parser_debug_level;
  }
  my $parser = Texinfo::Parser::parser($parser_conf);


  my $tree;
  # show debug messages if debug > 1 to avoid seeing spurious
  # differences between C and Perl debugging output, as C and
  # Perl do not share translation caches, therefore when translations happen
  # both in C and in Perl there will be more translations than when
  # translation happen only in C or only in Perl
  if (defined($texinfo_line)) {
    if (defined($debug_level) and $debug_level > 1) {
      print STDERR "IN TR PARSER subst '$texinfo_line'\n";
    }
    $tree = $parser->parse_string($texinfo_line, undef, 1);
  } else {
    if (defined($debug_level) and $debug_level > 1) {
      print STDERR "IN TR PARSER '$translated_string'\n";
    }
    $tree = $parser->parse_string($translated_string, undef, 1);
  }
  my $errors = $parser->errors();
  my $errors_count = Texinfo::Report::count_errors($errors);
  # TODO show warnings too?
  if ($errors_count) {
    warn "translation $errors_count error(s)\n";
    warn "translated string: $translated_string\n";
    if (defined($texinfo_line)) {
      warn "Texinfo code: $texinfo_line\n";
    }
    warn "Error messages: \n";
    foreach my $error_message (@$errors) {
      warn $error_message->{'error_line'};
    }
  }

  return $tree;
}

sub _substitute_substrings_in_tree($$);
sub _substitute_element_array($$) {
  my ($array, $replaced_substrings) = @_;

  my $nr = scalar(@$array);

  for (my $idx = 0; $idx < $nr; $idx++) {
    my $element = $array->[$idx];
    if (!exists($element->{'text'})) {
      if (exists($element->{'cmdname'})
          and $element->{'cmdname'} eq 'txiinternalvalue') {
        my $name = $element->{'contents'}->[0]->{'contents'}->[1]->{'text'};
        if (exists($replaced_substrings->{$name})) {
          $array->[$idx] = $replaced_substrings->{$name};
        }
      } else {
        _substitute_substrings_in_tree($element, $replaced_substrings);
      }
    }
  }
}

# Recursively substitute @txiinternalvalue elements in $TREE with
# their values given in $REPLACED_SUBSTRINGS.
sub _substitute_substrings_in_tree($$) {
  my ($tree, $replaced_substrings) = @_;

  if (exists($tree->{'contents'})) {
    _substitute_element_array($tree->{'contents'}, $replaced_substrings);
  }

  return $tree;
}

# Same as gdt but with mandatory translation context, used for marking
# of strings with translation contexts
sub pgdt($$;$$$$$) {
  my ($translation_context, $string,
      $lang_translations, $replaced_substrings, $debug_level,
      $customization_information, $translate_string_method) = @_;

  return gdt($string, $lang_translations, $replaced_substrings,
             $translation_context, $debug_level, $customization_information,
             $translate_string_method);
}



1;

__END__

=head1 NAME

Texinfo::Translations - Translations of output documents strings for Texinfo modules

=head1 SYNOPSIS

  use Texinfo::Translations;

  Texinfo::Translations::setup_output_strings('LocaleData');


  my $lang_translations;

  my $language = $customization->get_conf('documentlanguage');

  if (defined($language)) {
    $lang_translations
     = Texinfo::Translations::set_translations_documentlanguage(
         $Texinfo::Translations::converters_translation_cache,
         $language, undef);
  }


  my $tree_translated
    = Texinfo::Translations::gdt('See {reference} in @cite{{book}}',
                           $lang_translations,
                          {'reference' => $tree_reference,
                           'book'  => {'text' => $book_name}});


=head1 NOTES

The Texinfo Perl module main purpose is to be used in C<texi2any> to convert
Texinfo to other formats.  There is no promise of API stability.

=head1 DESCRIPTION

The C<Texinfo::Translations> module helps with translations
in output documents.

Translation of error messages is not described here, some
elements are in L<Texinfo::Common C<__> and C<__p>|Texinfo::Common/$translated_string = __($msgid)>.

=head1 METHODS

No method is exported.

The C<setup_output_strings> method sets the translation files base directory.
If not called, system defaults are used.

=over

=item setup_output_strings($localesdir, $strings_textdomain)

I<$localesdir> is the directory where translation files are found. The
directory structure and files format should follow the L<conventions expected
for gettext based
internationalization|https://www.gnu.org/software/gettext/manual/html_node/Locating-Catalogs.html>.
The I<$strings_textdomain> is optional, if set, it determines the translation
domain.

=back

=over

=item $lang_translations = new_element_language_translation(\%translations_cache, $element)
X<C<new_element_language_translation>>

Return a I<$lang_translations> based on the language information associated
to the I<$element> Texinfo tree element, or C<undef> if the language is
not found.  Language information is only set for tree elements that have
associated information in English and need to be translated into all output
formats, for example for definition commands alias names such as I<Instance
Variable> for C<@defivar>.

I<$lang_translations> contains information on the language and already
translated strings.  I<\%translations_cache> hash is used to cache the lang
translations (including for an unknown language).  In general,
C<$Texinfo::Translations::converters_translation_cache> is used for the
I<\%translations_cache> argument in order to reuse the translations and languages
information in all the converters.

=back

The C<gdt> and C<pgdt> methods are used to translate strings to be output in
converted documents, and return a Texinfo tree.  The C<gdt_string> is similar
but returns a simple string, for already converted strings.

=over

=item $tree = gdt($string, $lang_translations, $replaced_substrings, $translation_context, $debug_level, $object, $translate_string_method)

=item $string = gdt_string($string, $lang_translations, $replaced_substrings, $translation_context, $debug_level, $object, $translate_string_method)

X<C<gdt>> X<C<gdt_string>>

The I<$string> is a string to be translated.  With C<gdt>
the function returns a Texinfo tree, as the string is interpreted
as Texinfo code after translation.  With C<gdt_string> a string
is returned.

The I<$lang_translations> should be a reference with information on the
language and already translated strings and can be C<undef> if there is no
information on the language I<TODO reference set_translations_* when documented>.

I<$replaced_substrings> is an optional hash reference specifying
some substitution to be done after the translation.  The key of the
I<$replaced_substrings> hash reference identifies what is to be substituted.
In the string to be translated word in brace matching keys of
I<$replaced_substrings> are replaced.
For C<gdt>, the value is a Texinfo tree element that is substituted in the
resulting Texinfo tree. For C<gdt_string>, the value is a string that
is replaced in the resulting string.

The I<$translation_context> is optional.  If not C<undef> this is a translation
context string for I<$string>.  It is the first argument of C<pgettext>
in the C API of Gettext.

I<$debug_level> is an optional debugging level similar to
the C<DEBUG> customization variable.  If set, the debug level minus one is
passed to the Texinfo string parser called in C<gdt>.

For example, in the following call, the string
C<See {reference} in @cite{{book}}> is translated, then
parsed as a Texinfo string, with I<{reference}> substituted by
I<$tree_reference> in the resulting tree, and I<{book}>
replaced by the associated Texinfo tree text element:

  $tree = gdt('See {reference} in @cite{{book}}', $lang_translations,
              {'reference' => $tree_reference,
               'book'  => {'text' => $book_name}});

By default, C<gdt> and C<gdt_string> call C<cache_translate_string> to use a
gettext-like infrastructure to retrieve the translated strings, using the
I<texinfo_document> domain.  You can change the method used to retrieve the
translated strings by providing a I<$translate_string_method> argument.  If not
undef it should be a reference on a function that is called instead of
C<cache_translate_string>.  The I<$object> is passed as first argument of the
I<$translate_string_method>, the other arguments are the same as
L<< C<cache_translate_string>|/$translated_string_tree = cache_translate_string($string, $lang_translations, $translation_context, $debug_level) >>
arguments.

=item $tree = pgdt($translation_context, $string, $lang_translations, $replaced_substrings, $debug_level, $object, $translate_string_method)
X<C<pgdt>>

Same to C<gdt> except that the I<$translation_context> is not optional.
Calls C<gdt>.  This function is useful to mark strings with a
translation context for translation.  This function is similar to pgettext
in the Gettext C API.

=back

By default, in C<gdt>, C<gdt_string> and C<pgdt> a string is translated with
C<cache_translate_string>.  C<cache_translate_string> is not meant to be called
directly but a replacement can be passed to the translation functions.  The
description of C<cache_translate_string> is therefore useful to understand the
interface a user-defined function should use.  It could also be possibly
relevant to call C<cache_translate_string> in a redefined function as a
fallback.

=over

=item $translated_string_tree = cache_translate_string($string, $lang_translations, $translation_context, $debug_level)
X<C<cache_translate_string>>

The I<$string> is a string to be translated.  The I<$lang_translations>
argument should be a reference with information on the
language and already translated strings.

In the current implementation I<$lang_translations> is an array reference.  The
first element of the array is an hash reference containing the
language information (main language, region, script and variants).
The second element is set to a string that can be used as C<LANGUAGE>
environment before calling a function gathering translated strings.
The third element is set to an hash reference holding translations already
done.  A user-defined replacement function could use different data structures
for I<$lang_translations>.

If the language is not set, the input string does not
need to be translated.  The I<$translation_context> is optional.  If not
C<undef> this is a translation context string for I<$string>.  It is the first
argument of C<pgettext> in the C API of Gettext.  The I<$debug_level> debug level
is optional.

C<cache_translate_string> returns an array reference with the translated string
as first element, or undef if the input string should be used as translation.
The second element of the reference array, if present, should be the Texinfo
tree corresponding to the translated string, without the braced arguments
substituted.

C<cache_translate_string> uses a gettext-like infrastructure to retrieve the
translated strings, using the I<texinfo_document> domain.

=back

In converters based on C<Texinfo::Convert::Converter>, an
L<higher level interface|Texinfo::Convert::Converter/Translations in output documents>
should be used for translations that avoids explicit use of
lang translations references

=head1 SEE ALSO

L<GNU gettext utilities manual|https://www.gnu.org/software/gettext/manual/>.
L<Texinfo::Convert::Converter/Translations in output documents>.

=head1 AUTHOR

Patrice Dumas, E<lt>bug-texinfo@gnu.orgE<gt>

=head1 COPYRIGHT AND LICENSE

Copyright 2010- Free Software Foundation, Inc.  See the source file for
all copyright years.

This library is free software; you can redistribute it and/or modify
it under the terms of the GNU General Public License as published by
the Free Software Foundation; either version 3 of the License, or (at
your option) any later version.

=cut
