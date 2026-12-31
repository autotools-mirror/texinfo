use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'quotation_in_ref'} = '*document_root C2
 *before_node_section C1
  *preamble
 *normal_command@node C5 l1 {first}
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
     {ignorable_leading_space:\\n}
  *normal_command@quotation C3 l4
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:quotation in ref\\n}
   *normal_command@end C1 l6
   |text_arg:{quotation}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:quotation}
     {ignorable_leading_space:\\n}
  *paragraph C1
   {normal_text:.\\n}
';


$result_texis{'quotation_in_ref'} = '@node first

@xref{first,
@quotation
quotation in ref
@end quotation
.
';


$result_texts{'quotation_in_ref'} = '
firstquotation in ref
.
';

$result_errors{'quotation_in_ref'} = '* E l3|@xref missing closing brace
 @xref missing closing brace

* E l7|misplaced }
 misplaced }

';

$result_nodes_list{'quotation_in_ref'} = '1|first
';

$result_sections_list{'quotation_in_ref'} = '';

$result_sectioning_root{'quotation_in_ref'} = '';

$result_headings_list{'quotation_in_ref'} = '';

1;
