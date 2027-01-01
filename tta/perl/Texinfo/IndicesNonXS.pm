# Indices.pm: merge and sort indices.  Implementation of functions with
#             an XS interface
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
# ALTIMP XSTexinfo/parser_document/IndicesXS.xs
# ALTIMP C/main/manipulate_indices.c

package Texinfo::Indices;

# See comment at start of HTML.pm
use if $] >= 5.012, feature => 'unicode_strings';

use strict;

# Can be used to check that there is no incorrect autovivfication
#no autovivification qw(fetch delete exists store strict);

use Carp qw(cluck confess);

use Texinfo::Common;

use Texinfo::Convert::Text;

# Only called from converters.  Called directly, not through index sorting
# functions.
# The options setup are typically used in calls to
# index_entry_element_sort_string.
# Has an XS override.
sub setup_index_entry_keys_formatting($) {
  my $customization_information = shift;

  my $text_options;

  my $additional_options = {};

  if (not $customization_information->get_conf('ENABLE_ENCODING')
      or ($customization_information->get_conf('OUTPUT_ENCODING_NAME')
          and lc($customization_information->get_conf('OUTPUT_ENCODING_NAME'))
                  ne 'utf-8')) {
    $additional_options->{'sort_string'} = 1;
  }

  $text_options
    = Texinfo::Convert::Text::copy_options_for_convert_text(
                             $customization_information, $additional_options);
  return $text_options;
}

# Format a sort string for an index entry.  Can also be used on a subentry.
# Could be called internally by index sorting functions.
# Can also be called directly by converters to get a string relevant for sorting
# that could also be output, independently of index sorting functions.
# $DOCUMENT_INFO is only used in XS to retrieve the document and can either be
# a Document or a Converter.
# $DEBUG_LEVEL and $CONVERTER are not used if there is no translation,
# if $PREFER_REFERENCE_ELEMENT is set.
# $CONVERTER is used for translations if set; it is really relevant if
# there are modified translations as in HTML, otherwise the results
# should be the same as with direct call to translation functions
# as the translated strings are the same.
sub index_entry_element_sort_string($$$$;$$$) {
  my ($document_info, $main_entry, $index_entry_element, $options,
      $prefer_reference_element, $converter, $debug_level) = @_;

  my $sort_string;
  if (exists($index_entry_element->{'extra'})
      and exists($index_entry_element->{'extra'}->{'sortas'})) {
    $sort_string = $index_entry_element->{'extra'}->{'sortas'};
  } else {
    my $entry_tree_element;
    if (defined($converter)) {
      $entry_tree_element
        = $converter->converter_index_content_element($index_entry_element,
                                                $prefer_reference_element);
    } else {
      $entry_tree_element
        = element_index_content_element($index_entry_element,
                                   $prefer_reference_element, $debug_level);
    }
    $sort_string = Texinfo::Convert::Text::convert_to_text(
                              $entry_tree_element, $options);
    # Not done for @sortas, in particular to be able to still sort using
    # the ignored characters for index sorting for some entries.
    if (defined($main_entry->{'entry_element'}
                       ->{'extra'}->{'index_ignore_chars'})) {
      my $ignore_chars = quotemeta($main_entry->{'entry_element'}
                                  ->{'extra'}->{'index_ignore_chars'});
      if ($ignore_chars ne '') {
        $sort_string =~ s/[$ignore_chars]//g;
      }
    }
  }
  return $sort_string;
}

1;
