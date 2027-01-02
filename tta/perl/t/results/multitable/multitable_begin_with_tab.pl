use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'multitable_begin_with_tab'} = '*document_root C1
 *before_node_section C4
  *preamble
  *normal_command@multitable C3 l1
  |max_columns:{2}
   *arguments_line C3
    *argument C4 l1
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:a}
     {ignorable_delimiter:}}
    *argument C4 l1
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:b}
     {ignorable_delimiter:}}
    *argument C1
     {ignorable_space:\\n}
   *before_item C2
    {ignorable_space: }
    *paragraph C1
     {normal_text:t\\n}
   *normal_command@end C1 l3
   |text_arg:{multitable}
    *argument C3
     {ignorable_space: }
     {normal_text:multitable}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@multitable C4 l5
  |max_columns:{2}
   *arguments_line C3
    *argument C4 l5
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:c}
     {ignorable_delimiter:}}
    *argument C4 l5
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:d}
     {ignorable_delimiter:}}
    *argument C1
     {ignorable_space:\\n}
   *before_item C2
    {ignorable_space: }
    *paragraph C1
     {normal_text:t2\\n}
   *multitable_body C1
    *row C1
    |row_number:{1}
     *normal_command@item C2 l7
     |cell_number:{1}
      {ignorable_space: }
      *paragraph C1
       {normal_text:it\\n}
   *normal_command@end C1 l8
   |text_arg:{multitable}
    *argument C3
     {ignorable_space: }
     {normal_text:multitable}
     {ignorable_space:\\n}
';


$result_texis{'multitable_begin_with_tab'} = '@multitable {a} {b}
 t
@end multitable

@multitable {c} {d}
 t2
@item it
@end multitable
';


$result_texts{'multitable_begin_with_tab'} = 't

t2
it
';

$result_errors{'multitable_begin_with_tab'} = '* E l2|@tab before @item
 @tab before @item

* W l1|@multitable has text but no @item
 warning: @multitable has text but no @item

* E l6|@tab before @item
 @tab before @item

';

$result_nodes_list{'multitable_begin_with_tab'} = '';

$result_sections_list{'multitable_begin_with_tab'} = '';

$result_sectioning_root{'multitable_begin_with_tab'} = '';

$result_headings_list{'multitable_begin_with_tab'} = '';

1;
