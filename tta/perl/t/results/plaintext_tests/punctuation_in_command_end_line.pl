use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'punctuation_in_command_end_line'} = '*document_root C1
 *before_node_section C2
  *preamble
  *paragraph C27
   {normal_text:Text. Email }
   *normal_command@email C2 l1
    *brace_arg C2
     {ignorable_delimiter:{}
     {normal_text:.}
    *brace_arg C3
     {ignorable_delimiter:,}
     {normal_text:.}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   {normal_text:dmn }
   *normal_command@dmn C1 l2
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:1.}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   {normal_text:and text. indicateurl }
   *normal_command@indicateurl C1 l3
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:.}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   {normal_text:and then kbd }
   *normal_command@kbd C1 l4
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:.}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   {normal_text:and math }
   *normal_command@math C1 l5
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:.}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   {normal_text:and cite }
   *normal_command@cite C1 l6
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:.}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   {normal_text:and emph }
   *normal_command@emph C1 l7
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:.}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   {normal_text:text. asis in code }
   *normal_command@code C1 l8
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@asis C1 l8
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:.}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   {normal_text:text. a dot before a emph open .}
   *normal_command@emph C1 l9
    *brace_arg C4
     {ignorable_delimiter:{}
     {normal_text:\\n}
     {normal_text:and in emph.}
     {ignorable_delimiter:}}
   {normal_text:\\n}
';


$result_texis{'punctuation_in_command_end_line'} = 'Text. Email @email{.,.}
dmn @dmn{1.}
and text. indicateurl @indicateurl{.}
and then kbd @kbd{.}
and math @math{.}
and cite @cite{.}
and emph @emph{.}
text. asis in code @code{@asis{.}}
text. a dot before a emph open .@emph{
and in emph.}
';


$result_texts{'punctuation_in_command_end_line'} = 'Text. Email .
dmn 1.
and text. indicateurl .
and then kbd .
and math .
and cite .
and emph .
text. asis in code .
text. a dot before a emph open .
and in emph.
';

$result_errors{'punctuation_in_command_end_line'} = '';

$result_nodes_list{'punctuation_in_command_end_line'} = '';

$result_sections_list{'punctuation_in_command_end_line'} = '';

$result_sectioning_root{'punctuation_in_command_end_line'} = '';

$result_headings_list{'punctuation_in_command_end_line'} = '';


$result_converted{'plaintext'}->{'punctuation_in_command_end_line'} = 'Text.  Email .  <.> dmn 1. and text.  indicateurl ‘.’ and then kbd ‘.’
and math . and cite ‘.’ and emph _._  text.  asis in code ‘.’ text.  a
dot before a emph open ._  and in emph._
';

1;
