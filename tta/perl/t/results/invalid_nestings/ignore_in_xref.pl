use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'ignore_in_xref'} = '*document_root C2
 *before_node_section C1
  *preamble
 *normal_command@node C3 l1 {first}
 |node_number:{1}
 |target_identifier:{first}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:first}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@xref C2 l3
    *argument C2
    |node_content:A{1|1}
    |normalized_target:{first}
     {ignorable_delimiter:{}
     {normal_text:first}
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space:\\n}
     *normal_command@ignore C3 l4
      *arguments_line C1
       *argument C1
        {ignorable_leading_space:\\n}
      {raw:ignore me\\n}
      *normal_command@end C1 l6
      |text_arg:{ignore}
       *argument C3
        {ignorable_leading_space: }
        {normal_text:ignore}
        {ignorable_leading_space:\\n}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'ignore_in_xref'} = '@node first

@xref{first,
@ignore
ignore me
@end ignore
}.
';


$result_texts{'ignore_in_xref'} = '
first.
';

$result_errors{'ignore_in_xref'} = '* W l4|@ignore should not appear anywhere inside @xref
 warning: @ignore should not appear anywhere inside @xref

';

$result_nodes_list{'ignore_in_xref'} = '1|first
';

$result_sections_list{'ignore_in_xref'} = '';

$result_sectioning_root{'ignore_in_xref'} = '';

$result_headings_list{'ignore_in_xref'} = '';

1;
