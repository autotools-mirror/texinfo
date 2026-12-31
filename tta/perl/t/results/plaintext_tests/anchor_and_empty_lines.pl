use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'anchor_and_empty_lines'} = '*document_root C1
 *before_node_section C7
  *preamble
  *paragraph C1
   {normal_text:text 1.\\n}
  {empty_line:\\n}
  *normal_command@anchor C1 l3
  |target_identifier:{in-anchor}
   *brace_arg C3
    {ignorable_delimiter:{}
    {normal_text:in anchor}
    {ignorable_delimiter:}}
  {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:text 2.\\n}
';


$result_texis{'anchor_and_empty_lines'} = 'text 1.

@anchor{in anchor}

text 2.
';


$result_texts{'anchor_and_empty_lines'} = 'text 1.


text 2.
';

$result_errors{'anchor_and_empty_lines'} = '';

$result_nodes_list{'anchor_and_empty_lines'} = '';

$result_sections_list{'anchor_and_empty_lines'} = '';

$result_sectioning_root{'anchor_and_empty_lines'} = '';

$result_headings_list{'anchor_and_empty_lines'} = '';


$result_converted{'plaintext'}->{'anchor_and_empty_lines'} = 'text 1.

   text 2.
';

1;
