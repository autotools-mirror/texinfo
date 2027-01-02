use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'multitable_empty_bracketed_prototype'} = '*document_root C1
 *before_node_section C3
  *before_beginning C1
   {empty_line:\\n}
  *preamble
  *normal_command@multitable C2 l2
  |max_columns:{2}
   *arguments_line C3
    *argument C3 l2
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {ignorable_delimiter:}}
    *argument C4 l2
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:a}
     {ignorable_delimiter:}}
    *argument C1
     {ignorable_space:\\n}
   *normal_command@end C1 l3
   |text_arg:{multitable}
    *argument C3
     {ignorable_space: }
     {normal_text:multitable}
     {ignorable_space:\\n}
';


$result_texis{'multitable_empty_bracketed_prototype'} = '
@multitable {} {a}
@end multitable
';


$result_texts{'multitable_empty_bracketed_prototype'} = '';

$result_errors{'multitable_empty_bracketed_prototype'} = '';

$result_nodes_list{'multitable_empty_bracketed_prototype'} = '';

$result_sections_list{'multitable_empty_bracketed_prototype'} = '';

$result_sectioning_root{'multitable_empty_bracketed_prototype'} = '';

$result_headings_list{'multitable_empty_bracketed_prototype'} = '';

1;
