use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'float_and_refs'} = '*document_root C7
 *before_node_section C1
  *preamble
 *normal_command@node C1 l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
 *normal_command@top C2 l2 {top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l4 {chapter}
 |node_number:{2}
 |target_identifier:{chapter}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:chapter}
    {ignorable_space_after:\\n}
 *normal_command@chapter C8 l5 {chapter}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:chapter}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@float C7 l7
  |float_number:{1.1}
  |float_type:{}
  |global_command_number:{1}
  |target_identifier:{no-type}
   *arguments_line C2
    *line_arg C1
     {ignorable_leading_space: }
    *line_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:no type}
     {ignorable_space_after:\\n}
   *paragraph C1
    {normal_text:no type\\n}
   *normal_command@caption C1 l9
    *brace_arg C3
     {ignorable_delimiter:{}
     *paragraph C1
      {normal_text:no type float}
     {ignorable_delimiter:}}
   {ignorable_leading_space:\\n}
   *normal_command@shortcaption C1 l10
    *brace_arg C3
     {ignorable_delimiter:{}
     *paragraph C1
      {normal_text:short no type float}
     {ignorable_delimiter:}}
   {ignorable_leading_space:\\n}
   *normal_command@end C1 l11
   |text_arg:{float}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:float}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@float C7 l13
  |float_number:{1.1}
  |float_type:{Thing}
  |global_command_number:{2}
  |target_identifier:{with-type}
   *arguments_line C2
    *line_arg C2
     {ignorable_leading_space: }
     {normal_text:Thing}
    *line_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:with type}
     {ignorable_space_after:\\n}
   *paragraph C1
    {normal_text:Something with\\n}
   *normal_command@caption C1 l15
    *brace_arg C3
     {ignorable_delimiter:{}
     *paragraph C1
      {normal_text:with type float}
     {ignorable_delimiter:}}
   {ignorable_leading_space:\\n}
   *normal_command@shortcaption C1 l16
    *brace_arg C3
     {ignorable_delimiter:{}
     *paragraph C1
      {normal_text:short with type float}
     {ignorable_delimiter:}}
   {ignorable_leading_space:\\n}
   *normal_command@end C1 l17
   |text_arg:{float}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:float}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@float C7 l19
  |float_number:{1.1}
  |float_type:{Figure}
  |global_command_number:{3}
  |target_identifier:{my-figure}
   *arguments_line C2
    *line_arg C2
     {ignorable_leading_space: }
     {normal_text:Figure}
    *line_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:my figure}
     {ignorable_space_after:\\n}
   *paragraph C1
    {normal_text:In figure\\n}
   *normal_command@caption C1 l21
    *brace_arg C3
     {ignorable_delimiter:{}
     *paragraph C1
      {normal_text:caption for figure}
     {ignorable_delimiter:}}
   {ignorable_leading_space:\\n}
   *normal_command@shortcaption C1 l22
    *brace_arg C3
     {ignorable_delimiter:{}
     *paragraph C1
      {normal_text:short caption for figure}
     {ignorable_delimiter:}}
   {ignorable_leading_space:\\n}
   *normal_command@end C1 l23
   |text_arg:{float}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:float}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@chapter C8 l25 {refs}
 |section_heading_number:{2}
 |section_level:{1}
 |section_number:{3}
 |target_identifier:{refs}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:refs}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C10
   *normal_command@xref C1 l27
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{no-type}
     {ignorable_delimiter:{}
     {normal_text:no type}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@xref C2 l28
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{no-type}
     {ignorable_delimiter:{}
     {normal_text:no type}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:two}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@xref C3 l29
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{no-type}
     {ignorable_delimiter:{}
     {normal_text:no type}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:two}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:three}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@xref C4 l30
    *brace_arg C2
    |node_content:A{1|1}
     {ignorable_delimiter:{}
     {normal_text:no type}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:two}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:three}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:four}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@xref C5 l31
    *brace_arg C2
    |node_content:A{1|1}
     {ignorable_delimiter:{}
     {normal_text:no type}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:two}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:three}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:four}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:five}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *paragraph C10
   *normal_command@xref C1 l33
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{with-type}
     {ignorable_delimiter:{}
     {normal_text:with type}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@xref C2 l34
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{with-type}
     {ignorable_delimiter:{}
     {normal_text:with type}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:two}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@xref C3 l35
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{with-type}
     {ignorable_delimiter:{}
     {normal_text:with type}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:two}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:three}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@xref C4 l36
    *brace_arg C2
    |node_content:A{1|1}
     {ignorable_delimiter:{}
     {normal_text:with type}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:two}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:three}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:four}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@xref C5 l37
    *brace_arg C2
    |node_content:A{1|1}
     {ignorable_delimiter:{}
     {normal_text:with type}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:two}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:three}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:four}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:five}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *paragraph C10
   *normal_command@xref C1 l39
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{my-figure}
     {ignorable_delimiter:{}
     {normal_text:my figure}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@xref C2 l40
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{my-figure}
     {ignorable_delimiter:{}
     {normal_text:my figure}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:two}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@xref C3 l41
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{my-figure}
     {ignorable_delimiter:{}
     {normal_text:my figure}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:two}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:three}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@xref C4 l42
    *brace_arg C2
    |node_content:A{1|1}
     {ignorable_delimiter:{}
     {normal_text:my figure}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:two}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:three}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:four}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@xref C5 l43
    *brace_arg C2
    |node_content:A{1|1}
     {ignorable_delimiter:{}
     {normal_text:my figure}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:two}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:three}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:four}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:five}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
 *normal_command@chapter C6 l45 {lists}
 |section_heading_number:{3}
 |section_level:{1}
 |section_number:{4}
 |target_identifier:{lists}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:lists}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@listoffloats C1 l47
  |float_type:{}
  |global_command_number:{1}
   *line_arg C1
    {ignorable_leading_space: \\n}
  *normal_command@listoffloats C1 l48
  |float_type:{Figure}
  |global_command_number:{2}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Figure}
    {ignorable_space_after:\\n}
  *normal_command@listoffloats C1 l49
  |float_type:{Thing}
  |global_command_number:{3}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Thing}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
