use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'node_too_much_args'} = '*document_root C2
 *before_node_section C1
  *preamble
 *normal_command@node C1 l1 {first}
 |node_number:{1}
 |target_identifier:{first}
  *arguments_line C4
   *argument C2
    {ignorable_leading_space: }
    {normal_text:first}
   *argument C2
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
   *argument C2
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
   *argument C5
   |manual_content:A{3|3}
    {ignorable_delimiter:,}
    {ignorable_leading_space:  }
    {normal_text:(}
    {normal_text:dir}
    {normal_text:)}
';


$result_texis{'node_too_much_args'} = '@node first, , ,  (dir)';


$result_texts{'node_too_much_args'} = '';

$result_errors{'node_too_much_args'} = '* W l1|superfluous arguments for node
 warning: superfluous arguments for node

';

$result_nodes_list{'node_too_much_args'} = '1|first
 node_directions:
  up->(dir)
';

$result_sections_list{'node_too_much_args'} = '';

$result_sectioning_root{'node_too_much_args'} = '';

$result_headings_list{'node_too_much_args'} = '';

1;
