use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'anchor_in_chapter_no_node'} = '*document_root C4
 *before_node_section C1
  *preamble
 *normal_command@node C1 l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C2 l2 {top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@chapter C1 l4 {Chapter @anchor{point} after anchor}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
 |target_identifier:{Chapter-after-anchor}
  *arguments_line C1
   *argument C6
    {ignorable_leading_space: }
    {normal_text:Chapter }
    *normal_command@anchor C1 l4
    |target_identifier:{point}
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:point}
      {ignorable_delimiter:}}
    {ignorable_leading_space: }
    {normal_text:after anchor}
    {ignorable_leading_space:\\n}
';


$result_texis{'anchor_in_chapter_no_node'} = '@node Top
@top top

@chapter Chapter @anchor{point} after anchor
';


$result_texts{'anchor_in_chapter_no_node'} = 'top
***

1 Chapter after anchor
**********************
';

$result_errors{'anchor_in_chapter_no_node'} = '* W l4|@anchor should not appear on @chapter line
 warning: @anchor should not appear on @chapter line

';

$result_nodes_list{'anchor_in_chapter_no_node'} = '1|Top
 associated_section: top
 associated_title_command: top
';

$result_sections_list{'anchor_in_chapter_no_node'} = '1|top
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->Chapter @anchor{point} after anchor
 section_children:
  1|Chapter @anchor{point} after anchor
2|Chapter @anchor{point} after anchor
 section_directions:
  up->top
 toplevel_directions:
  prev->top
  up->top
';

$result_sectioning_root{'anchor_in_chapter_no_node'} = 'level: -1
list:
 1|top
';

$result_headings_list{'anchor_in_chapter_no_node'} = '';


$result_converted{'info'}->{'anchor_in_chapter_no_node'} = Encode::encode('utf-8', 'This is , produced from .


File: ,  Node: Top,  Up: (dir)

top
***

1 Chapter after anchor
**********************


Tag Table:
Node: Top27
Ref: Chapter after anchor70
Ref: point79

End Tag Table


Local Variables:
coding: utf-8
End:
');

1;
