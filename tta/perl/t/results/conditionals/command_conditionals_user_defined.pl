use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'command_conditionals_user_defined'} = '*document_root C1
 *before_node_section C8
  *preamble C8
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{truc}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:truc}
      {ignorable_leading_space:\\n}
    {raw:machin\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@defindex C1 l5
   |misc_args:A{auth}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:auth}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@definfoenclose C1 l7
   |misc_args:A{infoencl|:|:}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:infoencl, :,:}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@alias C1 l9
   |misc_args:A{strongalias|strong}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:strongalias = strong}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >expanded_conditional_command<start;1><p:1>
    >*normal_command@ifcommanddefined C1 l11
     >*arguments_line C1
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:truc}
       >{ignorable_leading_space:\\n}
  *paragraph C2
   *normal_command@@
   {normal_text:macro truc is defined.\\n}
   >SOURCEMARKS
   >expanded_conditional_command<end;1><p:23>
    >*normal_command@end C1 l13
    >|text_arg:{ifcommanddefined}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:ifcommanddefined}
      >{ignorable_leading_space:\\n}
   >ignored_conditional_block<1><p:23>
    >*normal_command@ifcommandnotdefined C3 l14
     >*arguments_line C1
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:truc}
       >{ignorable_leading_space:\\n}
     >{raw:@@macro truc is wrongly not defined\\n}
     >*normal_command@end C1 l16
     >|text_arg:{ifcommandnotdefined}
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:ifcommandnotdefined}
       >{ignorable_leading_space:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >expanded_conditional_command<start;2><p:1>
   >*normal_command@ifcommanddefined C1 l18
    >*arguments_line C1
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:authindex}
      >{ignorable_leading_space:\\n}
  *paragraph C3
   {normal_text:index command }
   *normal_command@@
   {normal_text:authindex is defined.\\n}
   >SOURCEMARKS
   >expanded_conditional_command<end;2><p:22>
    >*normal_command@end C1 l20
    >|text_arg:{ifcommanddefined}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:ifcommanddefined}
      >{ignorable_leading_space:\\n}
   >ignored_conditional_block<2><p:22>
    >*normal_command@ifcommandnotdefined C3 l21
     >*arguments_line C1
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:authindex}
       >{ignorable_leading_space:\\n}
     >{raw:index command @@authindex is wrongly not defined\\n}
     >*normal_command@end C1 l23
     >|text_arg:{ifcommandnotdefined}
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:ifcommandnotdefined}
       >{ignorable_leading_space:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >expanded_conditional_command<start;3><p:1>
   >*normal_command@ifcommanddefined C1 l25
    >*arguments_line C1
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:infoencl}
      >{ignorable_leading_space:\\n}
  *paragraph C3
   {normal_text:definfoenclose }
   *normal_command@@
   {normal_text:infoencl is defined.\\n}
   >SOURCEMARKS
   >expanded_conditional_command<end;3><p:21>
    >*normal_command@end C1 l27
    >|text_arg:{ifcommanddefined}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:ifcommanddefined}
      >{ignorable_leading_space:\\n}
   >ignored_conditional_block<3><p:21>
    >*normal_command@ifcommandnotdefined C3 l28
     >*arguments_line C1
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:infoencl}
       >{ignorable_leading_space:\\n}
     >{raw:definfoenclose @@infoencl is wrongly not defined\\n}
     >*normal_command@end C1 l30
     >|text_arg:{ifcommandnotdefined}
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:ifcommandnotdefined}
       >{ignorable_leading_space:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >expanded_conditional_command<start;4><p:1>
   >*normal_command@ifcommanddefined C1 l32
    >*arguments_line C1
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:strongalias}
      >{ignorable_leading_space:\\n}
  *paragraph C3
   {normal_text:strongalias }
   *normal_command@@
   {normal_text:alias is defined.\\n}
   >SOURCEMARKS
   >expanded_conditional_command<end;4><p:18>
    >*normal_command@end C1 l34
    >|text_arg:{ifcommanddefined}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:ifcommanddefined}
      >{ignorable_leading_space:\\n}
   >ignored_conditional_block<4><p:18>
    >*normal_command@ifcommandnotdefined C3 l35
     >*arguments_line C1
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:strongalias}
       >{ignorable_leading_space:\\n}
     >{raw:strongalias @@alias is wrongly not defined\\n}
     >*normal_command@end C1 l37
     >|text_arg:{ifcommandnotdefined}
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:ifcommandnotdefined}
       >{ignorable_leading_space:\\n}
';


$result_texis{'command_conditionals_user_defined'} = '@macro truc
machin
@end macro

@defindex auth

@definfoenclose infoencl, :,:

@alias strongalias = strong

@@macro truc is defined.

index command @@authindex is defined.

definfoenclose @@infoencl is defined.

strongalias @@alias is defined.
';


$result_texts{'command_conditionals_user_defined'} = '



@macro truc is defined.

index command @authindex is defined.

definfoenclose @infoencl is defined.

strongalias @alias is defined.
';

$result_errors{'command_conditionals_user_defined'} = '* W l7|@definfoenclose is obsolete
 warning: @definfoenclose is obsolete

';

$result_indices{'command_conditionals_user_defined'} = 'auth
cp
fn C
ky C
pg C
tp C
vr C
';

$result_nodes_list{'command_conditionals_user_defined'} = '';

$result_sections_list{'command_conditionals_user_defined'} = '';

$result_sectioning_root{'command_conditionals_user_defined'} = '';

$result_headings_list{'command_conditionals_user_defined'} = '';

1;
