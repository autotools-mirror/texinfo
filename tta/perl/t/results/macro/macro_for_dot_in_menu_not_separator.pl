use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_for_dot_in_menu_not_separator'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{macrodot}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:macrodot}
      {ignorable_leading_space:\\n}
    {raw:.\\n}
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
   *menu_entry C6 l6
    {normal_text:* }
    *menu_entry_name C1
     {normal_text:ref}
    {normal_text:: }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{name_002eafter}
     {normal_text:name.after}
     >SOURCEMARKS
     >macro_expansion<start;1><p:4>
      >*macro_call@macrodot C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
     >macro_expansion<end;1><p:5>
     >macro_expansion<start;2><p:10>
      >*macro_call@macrodot C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
    {normal_text:. }
    >SOURCEMARKS
    >macro_expansion<end;2><p:1>
    *menu_entry_description C1
     *preformatted C1
      {normal_text:desc\\n}
   *normal_command@end C1 l7
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
';


$result_texis{'macro_for_dot_in_menu_not_separator'} = '@macro macrodot
.
@end macro

@menu
* ref: name.after. desc
@end menu
';


$result_texts{'macro_for_dot_in_menu_not_separator'} = '
* ref: name.after. desc
';

$result_errors{'macro_for_dot_in_menu_not_separator'} = '';

$result_nodes_list{'macro_for_dot_in_menu_not_separator'} = '';

$result_sections_list{'macro_for_dot_in_menu_not_separator'} = '';

$result_sectioning_root{'macro_for_dot_in_menu_not_separator'} = '';

$result_headings_list{'macro_for_dot_in_menu_not_separator'} = '';

1;
