use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'cond_info_no-ifhtml_no-ifinfo_no-iftex'} = '*document_root C5
 *before_node_section C4
  *before_beginning C2
   {raw:\\input texinfo\\n}
   {empty_line:\\n}
  *preamble C5
   *normal_command@c C1
    *argument C3
     {ignorable_leading_space: }
     {raw:test conditions}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@html C3 cond.texi:l5
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *elided_rawpreformatted C1
     {raw:This is html text.\\n}
    *normal_command@end C1 cond.texi:l7
    |text_arg:{html}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:html}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >ignored_conditional_block<1><p:1>
    >*normal_command@ifhtml C3 cond.texi:l9
     >*arguments_line C1
      >*argument C1
       >{ignorable_leading_space:\\n}
     >{raw:This is ifhtml text.\\n}
     >*normal_command@end C1 cond.texi:l11
     >|text_arg:{ifhtml}
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:ifhtml}
       >{ignorable_leading_space:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >expanded_conditional_command<start;1><p:1>
    >*normal_command@ifnothtml C1 cond.texi:l13
     >*arguments_line C1
      >*argument C1
       >{ignorable_leading_space:\\n}
  *paragraph C1
   {normal_text:This is ifnothtml text.\\n}
   >SOURCEMARKS
   >expanded_conditional_command<end;1><p:24>
    >*normal_command@end C1 cond.texi:l15
    >|text_arg:{ifnothtml}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:ifnothtml}
      >{ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 cond.texi:l17 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C2 cond.texi:l18 {conditionals}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:conditionals}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C12 cond.texi:l20 {chap}
 |node_number:{2}
 |target_identifier:{chap}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chap}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >ignored_conditional_block<2><p:1>
   >*normal_command@ifinfo C3 cond.texi:l23
    >*arguments_line C1
     >*argument C1
      >{ignorable_leading_space:\\n}
    >{raw:This is ifinfo text.\\n}
    >*normal_command@end C1 cond.texi:l25
    >|text_arg:{ifinfo}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:ifinfo}
      >{ignorable_leading_space:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >expanded_conditional_command<start;2><p:1>
   >*normal_command@ifnotinfo C1 cond.texi:l27
    >*arguments_line C1
     >*argument C1
      >{ignorable_leading_space:\\n}
  *paragraph C1
   {normal_text:This is ifnotinfo text.\\n}
   >SOURCEMARKS
   >expanded_conditional_command<end;2><p:24>
    >*normal_command@end C1 cond.texi:l29
    >|text_arg:{ifnotinfo}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:ifnotinfo}
      >{ignorable_leading_space:\\n}
  {empty_line:\\n}
  {empty_line:\\n}
  *normal_command@tex C3 cond.texi:l32
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *elided_rawpreformatted C1
    {raw:This is tex text.\\n}
   *normal_command@end C1 cond.texi:l34
   |text_arg:{tex}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:tex}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >ignored_conditional_block<3><p:1>
   >*normal_command@iftex C3 cond.texi:l36
    >*arguments_line C1
     >*argument C1
      >{ignorable_leading_space:\\n}
    >{raw:This is iftex text.\\n}
    >*normal_command@end C1 cond.texi:l38
    >|text_arg:{iftex}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:iftex}
      >{ignorable_leading_space:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >expanded_conditional_command<start;3><p:1>
   >*normal_command@ifnottex C1 cond.texi:l40
    >*arguments_line C1
     >*argument C1
      >{ignorable_leading_space:\\n}
  *paragraph C1
   {normal_text:This is ifnottex text.\\n}
   >SOURCEMARKS
   >expanded_conditional_command<end;3><p:23>
    >*normal_command@end C1 cond.texi:l42
    >|text_arg:{ifnottex}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:ifnottex}
      >{ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@bye C1
  *argument C1
   {ignorable_leading_space:\\n}
';


$result_texis{'cond_info_no-ifhtml_no-ifinfo_no-iftex'} = '\\input texinfo

@c test conditions

@html
This is html text.
@end html


This is ifnothtml text.

@node Top
@top conditionals

@node chap



This is ifnotinfo text.


@tex
This is tex text.
@end tex


This is ifnottex text.

@bye
';


$result_texts{'cond_info_no-ifhtml_no-ifinfo_no-iftex'} = '


This is ifnothtml text.

conditionals
************




This is ifnotinfo text.




This is ifnottex text.

';

$result_errors{'cond_info_no-ifhtml_no-ifinfo_no-iftex'} = '* W cond.texi:l20|node `chap\' not in menu
 warning: node `chap\' not in menu

';

$result_nodes_list{'cond_info_no-ifhtml_no-ifinfo_no-iftex'} = '1|Top
 associated_section: conditionals
 associated_title_command: conditionals
 node_directions:
  next->chap
2|chap
 node_directions:
  prev->Top
';

$result_sections_list{'cond_info_no-ifhtml_no-ifinfo_no-iftex'} = '1|conditionals
 associated_anchor_command: Top
 associated_node: Top
';

$result_sectioning_root{'cond_info_no-ifhtml_no-ifinfo_no-iftex'} = 'level: -1
list:
 1|conditionals
';

$result_headings_list{'cond_info_no-ifhtml_no-ifinfo_no-iftex'} = '';


$result_converted{'info'}->{'cond_info_no-ifhtml_no-ifinfo_no-iftex'} = Encode::encode('utf-8', 'This is , produced from cond.texi.

This is ifnothtml text.


File: ,  Node: Top,  Next: chap,  Up: (dir)

conditionals
************


File: ,  Node: chap,  Prev: Top

This is ifnotinfo text.

   This is ifnottex text.


Tag Table:
Node: Top61
Node: chap135

End Tag Table


Local Variables:
coding: utf-8
End:
');

1;
