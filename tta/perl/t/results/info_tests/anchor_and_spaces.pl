use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'anchor_and_spaces'} = '*document_root C3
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
 *normal_command@top C7 l2 {Element}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Element}
    {ignorable_leading_space:\\n}
  *normal_command@anchor C1 l3
  |target_identifier:{anchor-0}
   *argument C3
    {ignorable_delimiter:{}
    {normal_text:anchor 0}
    {ignorable_delimiter:}}
  {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:Now }
   *normal_command@anchor C1 l5
   |target_identifier:{anchor1}
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:anchor1}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:No space}
   *normal_command@anchor C1 l7
   |target_identifier:{anchor2}
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:anchor2}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'anchor_and_spaces'} = '@node Top
@top Element
@anchor{anchor 0}

Now @anchor{anchor1}.

No space@anchor{anchor2}.
';


$result_texts{'anchor_and_spaces'} = 'Element
*******

Now .

No space.
';

$result_errors{'anchor_and_spaces'} = '';

$result_nodes_list{'anchor_and_spaces'} = '1|Top
 associated_section: Element
 associated_title_command: Element
';

$result_sections_list{'anchor_and_spaces'} = '1|Element
 associated_anchor_command: Top
 associated_node: Top
';

$result_sectioning_root{'anchor_and_spaces'} = 'level: -1
list:
 1|Element
';

$result_headings_list{'anchor_and_spaces'} = '';


$result_converted{'info'}->{'anchor_and_spaces'} = Encode::encode('utf-8', 'This is , produced from .


File: ,  Node: Top,  Up: (dir)

Element
*******

Now .

   No space.


Tag Table:
Node: Top27
Ref: anchor 078
Ref: anchor181
Ref: anchor296

End Tag Table


Local Variables:
coding: utf-8
End:
');

1;
