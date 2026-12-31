use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'combined_fonts'} = '*document_root C5
 *before_node_section C1
  *preamble C2
   *normal_command@setfilename C1 l1
   |text_arg:{combined_fonts.info}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:combined_fonts.info}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
 *normal_command@node C1 l3 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
 *normal_command@top C2 l4 {top section}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:top section}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l6 {chapter}
 |node_number:{2}
 |target_identifier:{chapter}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:chapter}
    {ignorable_space_after:\\n}
 *normal_command@chapter C15 l7 {chapter}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:chapter}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C12
   *normal_command@code C1 l9
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:c--ode}
     {ignorable_delimiter:}}
   {normal_text:, }
   *normal_command@dfn C1 l9
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:d--fn}
     {ignorable_delimiter:}}
   {normal_text:, }
   *normal_command@var C1 l9
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:v--ar}
     {ignorable_delimiter:}}
   {normal_text:, }
   *normal_command@strong C1 l9
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:s--trong}
     {ignorable_delimiter:}}
   {normal_text:, }
   *normal_command@kbd C1 l9
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:k--bd}
     {ignorable_delimiter:}}
   {normal_text:, }
   *normal_command@samp C1 l9
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:s--amp}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *paragraph C12
   *normal_command@code C1 l11
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@dfn C1 l11
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:d--fn in code}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@var C1 l12
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@code C1 l12
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:c--ode in var}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@code C1 l13
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@var C1 l13
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:v--ar in code}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@strong C1 l14
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@kbd C1 l14
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:k--bd in strong}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@samp C1 l15
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@strong C1 l15
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:s--trong in samp}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@strong C1 l16
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@samp C1 l16
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:s--amp in strong}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@cite C1 l18
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:c--ite}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C4
   *normal_command@code C1 l20
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@cite C1 l20
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:c--ite in code}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@cite C1 l21
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@code C1 l21
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:c--ode in cite}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C8
   *normal_command@code C1 l23
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:c--ode}
     {ignorable_delimiter:}}
   {normal_text: }
   *normal_command@slanted C1 l23
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:s--lanted}
     {ignorable_delimiter:}}
   {normal_text: }
   *normal_command@b C1 l23
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:b--}
     {ignorable_delimiter:}}
   {normal_text: }
   *normal_command@t C1 l23
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:t--}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C16
   *normal_command@code C1 l25
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@slanted C1 l25
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:s--lanted in code}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@slanted C1 l26
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@code C1 l26
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:c--ode in slanted}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@b C1 l27
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@slanted C1 l27
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:s--lanted in b}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@slanted C1 l28
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@b C1 l28
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:b-- in slanted}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@t C1 l29
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@slanted C1 l29
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:s--lanted in t}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@slanted C1 l30
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@t C1 l30
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:t-- in slanted}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@t C1 l31
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@var C1 l31
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:v--ar in t}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@var C1 l32
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@t C1 l32
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:t-- in var}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *normal_command@example C3 l34
   *arguments_line C1
    *line_arg C1
     {ignorable_leading_space:\\n}
   *preformatted C4
    *normal_command@var C1 l35
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:v--ar in example}
      {ignorable_delimiter:}}
    {normal_text:\\n}
    *normal_command@cite C1 l36
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:c--ite in example}
      {ignorable_delimiter:}}
    {normal_text:\\n}
   *normal_command@end C1 l37
   |text_arg:{example}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_space_after:\\n}
';


$result_texis{'combined_fonts'} = '@setfilename combined_fonts.info

@node Top
@top top section

@node chapter
@chapter chapter

@code{c--ode}, @dfn{d--fn}, @var{v--ar}, @strong{s--trong}, @kbd{k--bd}, @samp{s--amp}.

@code{@dfn{d--fn in code}}
@var{@code{c--ode in var}}
@code{@var{v--ar in code}}
@strong{@kbd{k--bd in strong}}
@samp{@strong{s--trong in samp}}
@strong{@samp{s--amp in strong}}

@cite{c--ite}

@code{@cite{c--ite in code}}
@cite{@code{c--ode in cite}}

@code{c--ode} @slanted{s--lanted} @b{b--} @t{t--}

@code{@slanted{s--lanted in code}}
@slanted{@code{c--ode in slanted}}
@b{@slanted{s--lanted in b}}
@slanted{@b{b-- in slanted}}
@t{@slanted{s--lanted in t}}
@slanted{@t{t-- in slanted}}
@t{@var{v--ar in t}}
@var{@t{t-- in var}}

@example
@var{v--ar in example}
@cite{c--ite in example}
@end example
';


$result_texts{'combined_fonts'} = '
top section
***********

1 chapter
*********

c--ode, d-fn, v-ar, s-trong, k--bd, s--amp.

d--fn in code
c--ode in var
v--ar in code
k--bd in strong
s--trong in samp
s--amp in strong

c-ite

c--ite in code
c--ode in cite

c--ode s-lanted b- t--

s--lanted in code
c--ode in slanted
s-lanted in b
b- in slanted
s--lanted in t
t-- in slanted
v--ar in t
t-- in var

v--ar in example
c--ite in example
';

$result_errors{'combined_fonts'} = '';

$result_nodes_list{'combined_fonts'} = '1|Top
 associated_section: top section
 associated_title_command: top section
 node_directions:
  next->chapter
2|chapter
 associated_section: 1 chapter
 associated_title_command: 1 chapter
 node_directions:
  prev->Top
  up->Top
';

$result_sections_list{'combined_fonts'} = '1|top section
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->chapter
 section_children:
  1|chapter
2|chapter
 associated_anchor_command: chapter
 associated_node: chapter
 section_directions:
  up->top section
 toplevel_directions:
  prev->top section
  up->top section
';

$result_sectioning_root{'combined_fonts'} = 'level: -1
list:
 1|top section
';

$result_headings_list{'combined_fonts'} = '';

1;
