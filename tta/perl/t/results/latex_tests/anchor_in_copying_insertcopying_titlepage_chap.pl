use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'anchor_in_copying_insertcopying_titlepage_chap'} = '*document_root C5
 *before_node_section C1
  *preamble C4
   *normal_command@copying C3 l1
    *arguments_line C1
     *line_arg C1
      {ignorable_leading_space:\\n}
    *paragraph C3
     {normal_text:Cop. }
     *normal_command@anchor C1 l2
     |target_identifier:{a-in-copying}
      *brace_arg C3
      |element_region:{copying}
       {ignorable_delimiter:{}
       {normal_text:a in copying}
       {ignorable_delimiter:}}
     {normal_text:. Ying.\\n}
    *normal_command@end C1 l3
    |text_arg:{copying}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:copying}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@titlepage C6 l5
    *arguments_line C1
     *line_arg C1
      {ignorable_leading_space:\\n}
    *normal_command@title C1 l6
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:Manual}
      {ignorable_space_after:\\n}
    {empty_line:\\n}
    *normal_command@page C1
     *line_following_arg C1
      {ignorable_leading_space:\\n}
    *normal_command@insertcopying C1 l9
    |global_command_number:{1}
     *line_following_arg C1
      {ignorable_leading_space:\\n}
    *normal_command@end C1 l10
    |text_arg:{titlepage}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:titlepage}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
 *normal_command@node C1 l12 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
 *normal_command@top C2 l13 {top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l15 {Chapter}
 |node_number:{2}
 |target_identifier:{Chapter}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Chapter}
    {ignorable_space_after:\\n}
 *normal_command@chapter C7 l16 {Chap}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Chap}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@pxref C1 l18
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{a-in-copying}
     {ignorable_delimiter:{}
     {normal_text:a in copying}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *normal_command@insertcopying C1 l20
  |global_command_number:{2}
   *line_following_arg C1
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@pxref C1 l22
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{a-in-copying}
     {ignorable_delimiter:{}
     {normal_text:a in copying}
     {ignorable_delimiter:}}
   {normal_text:\\n}
';


$result_texis{'anchor_in_copying_insertcopying_titlepage_chap'} = '@copying
Cop. @anchor{a in copying}. Ying.
@end copying

@titlepage
@title Manual

@page
@insertcopying
@end titlepage

@node Top
@top top

@node Chapter
@chapter Chap

@pxref{a in copying}

@insertcopying

@pxref{a in copying}
';


$result_texts{'anchor_in_copying_insertcopying_titlepage_chap'} = '

top
***

1 Chap
******

a in copying


a in copying
';

$result_errors{'anchor_in_copying_insertcopying_titlepage_chap'} = '';

$result_nodes_list{'anchor_in_copying_insertcopying_titlepage_chap'} = '1|Top
 associated_section: top
 associated_title_command: top
 node_directions:
  next->Chapter
2|Chapter
 associated_section: 1 Chap
 associated_title_command: 1 Chap
 node_directions:
  prev->Top
  up->Top
';

$result_sections_list{'anchor_in_copying_insertcopying_titlepage_chap'} = '1|top
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->Chap
 section_children:
  1|Chap
2|Chap
 associated_anchor_command: Chapter
 associated_node: Chapter
 section_directions:
  up->top
 toplevel_directions:
  prev->top
  up->top
';

$result_sectioning_root{'anchor_in_copying_insertcopying_titlepage_chap'} = 'level: -1
list:
 1|top
';

$result_headings_list{'anchor_in_copying_insertcopying_titlepage_chap'} = '';


$result_converted{'latex_text'}->{'anchor_in_copying_insertcopying_titlepage_chap'} = '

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
{\\raggedright {\\huge \\bfseries Manual}}
\\vskip 4pt \\hrule height 4pt width \\hsize \\vskip 4pt

\\vskip4pt \\hrule height 2pt width \\hsize
  \\vskip\\titlepagebottomglue
\\endgroup
\\newpage{}%
\\phantom{blabla}%
Cop. \\label{anchor:a-in-copying}%
. Ying.
\\end{titlepage}
\\mainmatter
\\pagestyle{single}%
\\label{anchor:Top}%
\\Texinfochapter{{Chap}}
\\label{anchor:Chapter}%

see \\hyperref[anchor:a-in-copying]{[a in copying], page~\\pageref*{anchor:a-in-copying}}

Cop. \\label{anchor:a-in-copying}%
. Ying.

see \\hyperref[anchor:a-in-copying]{[a in copying], page~\\pageref*{anchor:a-in-copying}}
';

1;
