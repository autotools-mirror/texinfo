use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'non_character_prepended_upper_case_accent'} = '*document_root C1
 *before_node_section C2
  *preamble
  *paragraph C4
   *normal_command@udotaccent C1 l1
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:R}
     {ignorable_delimiter:}}
   {normal_text:.  A\\n}
   *normal_command@sc C1 l2
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@udotaccent C1 l2
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:R}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:.  B}
';


$result_texis{'non_character_prepended_upper_case_accent'} = '@udotaccent{R}.  A
@sc{@udotaccent{R}}.  B';


$result_texts{'non_character_prepended_upper_case_accent'} = '.R.  A
.R.  B';

$result_errors{'non_character_prepended_upper_case_accent'} = '';

$result_nodes_list{'non_character_prepended_upper_case_accent'} = '';

$result_sections_list{'non_character_prepended_upper_case_accent'} = '';

$result_sectioning_root{'non_character_prepended_upper_case_accent'} = '';

$result_headings_list{'non_character_prepended_upper_case_accent'} = '';


$result_converted{'plaintext'}->{'non_character_prepended_upper_case_accent'} = '.R. A .R. B
';

1;
