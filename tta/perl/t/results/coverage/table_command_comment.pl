use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'table_command_comment'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@table C3 l1
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@code l1
     *normal_command@c C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:in comment}
       {ignorable_space_after:\\n}
   *table_entry C1
    *table_term C1
     *normal_command@item C1 l2
      *argument C3
       {ignorable_leading_space: }
       {normal_text:item}
       {ignorable_space_after:\\n}
   *normal_command@end C1 l3
   |text_arg:{table}
    *argument C2
     {ignorable_leading_space: }
     {normal_text:table}
';


$result_texis{'table_command_comment'} = '@table @code@c in comment
@item item
@end table';


$result_texts{'table_command_comment'} = 'item
';

$result_errors{'table_command_comment'} = '';

$result_nodes_list{'table_command_comment'} = '';

$result_sections_list{'table_command_comment'} = '';

$result_sectioning_root{'table_command_comment'} = '';

$result_headings_list{'table_command_comment'} = '';


$result_converted{'plaintext'}->{'table_command_comment'} = '‘item’
';


$result_converted{'html_text'}->{'table_command_comment'} = '<dl class="table">
<dt><code class="code">item</code></dt>
</dl>
';


$result_converted{'xml'}->{'table_command_comment'} = '<table commandarg="code" endspaces=" "><!-- c in comment -->
<tableentry><tableterm><item><itemformat command="code"> item</itemformat></item>
</tableterm></tableentry></table>';


$result_converted{'latex_text'}->{'table_command_comment'} = '\\begin{document}
\\begin{description}
\\item[{\\parbox[b]{\\linewidth}{%
\\texttt{item}}}]
\\end{description}
';


$result_converted{'docbook'}->{'table_command_comment'} = '<variablelist><varlistentry><term><literal>item</literal>
</term></varlistentry></variablelist>';

1;
