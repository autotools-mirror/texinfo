use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'empty_line_in_anchor'} = '*document_root C1
 *before_node_section C3
  *preamble
  *normal_command@anchor C1 l1
   *argument C4
    {ignorable_delimiter:{}
    {normal_text:an}
    {ignorable_leading_space:\\n}
    {empty_line:\\n}
  *paragraph C1
   {normal_text:anchor\\n}
';


$result_texis{'empty_line_in_anchor'} = '@anchor{an

anchor
';


$result_texts{'empty_line_in_anchor'} = 'anchor
';

$result_errors{'empty_line_in_anchor'} = '* E l1|@anchor missing closing brace
 @anchor missing closing brace

* E l3|misplaced }
 misplaced }

';

$result_nodes_list{'empty_line_in_anchor'} = '';

$result_sections_list{'empty_line_in_anchor'} = '';

$result_sectioning_root{'empty_line_in_anchor'} = '';

$result_headings_list{'empty_line_in_anchor'} = '';

1;
