use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'math_bracketed_not_closed_next_line'} = '*document_root C1
 *before_node_section C2
  *preamble
  *paragraph C1
   *normal_command@math C1 l1
    *argument C4
     {ignorable_delimiter:{}
     {normal_text:aa {}
     {ignorable_space:\\n}
     {empty_line:\\n}
';


$result_texis{'math_bracketed_not_closed_next_line'} = '@math{aa {

';


$result_texts{'math_bracketed_not_closed_next_line'} = 'aa {
';

$result_errors{'math_bracketed_not_closed_next_line'} = '* E l1|@math missing closing brace
 @math missing closing brace

';

$result_nodes_list{'math_bracketed_not_closed_next_line'} = '';

$result_sections_list{'math_bracketed_not_closed_next_line'} = '';

$result_sectioning_root{'math_bracketed_not_closed_next_line'} = '';

$result_headings_list{'math_bracketed_not_closed_next_line'} = '';

1;
