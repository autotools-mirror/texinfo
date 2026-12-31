use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'indices_disable_encoding'} = '*document_root C5
 *before_node_section C2
  *before_beginning C1
   {empty_line:\\n}
  *preamble C2
   *normal_command@set C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:txiindexbackslashignore}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
 *normal_command@node C1 l4 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
 *normal_command@top C2 l5 {top section}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:top section}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l7 {chapter}
 |node_isindex:{1}
 |node_number:{2}
 |target_identifier:{chapter}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:chapter}
    {ignorable_space_after:\\n}
 *normal_command@chapter C22 l8 {Index}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Index}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *index_entry_command@cindex C1 l10
  |element_node:{chapter}
  |index_entry:I{cp,1}
  |index_ignore_chars:{\\}
   *line_arg C5
    {ignorable_leading_space: }
    *normal_command@" C1 l10
     *following_arg C1
      {normal_text:a}
    {normal_text: }
    *normal_command@" C1 l10
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:o}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l11
  |element_node:{chapter}
  |index_entry:I{cp,2}
  |index_ignore_chars:{\\}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:AA}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l12
  |element_node:{chapter}
  |index_entry:I{cp,3}
  |index_ignore_chars:{\\}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:aa}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l13
  |element_node:{chapter}
  |index_entry:I{cp,4}
  |index_ignore_chars:{\\}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:i}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l14
  |element_node:{chapter}
  |index_entry:I{cp,5}
  |index_ignore_chars:{\\}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Z}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l15
  |element_node:{chapter}
  |index_entry:I{cp,6}
  |index_ignore_chars:{\\}
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@^ C1 l15
     *following_arg C1
      {normal_text:i}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *index_entry_command@cindex C1 l17
  |element_node:{chapter}
  |index_entry:I{cp,7}
  |index_ignore_chars:{\\}
   *line_arg C10
    {ignorable_leading_space: }
    *normal_command@math C1 l17
     *brace_arg C5
      {ignorable_delimiter:{}
      {normal_text:a!"}
      *normal_command@@
      {normal_text:b}
      {ignorable_delimiter:}}
    {normal_text: "!}
    *normal_command@@
    {normal_text: }
    *normal_command@" C1 l17
     *following_arg C1
      {normal_text:a}
    {normal_text: }
    *normal_command@" C1 l17
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:o}
      {ignorable_delimiter:}}
    {ignorable_space_after: }
    *normal_command@subentry C1 l17
    |sortas:{a!"@b}
     *line_arg C14
      {ignorable_leading_space: }
      *normal_command@sortas C1 l17
       *brace_arg C5
        {ignorable_delimiter:{}
        {normal_text:a!"}
        *normal_command@@
        {normal_text:b}
        {ignorable_delimiter:}}
      {ignorable_leading_space: }
      {normal_text:sub}
      *normal_command@math C1 l17
       *brace_arg C5
        {ignorable_delimiter:{}
        {normal_text:a!"}
        *normal_command@@
        {normal_text:b}
        {ignorable_delimiter:}}
      {normal_text: sub "!}
      *normal_command@@
      {normal_text: }
      *normal_command@" C1 l17
       *following_arg C1
        {normal_text:a}
      {normal_text: }
      *normal_command@" C1 l17
       *brace_arg C3
        {ignorable_delimiter:{}
        {normal_text:o}
        {ignorable_delimiter:}}
      {ignorable_space_after: }
      *normal_command@seealso C1 l17
       *brace_arg C9
        {ignorable_delimiter:{}
        *normal_command@math C1 l17
         *brace_arg C5
          {ignorable_delimiter:{}
          {normal_text:a!"}
          *normal_command@@
          {normal_text:b}
          {ignorable_delimiter:}}
        {normal_text: "!}
        *normal_command@@
        {normal_text: }
        *normal_command@" C1 l17
         *following_arg C1
          {normal_text:a}
        {normal_text: }
        *normal_command@" C1 l17
         *brace_arg C3
          {ignorable_delimiter:{}
          {normal_text:o}
          {ignorable_delimiter:}}
        {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 l18
  |element_node:{chapter}
  |index_entry:I{cp,8}
  |index_ignore_chars:{\\}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:\\cmd}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l19
  |element_node:{chapter}
  |index_entry:I{cp,9}
  |index_ignore_chars:{\\}
  |sortas:{\\cmd}
   *line_arg C5
    {ignorable_leading_space: }
    {normal_text:totocmd}
    {ignorable_space_after: }
    *normal_command@sortas C1 l19
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:\\cmd}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@clear C1
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:txiindexbackslashignore}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *index_entry_command@cindex C1 l23
  |element_node:{chapter}
  |index_entry:I{cp,10}
   *line_arg C5
    {ignorable_leading_space: }
    {normal_text:\\some\\command for }
    *normal_command@file C1 l23
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:file}
      {ignorable_delimiter:}}
    {ignorable_space_after: }
    *normal_command@c C1
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:comment}
      {ignorable_space_after:\\n}
  {empty_line:\\n}
  *index_entry_command@findex C1 l25
  |element_node:{chapter}
  |index_entry:I{fn,1}
   *line_arg C6
    {ignorable_leading_space: }
    {normal_text:the }
    *normal_command@r C1 l25
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:person}
      {ignorable_delimiter:}}
    {normal_text: index }
    *normal_command@file C1 l25
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:aa}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 l27
  |global_command_number:{1}
  |misc_args:A{cp}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:cp}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 l29
  |global_command_number:{2}
  |misc_args:A{fn}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:fn}
    {ignorable_space_after:\\n}
