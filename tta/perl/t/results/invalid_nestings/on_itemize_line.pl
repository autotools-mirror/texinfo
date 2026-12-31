use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'on_itemize_line'} = '*document_root C1
 *before_node_section C4
  *preamble
  *normal_command@itemize C3 l1
   *arguments_line C1
    *argument C9
     {ignorable_leading_space: }
     *normal_command@indent l1
     {ignorable_leading_space: }
     *normal_command@titlefont C1 l1
     |global_command_number:{1}
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:in titlefont}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@anchor C1 l1
     |target_identifier:{in-anchor}
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:in anchor}
       {ignorable_delimiter:}}
     *normal_command@footnote C1 l1
     |global_command_number:{1}
      *argument C3
       {ignorable_delimiter:{}
       *paragraph C1
        {normal_text:footnote}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@exdent C1 l1
      *argument C3
       {ignorable_leading_space: }
       {normal_text:exdent}
       {ignorable_leading_space:\\n}
   *normal_command@item C2 l2
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C1
     {normal_text:in item.\\n}
   *normal_command@end C1 l3
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C2 l5
   *arguments_line C1
    *argument C5
     {ignorable_leading_space: }
     {normal_text:on line }
     {ignorable_leading_space: }
     {normal_text:in item}
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l6
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
';


$result_texis{'on_itemize_line'} = '@itemize @indent @titlefont{in titlefont} @anchor{in anchor}@footnote{footnote} @exdent exdent
@item in item.
@end itemize

@itemize on line  in item
@end itemize
';


$result_texts{'on_itemize_line'} = 'in item.

';

$result_errors{'on_itemize_line'} = '* W l1|@indent should not appear on @itemize line
 warning: @indent should not appear on @itemize line

* W l1|@titlefont should not appear on @itemize line
 warning: @titlefont should not appear on @itemize line

* W l1|@anchor should not appear on @itemize line
 warning: @anchor should not appear on @itemize line

* W l1|@footnote should not appear on @itemize line
 warning: @footnote should not appear on @itemize line

* W l1|@exdent should only appear at the beginning of a line
 warning: @exdent should only appear at the beginning of a line

* W l1|@exdent should not appear on @itemize line
 warning: @exdent should not appear on @itemize line

* W l5|@item should not appear on @itemize line
 warning: @item should not appear on @itemize line

* E l5|@item outside of table or list
 @item outside of table or list

';

$result_nodes_list{'on_itemize_line'} = '';

$result_sections_list{'on_itemize_line'} = '';

$result_sectioning_root{'on_itemize_line'} = '';

$result_headings_list{'on_itemize_line'} = '';

1;
