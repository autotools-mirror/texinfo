use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'isolated_html_expanded'} = '*document_root C1
 *before_node_section C2
  *before_beginning C1
   {empty_line:\\n}
  *preamble C1
   *normal_command@html C3 l2
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *rawpreformatted C1
     {normal_text:html\\n}
    *normal_command@end C1 l4
    |text_arg:{html}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:html}
      {ignorable_leading_space:\\n}
';


$result_texis{'isolated_html_expanded'} = '
@html
html
@end html
';


$result_texts{'isolated_html_expanded'} = 'html
';

$result_errors{'isolated_html_expanded'} = '';

$result_nodes_list{'isolated_html_expanded'} = '';

$result_sections_list{'isolated_html_expanded'} = '';

$result_sectioning_root{'isolated_html_expanded'} = '';

$result_headings_list{'isolated_html_expanded'} = '';


$result_converted{'plaintext'}->{'isolated_html_expanded'} = 'html
';

1;
