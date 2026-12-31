use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'value_expansion_in_include'} = '*document_root C3
 *before_node_section C1
  *preamble C9
   *normal_command@set C2
    *line_following_arg C2
     {ignorable_leading_space: }
     {raw:testvar}
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:incl-incl.txi}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:test - in the variable name, and concatenation of text after.}
     {ignorable_space_after:\\n}
   *normal_command@set C2
    *line_following_arg C2
     {ignorable_leading_space: }
     {raw:test-var}
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:incl-incl.tx}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:test - in the variable name, and concatenation of text before and after.}
     {ignorable_space_after:\\n}
   *normal_command@set C2
    *line_following_arg C2
     {ignorable_leading_space: }
     {raw:test_var}
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:ncl-incl.tx}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   {empty_line:\\n}
 *normal_command@node C1 l10 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
 *normal_command@node C18 l11 {chap}
 |node_number:{2}
 |target_identifier:{chap}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:chap}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C4
   {normal_text:testvar include: }
   >SOURCEMARKS
   >include<start;1><p:17>
    >*normal_command@include C1 l13
    >|text_arg:{incl-incl.txi}
     >*line_arg C3
      >{ignorable_leading_space: }
      >>SOURCEMARKS
      >>value_expansion<start;1><p:1>{incl-incl.txi}
       >>*normal_command@value C1
        >>*brace_arg C3
         >>{ignorable_delimiter:{}
         >>{normal_text:testvar}
         >>{ignorable_delimiter:}}
      >{normal_text:incl-incl.txi}
      >>SOURCEMARKS
      >>value_expansion<end;1><p:13>
      >{ignorable_space_after:\\n}
   {normal_text:This is the }
   *normal_command@emph C1 incl-incl.txi:l1
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:included}
     {ignorable_delimiter:}}
   {normal_text: file (include-value2.txi) <> ---. \\n}
   >SOURCEMARKS
   >include<end;1><p:36>
  {empty_line:\\n}
  *paragraph C1
   {normal_text:testvar verbatiminclude: }
  *normal_command@verbatiminclude C1 l15
  |input_encoding_name:{utf-8}
  |text_arg:{incl-incl.txi}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;2><p:1>{incl-incl.txi}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:testvar}
       >{ignorable_delimiter:}}
    {normal_text:incl-incl.txi}
    >SOURCEMARKS
    >value_expansion<end;2><p:13>
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  {empty_line:\\n}
  *paragraph C4
   {normal_text:test-var include: }
   >SOURCEMARKS
   >include<start;2><p:18>
    >*normal_command@include C1 l18
    >|text_arg:{incl-incl.txi}
     >*line_arg C3
      >{ignorable_leading_space: }
      >>SOURCEMARKS
      >>value_expansion<start;3><p:1>{incl-incl.tx}
       >>*normal_command@value C1
        >>*brace_arg C3
         >>{ignorable_delimiter:{}
         >>{normal_text:test-var}
         >>{ignorable_delimiter:}}
      >{normal_text:incl-incl.txi}
      >>SOURCEMARKS
      >>value_expansion<end;3><p:12>
      >{ignorable_space_after:\\n}
   {normal_text:This is the }
   *normal_command@emph C1 incl-incl.txi:l1
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:included}
     {ignorable_delimiter:}}
   {normal_text: file (include-value2.txi) <> ---. \\n}
   >SOURCEMARKS
   >include<end;2><p:36>
  {empty_line:\\n}
  *paragraph C1
   {normal_text:test-var verbatiminclude: }
  *normal_command@verbatiminclude C1 l20
  |input_encoding_name:{utf-8}
  |text_arg:{incl-incl.txi}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;4><p:1>{incl-incl.tx}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:test-var}
       >{ignorable_delimiter:}}
    {normal_text:incl-incl.txi}
    >SOURCEMARKS
    >value_expansion<end;4><p:12>
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  {empty_line:\\n}
  *paragraph C4
   {normal_text:test_var include: }
   >SOURCEMARKS
   >include<start;3><p:18>
    >*normal_command@include C1 l23
    >|text_arg:{incl-incl.txi}
     >*line_arg C3
      >{ignorable_leading_space: }
      >{normal_text:incl-incl.txi}
      >>SOURCEMARKS
      >>value_expansion<start;5><p:1>{ncl-incl.tx}
       >>*normal_command@value C1
        >>*brace_arg C3
         >>{ignorable_delimiter:{}
         >>{normal_text:test_var}
         >>{ignorable_delimiter:}}
      >>value_expansion<end;5><p:12>
      >{ignorable_space_after:\\n}
   {normal_text:This is the }
   *normal_command@emph C1 incl-incl.txi:l1
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:included}
     {ignorable_delimiter:}}
   {normal_text: file (include-value2.txi) <> ---. \\n}
   >SOURCEMARKS
   >include<end;3><p:36>
  {empty_line:\\n}
  *paragraph C1
   {normal_text:test_var verbatiminclude: }
  *normal_command@verbatiminclude C1 l25
  |input_encoding_name:{utf-8}
  |text_arg:{incl-incl.txi}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:incl-incl.txi}
    >SOURCEMARKS
    >value_expansion<start;6><p:1>{ncl-incl.tx}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:test_var}
       >{ignorable_delimiter:}}
    >value_expansion<end;6><p:12>
    {ignorable_space_after:\\n}
';


$result_texis{'value_expansion_in_include'} = '@set testvar incl-incl.txi

@c test - in the variable name, and concatenation of text after.
@set test-var incl-incl.tx

@c test - in the variable name, and concatenation of text before and after.
@set test_var ncl-incl.tx


@node Top
@node chap

testvar include: This is the @emph{included} file (include-value2.txi) <> ---. 

testvar verbatiminclude: @verbatiminclude incl-incl.txi


test-var include: This is the @emph{included} file (include-value2.txi) <> ---. 

test-var verbatiminclude: @verbatiminclude incl-incl.txi


test_var include: This is the @emph{included} file (include-value2.txi) <> ---. 

test_var verbatiminclude: @verbatiminclude incl-incl.txi
';


$result_texts{'value_expansion_in_include'} = '




testvar include: This is the included file (include-value2.txi) <> --. 

testvar verbatiminclude: 

test-var include: This is the included file (include-value2.txi) <> --. 

test-var verbatiminclude: 

test_var include: This is the included file (include-value2.txi) <> --. 

test_var verbatiminclude: ';

$result_errors{'value_expansion_in_include'} = '* W l13|@include should only appear at the beginning of a line
 warning: @include should only appear at the beginning of a line

* W l15|@verbatiminclude should only appear at the beginning of a line
 warning: @verbatiminclude should only appear at the beginning of a line

* W l18|@include should only appear at the beginning of a line
 warning: @include should only appear at the beginning of a line

* W l20|@verbatiminclude should only appear at the beginning of a line
 warning: @verbatiminclude should only appear at the beginning of a line

* W l23|@include should only appear at the beginning of a line
 warning: @include should only appear at the beginning of a line

* W l25|@verbatiminclude should only appear at the beginning of a line
 warning: @verbatiminclude should only appear at the beginning of a line

* W l11|node `chap\' not in menu
 warning: node `chap\' not in menu

';

$result_nodes_list{'value_expansion_in_include'} = '1|Top
 node_directions:
  next->chap
2|chap
 node_directions:
  prev->Top
';

$result_sections_list{'value_expansion_in_include'} = '';

$result_sectioning_root{'value_expansion_in_include'} = '';

$result_headings_list{'value_expansion_in_include'} = '';

1;
