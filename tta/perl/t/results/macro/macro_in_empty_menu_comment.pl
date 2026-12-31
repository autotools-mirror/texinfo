use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_in_empty_menu_comment'} = '*document_root C1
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
  *normal_command@menu C3 l5
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l6
    {normal_text:* }
    >SOURCEMARKS
    >macro_expansion<start;1>
     >*macro_call@emptystring C1
      >*argument C2
       >{ignorable_delimiter:{}
       >{ignorable_delimiter:}}
    >macro_expansion<end;1>
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{Copying-Conditions}
     {normal_text:Copying Conditions}
    {normal_text:::          }
    *menu_entry_description C1
     *preformatted C1
      {normal_text:Your rights.\\n}
   *normal_command@end C1 l7
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
';


$result_texis{'macro_in_empty_menu_comment'} = '@macro emptystring

@end macro

@menu
* Copying Conditions::          Your rights.
@end menu
';


$result_texts{'macro_in_empty_menu_comment'} = '
* Copying Conditions::          Your rights.
';

$result_errors{'macro_in_empty_menu_comment'} = '';

$result_nodes_list{'macro_in_empty_menu_comment'} = '';

$result_sections_list{'macro_in_empty_menu_comment'} = '';

$result_sectioning_root{'macro_in_empty_menu_comment'} = '';

$result_headings_list{'macro_in_empty_menu_comment'} = '';

1;
