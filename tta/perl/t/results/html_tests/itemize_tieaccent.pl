use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'itemize_tieaccent'} = '*document_root C1
 *before_node_section C12
  *preamble
  *normal_command@itemize C3 l1
   *arguments_line C1
    *line_arg C3
     {ignorable_leading_space: }
     *normal_command@tieaccent C1 l1
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:ab}
       {ignorable_delimiter:}}
     {ignorable_space_after:\\n}
   *normal_command@item C2 l2
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item }
     *normal_command@tieaccent C1 l2
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:ab}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l3
   |text_arg:{itemize}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l5
   *arguments_line C1
    *line_arg C3
     {ignorable_leading_space: }
     *normal_command@tieaccent C1 l5
      *brace_arg C4
       {ignorable_delimiter:{}
       *normal_command@aa C1 l5
        *brace_arg C2
         {ignorable_delimiter:{}
         {ignorable_delimiter:}}
       *normal_command@^ C1 l5
        *following_arg C1
         {normal_text:e}
       {ignorable_delimiter:}}
     {ignorable_space_after:\\n}
   *normal_command@item C2 l6
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item }
     *normal_command@tieaccent C1 l6
      *brace_arg C4
       {ignorable_delimiter:{}
       *normal_command@aa C1 l6
        *brace_arg C2
         {ignorable_delimiter:{}
         {ignorable_delimiter:}}
       *normal_command@^ C1 l6
        *following_arg C1
         {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l7
   |text_arg:{itemize}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l9
   *arguments_line C1
    *line_arg C3
     {ignorable_leading_space: }
     *normal_command@tieaccent C1 l9
      *brace_arg C4
       {ignorable_delimiter:{}
       *normal_command@aa C1 l9
        *brace_arg C2
         {ignorable_delimiter:{}
         {ignorable_delimiter:}}
       {normal_text:d}
       {ignorable_delimiter:}}
     {ignorable_space_after:\\n}
   *normal_command@item C2 l10
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item }
     *normal_command@tieaccent C1 l10
      *brace_arg C4
       {ignorable_delimiter:{}
       *normal_command@aa C1 l10
        *brace_arg C2
         {ignorable_delimiter:{}
         {ignorable_delimiter:}}
       {normal_text:d}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l11
   |text_arg:{itemize}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l13
   *arguments_line C1
    *line_arg C3
     {ignorable_leading_space: }
     *normal_command@tieaccent C1 l13
      *brace_arg C4
       {ignorable_delimiter:{}
       {normal_text:x}
       *normal_command@^ C1 l13
        *following_arg C1
         {normal_text:e}
       {ignorable_delimiter:}}
     {ignorable_space_after:\\n}
   *normal_command@item C2 l14
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item }
     *normal_command@tieaccent C1 l14
      *brace_arg C4
       {ignorable_delimiter:{}
       {normal_text:x}
       *normal_command@^ C1 l14
        *following_arg C1
         {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l15
   |text_arg:{itemize}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l17
   *arguments_line C1
    *line_arg C3
     {ignorable_leading_space: }
     *normal_command@tieaccent C1 l17
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:g}
       {ignorable_delimiter:}}
     {ignorable_space_after:\\n}
   *normal_command@item C2 l18
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item }
     *normal_command@tieaccent C1 l18
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:g}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l19
   |text_arg:{itemize}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l21
   *arguments_line C1
    *line_arg C3
     {ignorable_leading_space: }
     *normal_command@tieaccent C1 l21
      *brace_arg C3
       {ignorable_delimiter:{}
       *normal_command@^ C1 l21
        *following_arg C1
         {normal_text:e}
       {ignorable_delimiter:}}
     {ignorable_space_after:\\n}
   *normal_command@item C2 l22
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item }
     *normal_command@tieaccent C1 l22
      *brace_arg C3
       {ignorable_delimiter:{}
       *normal_command@^ C1 l22
        *following_arg C1
         {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l23
   |text_arg:{itemize}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_space_after:\\n}
';


$result_texis{'itemize_tieaccent'} = '@itemize @tieaccent{ab}
@item item @tieaccent{ab}
@end itemize

@itemize @tieaccent{@aa{}@^e}
@item item @tieaccent{@aa{}@^e}
@end itemize

@itemize @tieaccent{@aa{}d}
@item item @tieaccent{@aa{}d}
@end itemize

@itemize @tieaccent{x@^e}
@item item @tieaccent{x@^e}
@end itemize

@itemize @tieaccent{g}
@item item @tieaccent{g}
@end itemize

@itemize @tieaccent{@^e}
@item item @tieaccent{@^e}
@end itemize
';


$result_texts{'itemize_tieaccent'} = 'item ab[

item aae^[

item aad[

item xe^[

item g[

item e^[
';

$result_errors{'itemize_tieaccent'} = '';

$result_nodes_list{'itemize_tieaccent'} = '';

$result_sections_list{'itemize_tieaccent'} = '';

$result_sectioning_root{'itemize_tieaccent'} = '';

$result_headings_list{'itemize_tieaccent'} = '';

$result_converted_errors{'file_html'}->{'itemize_tieaccent'} = '* W itemize_tieaccent.texi|must specify a title with a title command or @top
 warning: must specify a title with a title command or @top

';

1;
