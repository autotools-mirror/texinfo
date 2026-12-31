use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'verbatim_in_ref'} = '*document_root C2
 *before_node_section C1
  *preamble
 *normal_command@node C6 l1 {first}
 |node_number:{1}
 |target_identifier:{first}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:first}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   *normal_command@xref C2 l3
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:first}
    *argument C2
     {ignorable_delimiter:,}
     {ignorable_leading_space: \\n}
  *normal_command@verbatim C3 l4
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   {raw:verbat text\\n}
   *normal_command@end C1 l6
   |text_arg:{verbatim}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:verbatim}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:.}
';


$result_texis{'verbatim_in_ref'} = '@node first

@xref{first, 
@verbatim
verbat text
@end verbatim

.';


$result_texts{'verbatim_in_ref'} = '
firstverbat text

.';

$result_errors{'verbatim_in_ref'} = '* E l3|@xref missing closing brace
 @xref missing closing brace

* E l8|misplaced }
 misplaced }

';

$result_nodes_list{'verbatim_in_ref'} = '1|first
';

$result_sections_list{'verbatim_in_ref'} = '';

$result_sectioning_root{'verbatim_in_ref'} = '';

$result_headings_list{'verbatim_in_ref'} = '';

1;
