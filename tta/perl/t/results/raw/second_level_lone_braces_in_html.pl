use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'second_level_lone_braces_in_html'} = '*document_root C1
 *before_node_section C1
  *preamble C3
   *normal_command@html C3 l1
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *rawpreformatted C3
     {normal_text:{a}
     *normal_command@code C1 l2
      *argument C3
       {ignorable_delimiter:{}
       *balanced_braces C2 l2
        {normal_text:{\\n}
        {normal_text:}}
       {ignorable_delimiter:}}
     {normal_text:\\n}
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
    *rawpreformatted C3
     {normal_text:{b}
     *normal_command@code C1 l7
      *argument C5
       {ignorable_delimiter:{}
       {normal_text:\\n}
       *balanced_braces C1 l8
        {normal_text:{c d}}
       {normal_text:\\n}
       {ignorable_delimiter:}}
     {normal_text:\\n}
    *normal_command@end C1 l10
    |text_arg:{html}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:html}
      {ignorable_leading_space:\\n}
';


$result_texis{'second_level_lone_braces_in_html'} = '@html
{a@code{{
}}
@end html

@html
{b@code{
{c d}
}
@end html
';


$result_texts{'second_level_lone_braces_in_html'} = '{a{
}

{b
{c d}

';

$result_errors{'second_level_lone_braces_in_html'} = '';

$result_nodes_list{'second_level_lone_braces_in_html'} = '';

$result_sections_list{'second_level_lone_braces_in_html'} = '';

$result_sectioning_root{'second_level_lone_braces_in_html'} = '';

$result_headings_list{'second_level_lone_braces_in_html'} = '';


$result_converted{'plaintext'}->{'second_level_lone_braces_in_html'} = '';


$result_converted{'xml'}->{'second_level_lone_braces_in_html'} = '<html endspaces=" ">
{a<code>{
}</code>
</html>

<html endspaces=" ">
{b<code>
{c d}
</code>
</html>
';

1;
