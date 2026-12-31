use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'node_empty_direction'} = '*document_root C2
 *before_node_section C1
  *preamble
 *normal_command@node C1 l1 {name}
 |node_number:{1}
 |target_identifier:{name}
  *arguments_line C2
   *line_arg C2
    {ignorable_leading_space: }
    {normal_text:name}
   *line_arg C2
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
';


$result_texis{'node_empty_direction'} = '@node name, ';


$result_texts{'node_empty_direction'} = '';

$result_errors{'node_empty_direction'} = '';

$result_nodes_list{'node_empty_direction'} = '1|name
';

$result_sections_list{'node_empty_direction'} = '';

$result_sectioning_root{'node_empty_direction'} = '';

$result_headings_list{'node_empty_direction'} = '';

1;
