use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'no_monolithic_only_toc_out'} = '*document_root C6
 *before_node_section C2
  *before_beginning C2
   {raw:\\input texinfo @c -*-texinfo-*-\\n}
   {empty_line:\\n}
  *preamble
 *normal_command@node C1 no_monolithic.texi:l3 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
 *normal_command@top C8 no_monolithic.texi:l4 {Not monolithic}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Not monolithic}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:Not monolitic manual}
   *normal_command@footnote C1 no_monolithic.texi:l6
   |global_command_number:{1}
    *brace_arg C3
     {ignorable_delimiter:{}
     *paragraph C1
      {normal_text:my footnote}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *index_entry_command@cindex C1 no_monolithic.texi:l8
  |element_node:{Top}
  |index_entry:I{cp,1}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@menu C3 no_monolithic.texi:l10
   *arguments_line C1
    *line_arg C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 no_monolithic.texi:l11
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{chapter}
     {normal_text:chapter}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 no_monolithic.texi:l12
   |text_arg:{menu}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 no_monolithic.texi:l14 {chapter}
 |node_isindex:{1}
 |node_number:{2}
 |target_identifier:{chapter}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:chapter}
    {ignorable_space_after:\\n}
 *normal_command@chapter C8 no_monolithic.texi:l15 {Chapter}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Chapter}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:Chapter.\\n}
  {empty_line:\\n}
  *normal_command@contents C1 no_monolithic.texi:l19
  |global_command_number:{1}
   *line_following_arg C1
    {ignorable_leading_space:\\n}
  *normal_command@shortcontents C1 no_monolithic.texi:l20
  |global_command_number:{1}
   *line_following_arg C1
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 no_monolithic.texi:l22
  |global_command_number:{1}
  |misc_args:A{cp}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:cp}
    {ignorable_space_after:\\n}
 *normal_command@bye C1
  *line_following_arg C1
   {ignorable_leading_space:\\n}
';


$result_texis{'no_monolithic_only_toc_out'} = '\\input texinfo @c -*-texinfo-*-

@node Top
@top Not monolithic

Not monolitic manual@footnote{my footnote}.

@cindex top

@menu
* chapter::
@end menu

@node chapter
@chapter Chapter

Chapter.

@contents
@shortcontents

@printindex cp
@bye
';


$result_texts{'no_monolithic_only_toc_out'} = 'Not monolithic
**************

Not monolitic manual.


* chapter::

1 Chapter
*********

Chapter.


';

$result_errors{'no_monolithic_only_toc_out'} = '';

$result_nodes_list{'no_monolithic_only_toc_out'} = '1|Top
 associated_section: Not monolithic
 associated_title_command: Not monolithic
 menus:
  chapter
 node_directions:
  next->chapter
2|chapter
 associated_section: 1 Chapter
 associated_title_command: 1 Chapter
 node_directions:
  prev->Top
  up->Top
';

$result_sections_list{'no_monolithic_only_toc_out'} = '1|Not monolithic
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->Chapter
 section_children:
  1|Chapter
2|Chapter
 associated_anchor_command: chapter
 associated_node: chapter
 section_directions:
  up->Not monolithic
 toplevel_directions:
  prev->Not monolithic
  up->Not monolithic
';

$result_sectioning_root{'no_monolithic_only_toc_out'} = 'level: -1
list:
 1|Not monolithic
';

$result_headings_list{'no_monolithic_only_toc_out'} = '';

$result_indices_sort_strings{'no_monolithic_only_toc_out'} = 'cp:
 top
';

$result_converted_sort_strings{'file_html'}->{'no_monolithic_only_toc_out'} = 'cp:
 top
';

1;
