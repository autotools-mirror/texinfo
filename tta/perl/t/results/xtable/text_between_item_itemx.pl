use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'text_between_item_itemx'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@table C3 l1
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@strong l1
     {ignorable_leading_space:\\n}
   *table_entry C1
    *table_term C3
     *normal_command@item C1 l2
      *argument C3
       {ignorable_leading_space: }
       {normal_text:in item}
       {ignorable_leading_space:\\n}
     *inter_item C1
      *paragraph C1
       {normal_text:text\\n}
     *normal_command@itemx C1 l4
      *argument C3
       {ignorable_leading_space: }
       {normal_text:in itemx}
       {ignorable_leading_space:\\n}
   *normal_command@end C1 l5
   |text_arg:{table}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:table}
     {ignorable_leading_space:\\n}
';


$result_texis{'text_between_item_itemx'} = '@table @strong
@item in item
text
@itemx in itemx
@end table
';


$result_texts{'text_between_item_itemx'} = 'in item
text
in itemx
';

$result_errors{'text_between_item_itemx'} = '* E l4|@itemx must follow @item
 @itemx must follow @item

';

$result_nodes_list{'text_between_item_itemx'} = '';

$result_sections_list{'text_between_item_itemx'} = '';

$result_sectioning_root{'text_between_item_itemx'} = '';

$result_headings_list{'text_between_item_itemx'} = '';

1;
