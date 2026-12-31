use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'epub_metadata'} = '*document_root C5
 *before_node_section C1
  *preamble C2
   *normal_command@documentinfo C4 l1
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *normal_command@title C1 l2
    >SOURCEMARKS
    >expanded_conditional_command<start;1>
     >*normal_command@ifepub C1 l3
      >*arguments_line C1
       >*argument C1
        >{ignorable_leading_space:\\n}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:The Title}
      {ignorable_leading_space:\\n}
    *normal_command@html C3 l4
    >SOURCEMARKS
    >expanded_conditional_command<end;1>
     >*normal_command@end C1 l17
     >|text_arg:{ifepub}
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:ifepub}
       >{ignorable_leading_space:\\n}
    >ignored_conditional_block<1>
     >*normal_command@ifnotepub C5 l18
      >*arguments_line C1
       >*argument C1
        >{ignorable_leading_space:\\n}
      >{raw:@html\\n}
      >{raw:<meta name="creator" content="Some Body" />\\n}
      >{raw:@end html\\n}
      >*normal_command@end C1 l22
      >|text_arg:{ifnotepub}
       >*argument C3
        >{ignorable_leading_space: }
        >{normal_text:ifnotepub}
        >{ignorable_leading_space:\\n}
     *arguments_line C1
      *argument C1
       {ignorable_leading_space:\\n}
     *rawpreformatted C11
      {normal_text:   <dc:creator\\n}
      {normal_text:       id="creator">\\n}
      {normal_text:      Some Body\\n}
      {normal_text:   </dc:creator>\\n}
      {normal_text:   <meta\\n}
      {normal_text:       refines="#creator"\\n}
      {normal_text:       property="role"\\n}
      {normal_text:       scheme="marc:relators"\\n}
      {normal_text:       id="role">\\n}
      {normal_text:      aut\\n}
      {normal_text:   </meta>\\n}
     *normal_command@end C1 l16
     |text_arg:{html}
      *argument C3
       {ignorable_leading_space: }
       {normal_text:html}
       {ignorable_leading_space:\\n}
    *normal_command@end C1 l23
    |text_arg:{documentinfo}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:documentinfo}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
 *normal_command@node C1 l25 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C2 l26 {top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l28 {chapter}
 |node_number:{2}
 |target_identifier:{chapter}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chapter}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C1 l29 {Chap}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Chap}
    {ignorable_leading_space:\\n}
';


$result_texis{'epub_metadata'} = '@documentinfo
@title The Title
@html
   <dc:creator
       id="creator">
      Some Body
   </dc:creator>
   <meta
       refines="#creator"
       property="role"
       scheme="marc:relators"
       id="role">
      aut
   </meta>
@end html
@end documentinfo

@node Top
@top top

@node chapter
@chapter Chap
';


$result_texts{'epub_metadata'} = '
top
***

1 Chap
******
';

$result_errors{'epub_metadata'} = '';

$result_nodes_list{'epub_metadata'} = '1|Top
 associated_section: top
 associated_title_command: top
 node_directions:
  next->chapter
2|chapter
 associated_section: 1 Chap
 associated_title_command: 1 Chap
 node_directions:
  prev->Top
  up->Top
';

$result_sections_list{'epub_metadata'} = '1|top
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->Chap
 section_children:
  1|Chap
2|Chap
 associated_anchor_command: chapter
 associated_node: chapter
 section_directions:
  up->top
 toplevel_directions:
  prev->top
  up->top
';

$result_sectioning_root{'epub_metadata'} = 'level: -1
list:
 1|top
';

$result_headings_list{'epub_metadata'} = '';

1;
