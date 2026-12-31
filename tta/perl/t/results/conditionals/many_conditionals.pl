use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'many_conditionals'} = '*document_root C1
 *before_node_section C13
  *preamble C2
   *normal_command@html C3 l1
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *rawpreformatted C1
     {normal_text:This is html text.\\n}
    *normal_command@end C1 l3
    |text_arg:{html}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:html}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >expanded_conditional_command<start;1><p:1>
    >*normal_command@ifhtml C1 l5
     >*arguments_line C1
      >*argument C1
       >{ignorable_leading_space:\\n}
  *paragraph C1
   {normal_text:This is ifhtml text.\\n}
   >SOURCEMARKS
   >expanded_conditional_command<end;1><p:21>
    >*normal_command@end C1 l7
    >|text_arg:{ifhtml}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:ifhtml}
      >{ignorable_leading_space:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >ignored_conditional_block<1><p:1>
   >*normal_command@ifnothtml C3 l9
    >*arguments_line C1
     >*argument C1
      >{ignorable_leading_space:\\n}
    >{raw:This is ifnothtml text.\\n}
    >*normal_command@end C1 l11
    >|text_arg:{ifnothtml}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:ifnothtml}
      >{ignorable_leading_space:\\n}
  {empty_line:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >expanded_conditional_command<start;2><p:1>
   >*normal_command@ifinfo C1 l14
    >*arguments_line C1
     >*argument C1
      >{ignorable_leading_space:\\n}
  *paragraph C1
   {normal_text:This is ifinfo text.\\n}
   >SOURCEMARKS
   >expanded_conditional_command<end;2><p:21>
    >*normal_command@end C1 l16
    >|text_arg:{ifinfo}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:ifinfo}
      >{ignorable_leading_space:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >ignored_conditional_block<2><p:1>
   >*normal_command@ifnotinfo C3 l18
    >*arguments_line C1
     >*argument C1
      >{ignorable_leading_space:\\n}
    >{raw:This is ifnotinfo text.\\n}
    >*normal_command@end C1 l20
    >|text_arg:{ifnotinfo}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:ifnotinfo}
      >{ignorable_leading_space:\\n}
  {empty_line:\\n}
  {empty_line:\\n}
  *normal_command@tex C3 l23
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *elided_rawpreformatted C1
    {raw:This is tex text.\\n}
   *normal_command@end C1 l25
   |text_arg:{tex}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:tex}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >ignored_conditional_block<3><p:1>
   >*normal_command@iftex C3 l27
    >*arguments_line C1
     >*argument C1
      >{ignorable_leading_space:\\n}
    >{raw:This is iftex text.\\n}
    >*normal_command@end C1 l29
    >|text_arg:{iftex}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:iftex}
      >{ignorable_leading_space:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >expanded_conditional_command<start;3><p:1>
   >*normal_command@ifnottex C1 l31
    >*arguments_line C1
     >*argument C1
      >{ignorable_leading_space:\\n}
  *paragraph C1
   {normal_text:This is ifnottex text.\\n}
   >SOURCEMARKS
   >expanded_conditional_command<end;3><p:23>
    >*normal_command@end C1 l33
    >|text_arg:{ifnottex}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:ifnottex}
      >{ignorable_leading_space:\\n}
';


$result_texis{'many_conditionals'} = '@html
This is html text.
@end html

This is ifhtml text.



This is ifinfo text.



@tex
This is tex text.
@end tex


This is ifnottex text.
';


$result_texts{'many_conditionals'} = 'This is html text.

This is ifhtml text.



This is ifinfo text.





This is ifnottex text.
';

$result_errors{'many_conditionals'} = '';

$result_nodes_list{'many_conditionals'} = '';

$result_sections_list{'many_conditionals'} = '';

$result_sectioning_root{'many_conditionals'} = '';

$result_headings_list{'many_conditionals'} = '';

1;
