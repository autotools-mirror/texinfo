use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'table_in_code'} = '*document_root C1
 *before_node_section C4
  *preamble
  *paragraph C1
   *normal_command@code C1 l1
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:\\n}
     {normal_text:in code\\n}
  *normal_command@table C3 l3
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@emph l3
     {ignorable_leading_space:\\n}
   *table_entry C2
    *table_term C1
     *normal_command@item C1 l4
      *argument C3
       {ignorable_leading_space: }
       {normal_text:line}
       {ignorable_leading_space:\\n}
    *table_definition C1
     *paragraph C1
      {normal_text:text\\n}
   *normal_command@end C1 l6
   |text_arg:{table}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:table}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
';


$result_texis{'table_in_code'} = '@code{
in code
@table @emph
@item line
text
@end table

';


$result_texts{'table_in_code'} = '
in code
line
text

';

$result_errors{'table_in_code'} = '* E l1|@code missing closing brace
 @code missing closing brace

* E l7|misplaced }
 misplaced }

';

$result_nodes_list{'table_in_code'} = '';

$result_sections_list{'table_in_code'} = '';

$result_sectioning_root{'table_in_code'} = '';

$result_headings_list{'table_in_code'} = '';


$result_converted{'plaintext'}->{'table_in_code'} = '‘ in code ’
_line_
     text

';


$result_converted{'xml'}->{'table_in_code'} = '<para><code>
in code
</code></para><table commandarg="emph" endspaces=" ">
<tableentry><tableterm><item><itemformat command="emph"> line</itemformat></item>
</tableterm><tableitem><para>text
</para></tableitem></tableentry></table>

';

1;
