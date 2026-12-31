use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'index_command_before_end_table'} = '*document_root C1
 *before_node_section C3
  *before_beginning C1
   {empty_line:\\n}
  *preamble
  *normal_command@table C3 l2
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@code l2
     {ignorable_leading_space:\\n}
   *table_entry C2
    *table_term C2
     *normal_command@item C1 l3
      *argument C3
       {ignorable_leading_space: }
       {normal_text:in item}
       {ignorable_leading_space:\\n}
     *normal_command@itemx C1 l4
      *argument C3
       {ignorable_leading_space: }
       {normal_text:in itemx}
       {ignorable_leading_space:\\n}
    *table_definition C3
     *paragraph C1
      {normal_text:aaaaa\\n}
     {empty_line:\\n}
     *index_entry_command@vindex C1 l7
     |index_entry:I{vr,1}
      *argument C3
       {ignorable_leading_space: }
       {normal_text:var}
       {ignorable_leading_space:\\n}
   *normal_command@end C1 l8
   |text_arg:{table}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:table}
     {ignorable_leading_space:\\n}
';


$result_texis{'index_command_before_end_table'} = '
@table @code
@item in item
@itemx in itemx
aaaaa

@vindex var
@end table
';


$result_texts{'index_command_before_end_table'} = 'in item
in itemx
aaaaa

';

$result_errors{'index_command_before_end_table'} = '* W l7|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

';

$result_nodes_list{'index_command_before_end_table'} = '';

$result_sections_list{'index_command_before_end_table'} = '';

$result_sectioning_root{'index_command_before_end_table'} = '';

$result_headings_list{'index_command_before_end_table'} = '';

$result_indices_sort_strings{'index_command_before_end_table'} = 'vr:
 var
';


$result_converted{'plaintext'}->{'index_command_before_end_table'} = '‘in item’
‘in itemx’
     aaaaa

';

$result_converted_sort_strings{'plaintext'}->{'index_command_before_end_table'} = 'vr:
 var
';


$result_converted{'html_text'}->{'index_command_before_end_table'} = '<dl class="table">
<dt><code class="code">in item</code></dt>
<dt><code class="code">in itemx</code></dt>
<dd><p>aaaaa
</p>
<a class="index-entry-id" id="index-var"></a>
</dd>
</dl>
';


$result_converted{'xml'}->{'index_command_before_end_table'} = '<preamblebeforebeginning>
</preamblebeforebeginning><table commandarg="code" endspaces=" ">
<tableentry><tableterm><item><itemformat command="code"> in item</itemformat></item>
<itemx><itemformat command="code"> in itemx</itemformat></itemx>
</tableterm><tableitem><para>aaaaa
</para>
<vindex index="vr"> <indexterm index="vr" number="1">var</indexterm></vindex>
</tableitem></tableentry></table>
';


$result_converted{'docbook'}->{'index_command_before_end_table'} = '<variablelist><varlistentry><term><literal>in item</literal>
</term><term><literal>in itemx</literal>
</term><listitem><para>aaaaa
</para>
<indexterm role="vr"><primary>var</primary></indexterm>
</listitem></varlistentry></variablelist>';

1;