';


$result_texis{'indices_disable_encoding'} = '
@set txiindexbackslashignore

@node Top
@top top section

@node chapter
@chapter Index

@cindex @"a @"{o}
@cindex AA
@cindex aa
@cindex i
@cindex Z
@cindex @^i

@cindex @math{a!"@@b} "!@@ @"a @"{o} @subentry @sortas{a!"@@b} sub@math{a!"@@b} sub "!@@ @"a @"{o} @seealso{@math{a!"@@b} "!@@ @"a @"{o}}
@cindex \\cmd
@cindex totocmd @sortas{\\cmd}

@clear txiindexbackslashignore

@cindex \\some\\command for @file{file} @c comment

@findex the @r{person} index @file{aa}

@printindex cp

@printindex fn
';


$result_texts{'indices_disable_encoding'} = '
top section
***********

1 Index
*******







';

$result_errors{'indices_disable_encoding'} = '* E l23|misplaced {
 misplaced {

* E l23|misplaced }
 misplaced }

';

$result_nodes_list{'indices_disable_encoding'} = '1|Top
 associated_section: top section
 associated_title_command: top section
 node_directions:
  next->chapter
2|chapter
 associated_section: 1 Index
 associated_title_command: 1 Index
 node_directions:
  prev->Top
  up->Top
';

$result_sections_list{'indices_disable_encoding'} = '1|top section
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->Index
 section_children:
  1|Index
2|Index
 associated_anchor_command: chapter
 associated_node: chapter
 section_directions:
  up->top section
 toplevel_directions:
  prev->top section
  up->top section
';

$result_sectioning_root{'indices_disable_encoding'} = 'level: -1
list:
 1|top section
';

$result_headings_list{'indices_disable_encoding'} = '';

$result_indices_sort_strings{'indices_disable_encoding'} = 'cp:
 \\cmd
 \\some\\command for file
 ä ö
 a!"@b "!@ ä ö, a!"@b
 aa
 AA
 cmd
 i
 î
 Z
fn:
 the person index aa
';


$result_converted{'latex_text'}->{'indices_disable_encoding'} = '
\\begin{document}
\\label{anchor:Top}%
\\Texinfochapter{{Index}}
\\label{anchor:chapter}%

\\index[cp]{a"" o""@"\\""{a} "\\""{o}}%
\\index[cp]{AA@AA}%
\\index[cp]{aa@aa}%
\\index[cp]{i@i}%
\\index[cp]{Z@Z}%
\\index[cp]{i\\^{}@\\^{i}}%

\\index[cp]{a"!"""@b """!"@ a"" o""@$a"!"""@b$ """!"@ "\\""{a} "\\""{o}!a"!"""@b@sub$a"!"""@b$ sub """!"@ "\\""{a} "\\""{o}|seealso{$a!"@b$ "!@ \\"{a} \\"{o}}}%
\\index[cp]{cmd@\\textbackslash{}cmd}%
\\index[cp]{\\textbackslash{}cmd@totocmd}%


\\index[cp]{\\textbackslash{}some\\textbackslash{}command for file@\\textbackslash{}some\\textbackslash{}command for \\texttt{file}}%

\\index[fn]{the person index aa@\\texttt{the \\textnormal{person}\\ index \\texttt{aa}}}%

\\printindex[cp]

\\printindex[fn]
';

1;
