use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'ref_to_top_in_anchor'} = '*document_root C2
 *before_node_section C1
  *preamble
 *normal_command@node C2 l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
  *normal_command@anchor C1 l2
  |target_identifier:{TOP-Top}
   *argument C4
    {ignorable_delimiter:{}
    {normal_text:TOP }
    *normal_command@ref C1 l2
     *argument C3
     |node_content:A{1|1}
     |normalized_target:{Top}
      {ignorable_delimiter:{}
      {normal_text:Top}
      {ignorable_delimiter:}}
    {ignorable_delimiter:}}
';


$result_texis{'ref_to_top_in_anchor'} = '@node Top
@anchor{TOP @ref{Top}}';


$result_texts{'ref_to_top_in_anchor'} = '';

$result_errors{'ref_to_top_in_anchor'} = '* W l2|@ref should not appear anywhere inside @anchor
 warning: @ref should not appear anywhere inside @anchor

';

$result_nodes_list{'ref_to_top_in_anchor'} = '1|Top
';

$result_sections_list{'ref_to_top_in_anchor'} = '';

$result_sectioning_root{'ref_to_top_in_anchor'} = '';

$result_headings_list{'ref_to_top_in_anchor'} = '';

1;
