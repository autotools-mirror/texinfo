use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'encoding_us_ascii'} = '*document_root C2
 *before_node_section C2
  *before_beginning C1
   {empty_line:\\n}
  *preamble C2
   *normal_command@documentencoding C1 l2
   |global_command_number:{1}
   |input_encoding_name:{us-ascii}
   |text_arg:{US-ASCII}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:US-ASCII}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
 *normal_command@node C2 l4 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
';


$result_texis{'encoding_us_ascii'} = '
@documentencoding US-ASCII

@node Top

';


$result_texts{'encoding_us_ascii'} = '

';

$result_errors{'encoding_us_ascii'} = '';

$result_nodes_list{'encoding_us_ascii'} = '1|Top
';

$result_sections_list{'encoding_us_ascii'} = '';

$result_sectioning_root{'encoding_us_ascii'} = '';

$result_headings_list{'encoding_us_ascii'} = '';


$result_converted{'info'}->{'encoding_us_ascii'} = Encode::encode('utf-8', 'This is , produced from .


File: ,  Node: Top,  Up: (dir)


Tag Table:
Node: Top27

End Tag Table


Local Variables:
coding: iso-8859-1
End:
');

1;