';


$result_texis{'float_and_refs'} = '@node Top
@top top

@node chapter
@chapter chapter

@float , no type
no type
@caption{no type float}
@shortcaption{short no type float}
@end float

@float Thing, with type
Something with
@caption{with type float}
@shortcaption{short with type float}
@end float

@float Figure, my figure
In figure
@caption{caption for figure}
@shortcaption{short caption for figure}
@end float

@chapter refs

@xref{no type}.
@xref{no type, two}.
@xref{no type, two, three}.
@xref{no type, two, three, four}.
@xref{no type, two, three, four, five}.

@xref{with type}.
@xref{with type, two}.
@xref{with type, two, three}.
@xref{with type, two, three, four}.
@xref{with type, two, three, four, five}.

@xref{my figure}.
@xref{my figure, two}.
@xref{my figure, two, three}.
@xref{my figure, two, three, four}.
@xref{my figure, two, three, four, five}.

@chapter lists

@listoffloats 
@listoffloats Figure
@listoffloats Thing

';


$result_texts{'float_and_refs'} = 'top
***

1 chapter
*********

no type
no type

Thing, with type
Something with

Figure, my figure
In figure

2 refs
******

no type.
no type.
no type.
no type.
no type.

with type.
with type.
with type.
with type.
with type.

my figure.
my figure.
my figure.
my figure.
my figure.

3 lists
*******


';

$result_errors{'float_and_refs'} = '';

$result_floats{'float_and_refs'} = ': 1
 F1.1: {no-type}
  S: short no type float
  C: no type float
Figure: 1
 F1.1: {my-figure}
  S: short caption for figure
  C: caption for figure
Thing: 1
 F1.1: {with-type}
  S: short with type float
  C: with type float
';

$result_nodes_list{'float_and_refs'} = '1|Top
 associated_section: top
 associated_title_command: top
 node_directions:
  next->chapter
2|chapter
 associated_section: 1 chapter
 associated_title_command: 1 chapter
 node_directions:
  prev->Top
  up->Top
';

$result_sections_list{'float_and_refs'} = '1|top
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->chapter
 section_children:
  1|chapter
  2|refs
  3|lists
2|chapter
 associated_anchor_command: chapter
 associated_node: chapter
 section_directions:
  next->refs
  up->top
 toplevel_directions:
  next->refs
  prev->top
  up->top
3|refs
 section_directions:
  next->lists
  prev->chapter
  up->top
 toplevel_directions:
  next->lists
  prev->chapter
  up->top
4|lists
 section_directions:
  prev->refs
  up->top
 toplevel_directions:
  prev->refs
  up->top
';

$result_sectioning_root{'float_and_refs'} = 'level: -1
list:
 1|top
';

$result_headings_list{'float_and_refs'} = '';


$result_converted{'latex_text'}->{'float_and_refs'} = '\\begin{document}
\\label{anchor:Top}%
\\Texinfochapter{{chapter}}
\\label{anchor:chapter}%

\\begin{TexinfoFloat}
no type
\\caption[short no type float]{no type float}
\\label{anchor:no-type}%
\\end{TexinfoFloat}

\\begin{TexinfoFloatThing}
Something with
\\caption[short with type float]{with type float}
\\label{anchor:with-type}%
\\end{TexinfoFloatThing}

\\begin{figure}
In figure
\\caption[short caption for figure]{caption for figure}
\\label{anchor:my-figure}%
\\end{figure}

\\Texinfochapter{{refs}}
\\label{anchor:refs}%

See \\hyperref[anchor:no-type]{\\ref*{anchor:no-type}}.
See \\hyperref[anchor:no-type]{\\ref*{anchor:no-type}}.
See \\hyperref[anchor:no-type]{three}.
See Section ``three\'\' in \\texttt{four}.
See Section ``three\'\' in \\textsl{five}.

See \\hyperref[anchor:with-type]{Thing~\\ref*{anchor:with-type}}.
See \\hyperref[anchor:with-type]{Thing~\\ref*{anchor:with-type}}.
See \\hyperref[anchor:with-type]{three}.
See Section ``three\'\' in \\texttt{four}.
See Section ``three\'\' in \\textsl{five}.

See \\hyperref[anchor:my-figure]{Figure~\\ref*{anchor:my-figure}}.
See \\hyperref[anchor:my-figure]{Figure~\\ref*{anchor:my-figure}}.
See \\hyperref[anchor:my-figure]{three}.
See Section ``three\'\' in \\texttt{four}.
See Section ``three\'\' in \\textsl{five}.

\\Texinfochapter{{lists}}
\\label{anchor:lists}%

\\listof{TexinfoFloat}{}
\\listoffigures
\\listof{TexinfoFloatThing}{}

';

1;
