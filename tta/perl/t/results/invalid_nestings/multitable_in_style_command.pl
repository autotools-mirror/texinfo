use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'multitable_in_style_command'} = '*document_root C1
 *before_node_section C3
  *preamble
  *paragraph C1
   *normal_command@code C1 l1
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:\\n}
     {normal_text:Multitable\\n}
  *normal_command@multitable C3 l3
  |max_columns:{2}
   *arguments_line C3
    *argument C4 l3
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:truc}
     {ignorable_delimiter:}}
    *argument C4 l3
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:machin}
     {ignorable_delimiter:}}
    *argument C1
     {ignorable_space:\\n}
   *multitable_body C1
    *row C2
    |row_number:{1}
     *normal_command@item C2 l4
     |cell_number:{1}
      {ignorable_space: }
      *paragraph C1
       {normal_text:truc }
     *normal_command@tab C2 l4
     |cell_number:{2}
      {ignorable_space: }
      *paragraph C1
       {normal_text:machin\\n}
   *normal_command@end C1 l5
   |text_arg:{multitable}
    *argument C3
     {ignorable_space: }
     {normal_text:multitable}
     {ignorable_space:\\n}
';


$result_texis{'multitable_in_style_command'} = '@code{
Multitable
@multitable {truc} {machin}
@item truc @tab machin
@end multitable
';


$result_texts{'multitable_in_style_command'} = '
Multitable
truc machin
';

$result_errors{'multitable_in_style_command'} = '* E l1|@code missing closing brace
 @code missing closing brace

* E l6|misplaced }
 misplaced }

';

$result_nodes_list{'multitable_in_style_command'} = '';

$result_sections_list{'multitable_in_style_command'} = '';

$result_sectioning_root{'multitable_in_style_command'} = '';

$result_headings_list{'multitable_in_style_command'} = '';

1;
