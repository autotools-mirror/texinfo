use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'in_errormsg'} = '*document_root C1
 *before_node_section C8
  *before_beginning C1
   {empty_line:\\n}
  *preamble
  *normal_command@anchor C1 l2
  |target_identifier:{in-ref}
   *brace_arg C3
    {ignorable_delimiter:{}
    {normal_text:in ref}
    {ignorable_delimiter:}}
  {ignorable_leading_space:\\n}
  *paragraph C3
   {normal_text:Text. }
   *normal_command@errormsg C1 l3
    *brace_arg C5
     {ignorable_delimiter:{}
     *normal_command@anchor C1 l3
     |target_identifier:{in-anchor}
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:in anchor}
       {ignorable_delimiter:}}
     {ignorable_leading_space: }
     *normal_command@ref C1 l3
      *brace_arg C3
      |node_content:A{1|1}
      |normalized_target:{in-ref}
       {ignorable_delimiter:{}
       {normal_text:in ref}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *normal_command@errormsg C1 l5
   *brace_arg C2
    {ignorable_delimiter:{}
    {ignorable_leading_space:\\n}
  *normal_command@table C3 l6
   *arguments_line C1
    *line_arg C3
     {ignorable_leading_space: }
     *normal_command@asis l6
     {ignorable_space_after:\\n}
   *table_entry C1
    *table_term C1
     *normal_command@item C1 l7
      *line_arg C3
       {ignorable_leading_space: }
       {normal_text:item}
       {ignorable_space_after:\\n}
   *normal_command@end C1 l8
   |text_arg:{table}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:table}
     {ignorable_space_after:\\n}
';


$result_texis{'in_errormsg'} = '
@anchor{in ref}
Text. @errormsg{@anchor{in anchor} @ref{in ref}}

@errormsg{
@table @asis
@item item
@end table
';


$result_texts{'in_errormsg'} = 'Text. 

item
';

$result_errors{'in_errormsg'} = '* W l3|@anchor should not appear anywhere inside @errormsg
 warning: @anchor should not appear anywhere inside @errormsg

* W l3|@ref should not appear anywhere inside @errormsg
 warning: @ref should not appear anywhere inside @errormsg

* E l5|@errormsg missing closing brace
 @errormsg missing closing brace

* E l9|misplaced }
 misplaced }

';

$result_nodes_list{'in_errormsg'} = '';

$result_sections_list{'in_errormsg'} = '';

$result_sectioning_root{'in_errormsg'} = '';

$result_headings_list{'in_errormsg'} = '';

1;
