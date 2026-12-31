use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'htmlxref_no_urlprefix_first'} = '*document_root C5
 *before_node_section C1
  *preamble
 *normal_command@node C1 l1 {top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:top}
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
 *normal_command@node C1 l4 {chap}
 |node_number:{2}
 |target_identifier:{chap}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chap}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C6 l5 {Chap}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Chap}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@xref C4 l7
    *argument C1
     {ignorable_delimiter:{}
    *argument C1
     {ignorable_delimiter:,}
    *argument C1
     {ignorable_delimiter:,}
    *argument C3
     {ignorable_delimiter:,}
     {normal_text:manual}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@xref C4 l9
    *argument C1
     {ignorable_delimiter:{}
    *argument C1
     {ignorable_delimiter:,}
    *argument C1
     {ignorable_delimiter:,}
    *argument C3
     {ignorable_delimiter:,}
     {normal_text:manual2}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
';


$result_texis{'htmlxref_no_urlprefix_first'} = '@node top
@top top

@node chap
@chapter Chap

@xref{,,,manual}.

@xref{,,,manual2}.

';


$result_texts{'htmlxref_no_urlprefix_first'} = 'top
***

1 Chap
******

.

.

';

$result_errors{'htmlxref_no_urlprefix_first'} = '';

$result_nodes_list{'htmlxref_no_urlprefix_first'} = '1|top
 associated_section: top
 associated_title_command: top
 node_directions:
  next->chap
2|chap
 associated_section: 1 Chap
 associated_title_command: 1 Chap
 node_directions:
  prev->top
  up->top
';

$result_sections_list{'htmlxref_no_urlprefix_first'} = '1|top
 associated_anchor_command: top
 associated_node: top
 toplevel_directions:
  next->Chap
 section_children:
  1|Chap
2|Chap
 associated_anchor_command: chap
 associated_node: chap
 section_directions:
  up->top
 toplevel_directions:
  prev->top
  up->top
';

$result_sectioning_root{'htmlxref_no_urlprefix_first'} = 'level: -1
list:
 1|top
';

$result_headings_list{'htmlxref_no_urlprefix_first'} = '';

1;
