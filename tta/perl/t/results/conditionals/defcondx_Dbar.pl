use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'defcondx_Dbar'} = '*document_root C3
 *before_node_section C2
  *before_beginning C2
   {raw:\\input texinfo\\n}
   {empty_line:\\n}
  *preamble C5
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:test def*x in a conditional}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:set this from the command line.}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:set bar}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
 *normal_command@top C4 defxcond.texi:l8 {deffnx inside conditional}
 |section_level:{0}
 |section_number:{1}
 |target_identifier:{deffnx-inside-conditional}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:deffnx inside conditional}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@deffn C5 defxcond.texi:l10
   *arguments_line C1 defxcond.texi:l10
   |def_command:{deffn}
   |original_def_cmdname:{deffn}
    *argument C3
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:foo}
     {ignorable_space_after:\\n}
   *inter_def_item C1
    {empty_line:\\n}
    >SOURCEMARKS
    >expanded_conditional_command<start;1><p:1>
     >*normal_command@ifset C1 defxcond.texi:l12
      >*arguments_line C1
       >*argument C3
        >{ignorable_leading_space: }
        >{normal_text:bar}
        >{ignorable_space_after:\\n}
   *normal_command@deffnx C1 defxcond.texi:l13
   |def_command:{deffn}
   |original_def_cmdname:{deffnx}
   >SOURCEMARKS
   >expanded_conditional_command<end;1>
    >*normal_command@end C1 defxcond.texi:l14
    >|text_arg:{ifset}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:ifset}
      >{ignorable_space_after:\\n}
    *argument C3
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:bar}
     {ignorable_space_after:\\n}
   *def_item C3
    {empty_line:\\n}
    *paragraph C1
     {normal_text:Documentation.\\n}
    {empty_line:\\n}
   *normal_command@end C1 defxcond.texi:l18
   |text_arg:{deffn}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deffn}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@bye C1
  *line_following_arg C1
   {ignorable_leading_space:\\n}
';


$result_texis{'defcondx_Dbar'} = '\\input texinfo

@c test def*x in a conditional

@c set this from the command line.
@c set bar

@top deffnx inside conditional

@deffn foo

@deffnx bar

Documentation.

@end deffn

@bye
';


$result_texts{'defcondx_Dbar'} = '

deffnx inside conditional
*************************

foo: 

bar: 

Documentation.


';

$result_errors{'defcondx_Dbar'} = '* W defxcond.texi:l10|missing name for @deffn
 warning: missing name for @deffn

* W defxcond.texi:l13|missing name for @deffnx
 warning: missing name for @deffnx

';

$result_nodes_list{'defcondx_Dbar'} = '';

$result_sections_list{'defcondx_Dbar'} = '1|deffnx inside conditional
';

$result_sectioning_root{'defcondx_Dbar'} = 'level: -1
list:
 1|deffnx inside conditional
';

$result_headings_list{'defcondx_Dbar'} = '';

1;
