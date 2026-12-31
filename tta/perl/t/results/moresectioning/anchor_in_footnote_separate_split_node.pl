use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'anchor_in_footnote_separate_split_node'} = '*document_root C5
 *before_node_section C1
  *preamble C1
   *normal_command@footnotestyle C1 l1
   |misc_args:A{separate}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:separate}
     {ignorable_leading_space:\\n}
 *normal_command@node C1 l2 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C6 l3 {Top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:In top node}
   *normal_command@footnote C1 l5
   |global_command_number:{1}
    *argument C3
     {ignorable_delimiter:{}
     *paragraph C3
      {normal_text:in footnote\\n}
      *normal_command@anchor C1 l6
      |target_identifier:{Anchor-in-footnote}
       *argument C3
        {ignorable_delimiter:{}
        {normal_text:Anchor in footnote}
        {ignorable_delimiter:}}
      {normal_text:.\\n}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *normal_command@menu C3 l9
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l10
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{chapter}
     {normal_text:chapter}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 l11
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l13 {chapter}
 |node_number:{2}
 |target_identifier:{chapter}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chapter}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C3 l14 {Chap}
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
   *normal_command@ref C1 l16
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{Anchor-in-footnote}
     {ignorable_delimiter:{}
     {normal_text:Anchor in footnote}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'anchor_in_footnote_separate_split_node'} = '@footnotestyle separate
@node Top
@top Top

In top node@footnote{in footnote
@anchor{Anchor in footnote}.
}

@menu
* chapter::
@end menu

@node chapter
@chapter Chap

@ref{Anchor in footnote}.
';


$result_texts{'anchor_in_footnote_separate_split_node'} = 'Top
***

In top node

* chapter::

1 Chap
******

Anchor in footnote.
';

$result_errors{'anchor_in_footnote_separate_split_node'} = '';

$result_nodes_list{'anchor_in_footnote_separate_split_node'} = '1|Top
 associated_section: Top
 associated_title_command: Top
 menus:
  chapter
 node_directions:
  next->chapter
2|chapter
 associated_section: 1 Chap
 associated_title_command: 1 Chap
 node_directions:
  prev->Top
  up->Top
';

$result_sections_list{'anchor_in_footnote_separate_split_node'} = '1|Top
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
  up->Top
 toplevel_directions:
  prev->Top
  up->Top
';

$result_sectioning_root{'anchor_in_footnote_separate_split_node'} = 'level: -1
list:
 1|Top
';

$result_headings_list{'anchor_in_footnote_separate_split_node'} = '';

1;
