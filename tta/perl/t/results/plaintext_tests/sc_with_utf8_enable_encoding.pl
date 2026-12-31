use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'sc_with_utf8_enable_encoding'} = '*document_root C1
 *before_node_section C2
  *preamble C1
   *normal_command@documentencoding C1 l1
   |global_command_number:{1}
   |input_encoding_name:{utf-8}
   |text_arg:{utf-8}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:utf-8}
     {ignorable_leading_space:\\n}
  *paragraph C2
   *normal_command@sc C1 l2
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:in sc}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'sc_with_utf8_enable_encoding'} = '@documentencoding utf-8
@sc{in sc}.
';


$result_texts{'sc_with_utf8_enable_encoding'} = 'IN SC.
';

$result_errors{'sc_with_utf8_enable_encoding'} = '';

$result_nodes_list{'sc_with_utf8_enable_encoding'} = '';

$result_sections_list{'sc_with_utf8_enable_encoding'} = '';

$result_sectioning_root{'sc_with_utf8_enable_encoding'} = '';

$result_headings_list{'sc_with_utf8_enable_encoding'} = '';


$result_converted{'plaintext'}->{'sc_with_utf8_enable_encoding'} = 'IN SC.
';

1;
