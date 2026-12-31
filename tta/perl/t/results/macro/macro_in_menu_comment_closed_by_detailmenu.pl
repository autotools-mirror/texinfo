use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_in_menu_comment_closed_by_detailmenu'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{emptystring}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:emptystring}
      {ignorable_leading_space:\\n}
    {raw:\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *normal_command@menu C4 l5
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_comment
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@emptystring C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   >macro_expansion<end;1>
   *normal_command@detailmenu C3 l6
   |global_command_number:{1}
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *menu_entry C4 l7
     {normal_text:* }
     *menu_entry_node C1
     |node_content:A{0|0}
     |normalized_target:{second}
      {normal_text:second}
     {normal_text:::}
     *menu_entry_description C1
      *preformatted C1
       {normal_text:\\n}
    *normal_command@end C1 l8
    |text_arg:{detailmenu}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:detailmenu}
      {ignorable_leading_space:\\n}
   *normal_command@end C1 l9
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
';


$result_texis{'macro_in_menu_comment_closed_by_detailmenu'} = '@macro emptystring

@end macro

@menu
@detailmenu
* second::
@end detailmenu
@end menu
';


$result_texts{'macro_in_menu_comment_closed_by_detailmenu'} = '
* second::
';

$result_errors{'macro_in_menu_comment_closed_by_detailmenu'} = '';

$result_nodes_list{'macro_in_menu_comment_closed_by_detailmenu'} = '';

$result_sections_list{'macro_in_menu_comment_closed_by_detailmenu'} = '';

$result_sectioning_root{'macro_in_menu_comment_closed_by_detailmenu'} = '';

$result_headings_list{'macro_in_menu_comment_closed_by_detailmenu'} = '';

1;
