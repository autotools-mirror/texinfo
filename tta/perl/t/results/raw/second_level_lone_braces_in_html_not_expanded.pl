use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'second_level_lone_braces_in_html_not_expanded'} = '*document_root C1
 *before_node_section C1
  *preamble C3
   *normal_command@html C3 l1
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *elided_rawpreformatted C2
     {raw:{a@code{{\\n}
     {raw:}}\\n}
    *normal_command@end C1 l4
    |text_arg:{html}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:html}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@html C3 l6
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *elided_rawpreformatted C3
     {raw:{b@code{\\n}
     {raw:{c d}\\n}
     {raw:}\\n}
    *normal_command@end C1 l10
    |text_arg:{html}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:html}
      {ignorable_leading_space:\\n}
';


$result_texis{'second_level_lone_braces_in_html_not_expanded'} = '@html
{a@code{{
}}
@end html

@html
{b@code{
{c d}
}
@end html
';


$result_texts{'second_level_lone_braces_in_html_not_expanded'} = '
';

$result_errors{'second_level_lone_braces_in_html_not_expanded'} = '';

$result_nodes_list{'second_level_lone_braces_in_html_not_expanded'} = '';

$result_sections_list{'second_level_lone_braces_in_html_not_expanded'} = '';

$result_sectioning_root{'second_level_lone_braces_in_html_not_expanded'} = '';

$result_headings_list{'second_level_lone_braces_in_html_not_expanded'} = '';


$result_converted{'plaintext'}->{'second_level_lone_braces_in_html_not_expanded'} = '';


$result_converted{'xml'}->{'second_level_lone_braces_in_html_not_expanded'} = '<html endspaces=" ">
{a@code{{
}}
</html>

<html endspaces=" ">
{b@code{
{c d}
}
</html>
';

1;
