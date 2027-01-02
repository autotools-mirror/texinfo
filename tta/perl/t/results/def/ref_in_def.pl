use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'ref_in_def'} = '*document_root C2
 *before_node_section C2
  *before_beginning C1
   {empty_line:\\n}
  *preamble
 *normal_command@node C6 l2 {first}
 |node_number:{1}
 |target_identifier:{first}
  *arguments_line C1
   *argument C3
    {ignorable_space: }
    {normal_text:first}
    {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deffn C4 l4
   *arguments_line C1 l4
   |def_command:{deffn}
   |element_node:{first}
   |index_entry:I{fn,1}
   |original_def_cmdname:{deffn}
    *argument C11
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       *normal_command@ref C1 l4
        *argument C3
        |node_content:A{1|1}
        |normalized_target:{myanchor}
         {ignorable_delimiter:{}
         {normal_text:myanchor}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@ref C1 l4
        *argument C3
        |node_content:A{1|1}
        |normalized_target:{myanchor}
         {ignorable_delimiter:{}
         {normal_text:myanchor}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *bracketed_arg C3 l4
       {ignorable_delimiter:{}
       *normal_command@pxref C1 l4
        *argument C3
        |node_content:A{1|1}
        |normalized_target:{myanchor}
         {ignorable_delimiter:{}
         {normal_text:myanchor}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@pxref C1 l4
        *argument C3
        |node_content:A{1|1}
        |normalized_target:{myanchor}
         {ignorable_delimiter:{}
         {normal_text:myanchor}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@pxref C1 l4
        *argument C3
        |node_content:A{1|1}
        |normalized_target:{myanchor}
         {ignorable_delimiter:{}
         {normal_text:myanchor}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@deffnx C1 l5
   |def_command:{deffn}
   |element_node:{first}
   |index_entry:I{fn,2}
   |original_def_cmdname:{deffnx}
    *argument C11
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       *normal_command@ref C1 l5
        *argument C3
        |node_content:A{1|1}
        |normalized_target:{myanchor}
         {ignorable_delimiter:{}
         {normal_text:myanchor}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@ref C1 l5
        *argument C3
        |node_content:A{1|1}
        |normalized_target:{myanchor}
         {ignorable_delimiter:{}
         {normal_text:myanchor}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *bracketed_arg C3 l5
       {ignorable_delimiter:{}
       *normal_command@pxref C1 l5
        *argument C3
        |node_content:A{1|1}
        |normalized_target:{myanchor}
         {ignorable_delimiter:{}
         {normal_text:myanchor}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@pxref C1 l5
        *argument C3
        |node_content:A{1|1}
        |normalized_target:{myanchor}
         {ignorable_delimiter:{}
         {normal_text:myanchor}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@pxref C1 l5
        *argument C3
        |node_content:A{1|1}
        |normalized_target:{myanchor}
         {ignorable_delimiter:{}
         {normal_text:myanchor}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:T\\n}
   *normal_command@end C1 l7
   |text_arg:{deffn}
    *argument C3
     {ignorable_space: }
     {normal_text:deffn}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@anchor C1 l9
  |target_identifier:{myanchor}
   *argument C3
    {ignorable_delimiter:{}
    {normal_text:myanchor}
    {ignorable_delimiter:}}
  {ignorable_space:\\n}
';


$result_texis{'ref_in_def'} = '
@node first

@deffn @ref{myanchor} @ref{myanchor} {@pxref{myanchor}} @pxref{myanchor} @pxref{myanchor}
@deffnx @ref{myanchor} @ref{myanchor} {@pxref{myanchor}} @pxref{myanchor} @pxref{myanchor}
T
@end deffn

@anchor{myanchor}
';


$result_texts{'ref_in_def'} = '
myanchor: myanchor myanchor myanchor myanchor
myanchor: myanchor myanchor myanchor myanchor
T

';

$result_errors{'ref_in_def'} = '';

$result_nodes_list{'ref_in_def'} = '1|first
';

$result_sections_list{'ref_in_def'} = '';

$result_sectioning_root{'ref_in_def'} = '';

$result_headings_list{'ref_in_def'} = '';

$result_indices_sort_strings{'ref_in_def'} = 'fn:
 myanchor
 myanchor
';


$result_converted{'plaintext'}->{'ref_in_def'} = ' -- myanchor: myanchor see myanchor see myanchor see myanchor
 -- myanchor: myanchor see myanchor see myanchor see myanchor
     T

';

$result_converted_sort_strings{'plaintext'}->{'ref_in_def'} = 'fn:
 myanchor
 myanchor
';

1;
