use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'set_in_item_missing_line'} = '*document_root C1
 *before_node_section C4
  *preamble
  *normal_command@table C4 l1
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@code l1
     {ignorable_space_after:\\n}
   *table_entry C1
    *table_term C1
     *normal_command@item C1 l2
      *argument C3
       {ignorable_leading_space: }
       {normal_text:xx }
       *normal_command@set C1
        *line_following_arg C3
         {ignorable_leading_space: }
         {raw:n}
         {ignorable_space_after:\\n}
   *table_entry C1
    *table_term C1
     *normal_command@item C1 l3
      *argument C3
       {ignorable_leading_space: }
       {normal_text:jj}
       {ignorable_space_after:\\n}
   *normal_command@end C1 l4
   |text_arg:{table}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:table}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@table C4 l6
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@code l6
     {ignorable_space_after:\\n}
   *table_entry C1
    *table_term C1
     *normal_command@item C1 l7
      *argument C3
       {ignorable_leading_space: }
       {normal_text:cxx }
       *normal_command@set C1
        *line_following_arg C3
         {ignorable_leading_space: }
         {raw:cn}
         *normal_command@c C1
          *line_following_arg C1
           {ignorable_leading_space:\\n}
   *table_entry C1
    *table_term C1
     *normal_command@item C1 l8
      *argument C3
       {ignorable_leading_space: }
       {normal_text:jj}
       {ignorable_space_after:\\n}
   *normal_command@end C1 l9
   |text_arg:{table}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:table}
     {ignorable_space_after:\\n}
';


$result_texis{'set_in_item_missing_line'} = '@table @code
@item xx @set n
@item jj
@end table

@table @code
@item cxx @set cn@c
@item jj
@end table
';


$result_texts{'set_in_item_missing_line'} = 'xx 
jj

cxx 
jj
';

$result_errors{'set_in_item_missing_line'} = '* W l2|@set should only appear at the beginning of a line
 warning: @set should only appear at the beginning of a line

* W l7|@set should only appear at the beginning of a line
 warning: @set should only appear at the beginning of a line

';

$result_nodes_list{'set_in_item_missing_line'} = '';

$result_sections_list{'set_in_item_missing_line'} = '';

$result_sectioning_root{'set_in_item_missing_line'} = '';

$result_headings_list{'set_in_item_missing_line'} = '';

1;
