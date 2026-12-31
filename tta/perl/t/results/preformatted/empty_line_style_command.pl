use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'empty_line_style_command'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@example C3 l1
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C3
    {normal_text:example }
    *normal_command@samp C1 l2
     *argument C5
      {ignorable_delimiter:{}
      {normal_text:in samp\\n}
      {empty_line:\\n}
      {normal_text:after empty}
      {ignorable_delimiter:}}
    {normal_text: line\\n}
   *normal_command@end C1 l5
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
';


$result_texis{'empty_line_style_command'} = '@example
example @samp{in samp

after empty} line
@end example
';


$result_texts{'empty_line_style_command'} = 'example in samp

after empty line
';

$result_errors{'empty_line_style_command'} = '';

$result_nodes_list{'empty_line_style_command'} = '';

$result_sections_list{'empty_line_style_command'} = '';

$result_sectioning_root{'empty_line_style_command'} = '';

$result_headings_list{'empty_line_style_command'} = '';

1;
