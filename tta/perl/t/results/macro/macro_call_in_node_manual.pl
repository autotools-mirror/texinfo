use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_call_in_node_manual'} = '*document_root C1
 *before_node_section C2
  *preamble C12
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{openbrace}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:openbrace}
      {ignorable_leading_space:\\n}
    {raw:(\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l5
   |formal_args:A{}
   |macro_name:{openbracetext}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:openbracetext}
      {ignorable_leading_space:\\n}
    {raw:(begin\\n}
    *normal_command@end C1 l7
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l9
   |formal_args:A{}
   |macro_name:{manualnameend}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:manualnameend}
      {ignorable_leading_space:\\n}
    {raw:last\\n}
    *normal_command@end C1 l11
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l13
   |formal_args:A{}
   |macro_name:{manualnameendbrace}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:manualnameendbrace}
      {ignorable_leading_space:\\n}
    {raw:last)\\n}
    *normal_command@end C1 l15
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l17
   |formal_args:A{}
   |macro_name:{manualnameendbracespace}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:manualnameendbracespace}
      {ignorable_leading_space:\\n}
    {raw:last)   \\n}
    *normal_command@end C1 l19
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l21
   |formal_args:A{}
   |macro_name:{manualnameendbracespacetext}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:manualnameendbracespacetext}
      {ignorable_leading_space:\\n}
    {raw:last)  mynode\\n}
    *normal_command@end C1 l23
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *normal_command@menu C10 l25
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l26
    {normal_text:* }
    *menu_entry_node C3
    |manual_content:A{1|1}
     {normal_text:(}
     >SOURCEMARKS
     >macro_expansion<start;1>
      >*macro_call@openbrace C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
     >macro_expansion<end;1><p:1>
     {normal_text:a_man}
     {normal_text:)}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l27
    {normal_text:* }
    *menu_entry_node C3
    |manual_content:A{1|1}
     {normal_text:(}
     >SOURCEMARKS
     >macro_expansion<start;2>
      >*macro_call@openbracetext C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
     {normal_text:begin}
     >SOURCEMARKS
     >macro_expansion<end;2><p:5>
     {normal_text:)}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l28
    {normal_text:* }
    *menu_entry_node C4
    |manual_content:A{1|1}
    |node_content:A{3|3}
    |normalized_target:{the-node}
     {normal_text:(}
     >SOURCEMARKS
     >macro_expansion<start;3>
      >*macro_call@openbracetext C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
     {normal_text:begin}
     >SOURCEMARKS
     >macro_expansion<end;3><p:5>
     {normal_text:)}
     {normal_text:the node}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l29
    {normal_text:* }
    *menu_entry_node C3
    |manual_content:A{1|1}
     {normal_text:(}
     >SOURCEMARKS
     >macro_expansion<start;4>
      >*macro_call@openbracetext C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
     {normal_text:beginlast}
     >SOURCEMARKS
     >macro_expansion<end;4><p:5>
     >macro_expansion<start;5><p:5>
      >*macro_call@manualnameend C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
     >macro_expansion<end;5><p:9>
     {normal_text:)}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l30
    {normal_text:* }
    *menu_entry_node C5
    |manual_content:A{1|1}
    |node_content:A{4|4}
    |normalized_target:{distant}
     {normal_text:(}
     {normal_text:nomlast}
     >SOURCEMARKS
     >macro_expansion<start;6><p:3>
      >*macro_call@manualnameendbrace C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
     {normal_text:)}
     >SOURCEMARKS
     >macro_expansion<end;6><p:1>
     {normal_text: }
     {normal_text:distant}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l31
    {normal_text:* }
    *menu_entry_node C5
    |manual_content:A{1|3}
     {normal_text:(}
     >SOURCEMARKS
     >macro_expansion<start;7>
      >*macro_call@openbracetext C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
     {normal_text:begin}
     >SOURCEMARKS
     >macro_expansion<end;7><p:5>
     *normal_command@code C1 l31
     >SOURCEMARKS
     >macro_expansion<start;8>
      >*macro_call@manualnameendbrace C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:in code}
       {ignorable_delimiter:}}
     {normal_text:last}
     {normal_text:)}
     >SOURCEMARKS
     >macro_expansion<end;8><p:1>
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l32
    {normal_text:* }
    *menu_entry_node C5
    |manual_content:A{1|1}
    |node_content:A{4|4}
    |normalized_target:{thenode}
     {normal_text:(}
     {normal_text:nomlast}
     >SOURCEMARKS
     >macro_expansion<start;9><p:3>
      >*macro_call@manualnameendbracespace C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
     {normal_text:)}
     {normal_text:    }
     >SOURCEMARKS
     >macro_expansion<end;9><p:3>
     {normal_text:thenode}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l33
    {normal_text:* }
    *menu_entry_node C5
    |manual_content:A{1|1}
    |node_content:A{4|4}
    |normalized_target:{mynodeand-after}
     {normal_text:(}
     {normal_text:nomlast}
     >SOURCEMARKS
     >macro_expansion<start;10><p:3>
      >*macro_call@manualnameendbracespacetext C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
     {normal_text:)}
     {normal_text:  }
     {normal_text:mynodeand after}
     >SOURCEMARKS
     >macro_expansion<end;10><p:6>
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 l34
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
';


$result_texis{'macro_call_in_node_manual'} = '@macro openbrace
(
@end macro

@macro openbracetext
(begin
@end macro

@macro manualnameend
last
@end macro

@macro manualnameendbrace
last)
@end macro

@macro manualnameendbracespace
last)   
@end macro

@macro manualnameendbracespacetext
last)  mynode
@end macro

@menu
* (a_man)::
* (begin)::
* (begin)the node::
* (beginlast)::
* (nomlast) distant::
* (begin@code{in code}last)::
* (nomlast)    thenode::
* (nomlast)  mynodeand after::
@end menu
';


$result_texts{'macro_call_in_node_manual'} = '





* (a_man)::
* (begin)::
* (begin)the node::
* (beginlast)::
* (nomlast) distant::
* (beginin codelast)::
* (nomlast)    thenode::
* (nomlast)  mynodeand after::
';

$result_errors{'macro_call_in_node_manual'} = '';

$result_nodes_list{'macro_call_in_node_manual'} = '';

$result_sections_list{'macro_call_in_node_manual'} = '';

$result_sectioning_root{'macro_call_in_node_manual'} = '';

$result_headings_list{'macro_call_in_node_manual'} = '';

1;
