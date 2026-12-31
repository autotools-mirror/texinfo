use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'at_commands_glued_in_example'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@example C3 l1
   *arguments_line C1
    *line_arg C1
     {ignorable_leading_space:\\n}
   *preformatted C41
    {normal_text:at}
    *normal_command@@
    {normal_text:.\\n}
    {normal_text:TeX}
    *normal_command@TeX C1 l3
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text:TeX.\\n}
    {normal_text:code}
    *normal_command@code C1 l4
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:in code}
      {ignorable_delimiter:}}
    {normal_text:code.\\n}
    {normal_text:acronym}
    *normal_command@acronym C2 l5
     *brace_arg C2
      {ignorable_delimiter:{}
      {normal_text:ABC}
     *brace_arg C4
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {normal_text:aaa bb cc}
      {ignorable_delimiter:}}
    {normal_text:acronym.\\n}
    {normal_text:acronym2}
    *normal_command@acronym C1 l6
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:ABC}
      {ignorable_delimiter:}}
    {normal_text:acronym.\\n}
    {normal_text:email}
    *normal_command@email C2 l7
     *brace_arg C2
      {ignorable_delimiter:{}
      {normal_text:somebody}
     *brace_arg C4
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {normal_text:mali}
      {ignorable_delimiter:}}
    {normal_text:email.\\n}
    {normal_text:ref}
    *normal_command@ref C1 l8
     *brace_arg C3
     |node_content:A{1|1}
     |normalized_target:{Top}
      {ignorable_delimiter:{}
      {normal_text:Top}
      {ignorable_delimiter:}}
    {normal_text:ref.\\n}
    {normal_text:Foornote}
    *normal_command@footnote C1 l9
    |global_command_number:{1}
     *brace_arg C3
      {ignorable_delimiter:{}
      *paragraph C1
       {normal_text:in footnote}
      {ignorable_delimiter:}}
    {normal_text:after footnote.\\n}
    {normal_text:accent}
    *normal_command@^ C1 l10
     *brace_arg C3
      {ignorable_delimiter:{}
      *normal_command@dotless C1 l10
       *brace_arg C3
        {ignorable_delimiter:{}
        {normal_text:i}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text:accent.\\n}
    {normal_text:and star}
    *normal_command@*
    {normal_text:star.\\n}
    {normal_text:noindent}
    *normal_command@noindent l12
    {ignorable_leading_space: }
    {normal_text:after noindent\\n}
    {normal_text:sp}
    *normal_command@sp C1 l13
    |misc_args:A{4}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:4}
      {ignorable_space_after:\\n}
    {normal_text:anchor}
    *normal_command@anchor C1 l14
    |target_identifier:{anchor}
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:anchor}
      {ignorable_delimiter:}}
    {normal_text:anchor\\n}
    {normal_text:index}
    *index_entry_command@cindex C1 l15
    |index_entry:I{cp,1}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:index}
      {ignorable_space_after:\\n}
   *normal_command@end C1 l16
   |text_arg:{example}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_space_after:\\n}
';


$result_texis{'at_commands_glued_in_example'} = '@example
at@@.
TeX@TeX{}TeX.
code@code{in code}code.
acronym@acronym{ABC, aaa bb cc}acronym.
acronym2@acronym{ABC}acronym.
email@email{somebody, mali}email.
ref@ref{Top}ref.
Foornote@footnote{in footnote}after footnote.
accent@^{@dotless{i}}accent.
and star@*star.
noindent@noindent after noindent
sp@sp 4
anchor@anchor{anchor}anchor
index@cindex index
@end example
';


$result_texts{'at_commands_glued_in_example'} = 'at@.
TeXTeXTeX.
codein codecode.
acronymABC (aaa bb cc)acronym.
acronym2ABCacronym.
emailmaliemail.
refTopref.
Foornoteafter footnote.
accenti^accent.
and star
star.
noindentafter noindent
sp



anchoranchor
index';

$result_errors{'at_commands_glued_in_example'} = '* W l13|@sp should only appear at the beginning of a line
 warning: @sp should only appear at the beginning of a line

* W l15|@cindex should only appear at the beginning of a line
 warning: @cindex should only appear at the beginning of a line

* W l15|entry for index `cp\' outside of any node
 warning: entry for index `cp\' outside of any node

* E l8|@ref reference to nonexistent node `Top\'
 @ref reference to nonexistent node `Top\'

';

$result_nodes_list{'at_commands_glued_in_example'} = '';

$result_sections_list{'at_commands_glued_in_example'} = '';

$result_sectioning_root{'at_commands_glued_in_example'} = '';

$result_headings_list{'at_commands_glued_in_example'} = '';

$result_indices_sort_strings{'at_commands_glued_in_example'} = 'cp:
 index
';


$result_converted{'plaintext'}->{'at_commands_glued_in_example'} = '     at@.
     TeXTeXTeX.
     codein codecode.
     acronymABC (aaa bb cc)acronym.
     acronym2ABCacronym.
     emailmali <somebody>email.
     refTopref.
     Foornote(1)after footnote.
     accentîaccent.
     and star
     star.
     noindentafter noindent
     sp



     anchoranchor
     index

   ---------- Footnotes ----------

   (1) in footnote

';

$result_converted_sort_strings{'plaintext'}->{'at_commands_glued_in_example'} = 'cp:
 index
';

1;
