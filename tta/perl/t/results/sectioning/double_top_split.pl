use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'double_top_split'} = '*document_root C3
 *before_node_section C1
  *preamble
 *normal_command@node C2 l1 {ToP}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C2
   *argument C2
    {ignorable_leading_space: }
    {normal_text:ToP}
   *argument C4
   |node_content:A{2|2}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C4 l3 {top}
 |node_number:{2}
  *arguments_line C4
   *argument C2
    {ignorable_leading_space: }
    {normal_text:top}
   *argument C1
    {ignorable_delimiter:,}
   *argument C2
   |node_content:A{1|1}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {normal_text:ToP}
   *argument C3
   |node_content:A{1|1}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {normal_text:Top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@anchor C1 l5
   *argument C3
    {ignorable_delimiter:{}
    {normal_text:TOP}
    {ignorable_delimiter:}}
  *paragraph C1
   {normal_text:.\\n}
';


$result_texis{'double_top_split'} = '@node ToP, top

@node top,,ToP,Top

@anchor{TOP}.
';


$result_texts{'double_top_split'} = '

.
';

$result_errors{'double_top_split'} = '* E l3|@node `top\' previously defined
 @node `top\' previously defined

* EC l1|here is the previous definition as @node
 here is the previous definition as @node

* E l5|@anchor `TOP\' previously defined
 @anchor `TOP\' previously defined

* EC l1|here is the previous definition as @node
 here is the previous definition as @node

* W l1|Next pointer `top\' (for node `ToP\') different from node name `ToP\'
 warning: Next pointer `top\' (for node `ToP\') different from node name `ToP\'

* W l3|Up pointer `Top\' (for node `top\') different from node name `ToP\'
 warning: Up pointer `Top\' (for node `top\') different from node name `ToP\'

';

$result_nodes_list{'double_top_split'} = '1|ToP
 node_directions:
  next->ToP
2|top
 node_directions:
  prev->ToP
  up->ToP
';

$result_sections_list{'double_top_split'} = '';

$result_sectioning_root{'double_top_split'} = '';

$result_headings_list{'double_top_split'} = '';

$result_converted_errors{'file_html'}->{'double_top_split'} = '* W double_top_split.texi|must specify a title with a title command or @top
 warning: must specify a title with a title command or @top

';

1;
