use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_in_menu'} = '*document_root C1
 *before_node_section C3
  *before_beginning C1
   {empty_line:\\n}
  *preamble C12
   *normal_command@macro C3 l2
   |formal_args:A{}
   |macro_name:{astar}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:astar}
      {ignorable_leading_space:\\n}
    {raw:*\\n}
    *normal_command@end C1 l4
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l6
   |formal_args:A{}
   |macro_name:{starspaces}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:starspaces}
      {ignorable_leading_space:\\n}
    {raw:* \\n}
    *normal_command@end C1 l8
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l10
   |formal_args:A{}
   |macro_name:{spaces}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:spaces}
      {ignorable_leading_space:\\n}
    {raw:  \\n}
    *normal_command@end C1 l12
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l14
   |formal_args:A{}
   |macro_name:{aspace}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:aspace}
      {ignorable_leading_space:\\n}
    {raw: \\n}
    *normal_command@end C1 l16
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l18
   |formal_args:A{}
   |macro_name:{twocolon}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:twocolon}
      {ignorable_leading_space:\\n}
    {raw:::\\n}
    *normal_command@end C1 l20
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l22
   |formal_args:A{}
   |macro_name:{acolon}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:acolon}
      {ignorable_leading_space:\\n}
    {raw::\\n}
    *normal_command@end C1 l24
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *normal_command@menu C8 l26
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l27
    {normal_text:* }
    >SOURCEMARKS
    >macro_expansion<start;1>
     >*macro_call@starspaces C1
      >*argument C2
       >{ignorable_delimiter:{}
       >{ignorable_delimiter:}}
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{menu-entry}
     {normal_text:menu entry}
     >SOURCEMARKS
     >macro_expansion<end;1>
     >macro_expansion<start;2><p:10>
      >*macro_call@twocolon C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
    {normal_text::: }
    >SOURCEMARKS
    >macro_expansion<end;2><p:2>
    *menu_entry_description C1
     *preformatted C1
      {normal_text:description\\n}
   *menu_comment C1
    *preformatted C2
     {empty_line:  \\n}
     >SOURCEMARKS
     >macro_expansion<start;3>
      >*macro_call@spaces C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
     >macro_expansion<end;3><p:2>
     {normal_text:menu comment\\n}
   *menu_entry C4 l30
    {normal_text:* }
    >SOURCEMARKS
    >macro_expansion<start;4>
     >*macro_call@astar C1
      >*argument C2
       >{ignorable_delimiter:{}
       >{ignorable_delimiter:}}
    >macro_expansion<end;4><p:1>
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{node}
     {normal_text:node}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l31
    {normal_text:* }
    >SOURCEMARKS
    >macro_expansion<start;5>
     >*macro_call@astar C1
      >*argument C2
       >{ignorable_delimiter:{}
       >{ignorable_delimiter:}}
    >macro_expansion<end;5><p:1>
    >macro_expansion<start;6><p:1>
     >*macro_call@aspace C1
      >*argument C2
       >{ignorable_delimiter:{}
       >{ignorable_delimiter:}}
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{other-node}
     {normal_text:other node}
     >SOURCEMARKS
     >macro_expansion<end;6>
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l32
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{node-colon-macro}
     {normal_text:node colon macro}
     >SOURCEMARKS
     >macro_expansion<start;7><p:16>
      >*macro_call@acolon C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
    {normal_text::: }
    >SOURCEMARKS
    >macro_expansion<end;7><p:1>
    >macro_expansion<start;8><p:1>
     >*macro_call@acolon C1
      >*argument C2
       >{ignorable_delimiter:{}
       >{ignorable_delimiter:}}
    >macro_expansion<end;8><p:2>
    >macro_expansion<start;9><p:2>
     >*macro_call@aspace C1
      >*argument C2
       >{ignorable_delimiter:{}
       >{ignorable_delimiter:}}
    >macro_expansion<end;9><p:3>
    *menu_entry_description C1
     *preformatted C1
      {normal_text:description\\n}
   *menu_entry C6 l33
    {normal_text:* }
    *menu_entry_name C1
     {normal_text:3rd node}
    {normal_text:: }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{entry}
     {normal_text:entry}
    {normal_text:. }
    >SOURCEMARKS
    >macro_expansion<start;10><p:1>
     >*macro_call@aspace C1
      >*argument C2
       >{ignorable_delimiter:{}
       >{ignorable_delimiter:}}
    >macro_expansion<end;10><p:2>
    *menu_entry_description C1
     *preformatted C1
      {normal_text:description\\n}
   *normal_command@end C1 l34
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
';


$result_texis{'macro_in_menu'} = '
@macro astar
*
@end macro

@macro starspaces
* 
@end macro

@macro spaces
  
@end macro

@macro aspace
 
@end macro

@macro twocolon
::
@end macro

@macro acolon
:
@end macro

@menu
* menu entry:: description
  
menu comment
* node::
* other node::
* node colon macro:: description
* 3rd node: entry. description
@end menu
';


$result_texts{'macro_in_menu'} = '





* menu entry:: description
  
menu comment
* node::
* other node::
* node colon macro:: description
* 3rd node: entry. description
';

$result_errors{'macro_in_menu'} = '';

$result_nodes_list{'macro_in_menu'} = '';

$result_sections_list{'macro_in_menu'} = '';

$result_sectioning_root{'macro_in_menu'} = '';

$result_headings_list{'macro_in_menu'} = '';

1;
