use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'sc_formatting_with_css'} = '*document_root C1
 *before_node_section C5
  *preamble C2
   *normal_command@settitle C1 l1
    *argument C5
     {ignorable_leading_space: }
     {normal_text:In title }
     *normal_command@sc C1 l1
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:my string}
       {ignorable_delimiter:}}
     {normal_text: NEXT}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C2
   *normal_command@sc C1 l3
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:in sc}
     {ignorable_delimiter:}}
   {normal_text:. OUT.\\n}
  {empty_line:\\n}
  *normal_command@example C3 l5
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C2
    *normal_command@sc C1 l6
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:small case in example}
      {ignorable_delimiter:}}
    {normal_text: MORE text.\\n}
   *normal_command@end C1 l7
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
';


$result_texis{'sc_formatting_with_css'} = '@settitle In title @sc{my string} NEXT

@sc{in sc}. OUT.

@example
@sc{small case in example} MORE text.
@end example

';


$result_texts{'sc_formatting_with_css'} = '
IN SC. OUT.

SMALL CASE IN EXAMPLE MORE text.

';

$result_errors{'sc_formatting_with_css'} = '';

$result_nodes_list{'sc_formatting_with_css'} = '';

$result_sections_list{'sc_formatting_with_css'} = '';

$result_sectioning_root{'sc_formatting_with_css'} = '';

$result_headings_list{'sc_formatting_with_css'} = '';

1;
