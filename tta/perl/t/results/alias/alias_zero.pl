use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'alias_zero'} = '*document_root C1
 *before_node_section C2
  *preamble C1
   *normal_command@alias C1 l1
   |misc_args:A{0|strong}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:0 = strong}
     {ignorable_leading_space:\\n}
  *paragraph C2
   *normal_command@strong C1 l2
   |alias_of:{0}
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:g}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'alias_zero'} = '@alias 0 = strong
@strong{g}.
';


$result_texts{'alias_zero'} = 'g.
';

$result_errors{'alias_zero'} = '';

$result_nodes_list{'alias_zero'} = '';

$result_sections_list{'alias_zero'} = '';

$result_sectioning_root{'alias_zero'} = '';

$result_headings_list{'alias_zero'} = '';

1;
