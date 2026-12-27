use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'titlepage_classical'} = '*document_root C5
 *before_node_section C1
  *preamble C4
   *normal_command@copying C3 l1
    *arguments_line C1
     *line_arg C1
      {ignorable_leading_space:\\n}
    *paragraph C1
     {normal_text:in Copying\\n}
    *normal_command@end C1 l3
    |text_arg:{copying}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:copying}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@titlepage C13 l5
    *arguments_line C1
     *line_arg C1
      {ignorable_leading_space:\\n}
    *normal_command@title C1 l6
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:Some manual tested}
      {ignorable_space_after:\\n}
    *normal_command@subtitle C1 l7
    |global_command_number:{1}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:Subtitle manual tested}
      {ignorable_space_after:\\n}
    *normal_command@subtitle C1 l8
    |global_command_number:{2}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:Subtitle 2 manual tested}
      {ignorable_space_after:\\n}
    *normal_command@author C1 l9
    |global_command_number:{1}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:First author}
      {ignorable_space_after:\\n}
    *normal_command@author C1 l10
    |global_command_number:{2}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:Second author}
      {ignorable_space_after:\\n}
    {empty_line:\\n}
    *normal_command@page C1
     *line_following_arg C1
      {ignorable_leading_space:\\n}
    *normal_command@c C1
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:The following two commands start the copyright page.}
      {ignorable_space_after:\\n}
    *normal_command@page C1
     *line_following_arg C1
      {ignorable_leading_space:\\n}
    *normal_command@vskip C1
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:0pt plus 1filll}
      {ignorable_space_after:\\n}
    *normal_command@insertcopying C1 l16
    |global_command_number:{1}
     *line_following_arg C1
      {ignorable_leading_space:\\n}
    *normal_command@end C1 l17
    |text_arg:{titlepage}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:titlepage}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
 *normal_command@node C1 l19 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
 *normal_command@top C2 l20 {section top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:section top}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l22 {chapter}
 |node_number:{2}
 |target_identifier:{chapter}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:chapter}
    {ignorable_space_after:\\n}
 *normal_command@chapter C4 l23 {Chapter}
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
   {normal_text:In chapter\\n}
  {empty_line:\\n}
';


$result_texis{'titlepage_classical'} = '@copying
in Copying
@end copying

@titlepage
@title Some manual tested
@subtitle Subtitle manual tested
@subtitle Subtitle 2 manual tested
@author First author
@author Second author

@page
@c The following two commands start the copyright page.
@page
@vskip 0pt plus 1filll
@insertcopying
@end titlepage

@node Top
@top section top

@node chapter
@chapter Chapter

In chapter

';


$result_texts{'titlepage_classical'} = '

section top
***********

1 Chapter
*********

In chapter

';

$result_errors{'titlepage_classical'} = '';

$result_nodes_list{'titlepage_classical'} = '1|Top
 associated_section: section top
 associated_title_command: section top
 node_directions:
  next->chapter
2|chapter
 associated_section: 1 Chapter
 associated_title_command: 1 Chapter
 node_directions:
  prev->Top
  up->Top
';

$result_sections_list{'titlepage_classical'} = '1|section top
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
  up->section top
 toplevel_directions:
  prev->section top
  up->section top
';

$result_sectioning_root{'titlepage_classical'} = 'level: -1
list:
 1|section top
';

$result_headings_list{'titlepage_classical'} = '';


$result_converted{'latex_text'}->{'titlepage_classical'} = '

\\begin{document}

\\frontmatter
\\pagestyle{empty}%
\\begin{titlepage}
\\begingroup
\\newskip\\titlepagetopglue \\titlepagetopglue = 1.5in
\\newskip\\titlepagebottomglue \\titlepagebottomglue = 2pc
\\setlength{\\parindent}{0pt}
% Leave some space at the very top of the page.
    \\vglue\\titlepagetopglue
{\\raggedright {\\huge \\bfseries Some manual tested}}
\\vskip 4pt \\hrule height 4pt width \\hsize \\vskip 4pt
\\rightline{Subtitle manual tested}
\\rightline{Subtitle 2 manual tested}
\\vskip 0pt plus 1filll
\\leftline{\\Large \\bfseries First author}%
\\leftline{\\Large \\bfseries Second author}%

\\vskip4pt \\hrule height 2pt width \\hsize
  \\vskip\\titlepagebottomglue
\\endgroup
\\newpage{}%
\\phantom{blabla}%
\\newpage{}%
\\phantom{blabla}%
\\vskip 0pt plus 1filll
in Copying
\\end{titlepage}
\\mainmatter
\\pagestyle{single}%
\\label{anchor:Top}%
\\Texinfochapter{{Chapter}}
\\label{anchor:chapter}%

In chapter

';

1;
