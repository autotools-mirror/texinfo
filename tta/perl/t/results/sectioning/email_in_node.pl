use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'email_in_node'} = '*document_root C2
 *before_node_section C1
  *preamble
 *normal_command@node C1 l1 {@email{ a } @email{c , d} @email{ , e}}
 |node_number:{1}
 |target_identifier:{a-c-}
  *arguments_line C1
   *argument C7
    {ignorable_leading_space: }
    *normal_command@email C1 l1
     *argument C5
      {ignorable_delimiter:{}
      {ignorable_leading_space: }
      {normal_text:a}
      {ignorable_leading_space: }
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@email C2 l1
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:c}
      {ignorable_leading_space: }
     *argument C4
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {normal_text:d}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@email C2 l1
     *argument C2
      {ignorable_delimiter:{}
      {ignorable_leading_space: }
     *argument C4
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {normal_text:e}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
';


$result_texis{'email_in_node'} = '@node @email{ a } @email{c , d} @email{ , e}
';


$result_texts{'email_in_node'} = '';

$result_errors{'email_in_node'} = '';

$result_nodes_list{'email_in_node'} = '1|@email{ a } @email{c , d} @email{ , e}
';

$result_sections_list{'email_in_node'} = '';

$result_sectioning_root{'email_in_node'} = '';

$result_headings_list{'email_in_node'} = '';

1;
