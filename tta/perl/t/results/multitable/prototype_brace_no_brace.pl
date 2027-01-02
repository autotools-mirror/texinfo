use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'prototype_brace_no_brace'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@multitable C2 l1
  |max_columns:{1}
   *arguments_line C2
    *argument C4 l1
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:aa}
     {ignorable_delimiter:}}
    *argument C3
     {ignorable_space: }
     {normal_text:bb}
     {ignorable_space:\\n}
   *normal_command@end C1 l2
   |text_arg:{multitable}
    *argument C3
     {ignorable_space: }
     {normal_text:multitable}
     {ignorable_space:\\n}
';


$result_texis{'prototype_brace_no_brace'} = '@multitable {aa} bb
@end multitable
';


$result_texts{'prototype_brace_no_brace'} = '';

$result_errors{'prototype_brace_no_brace'} = '';

$result_nodes_list{'prototype_brace_no_brace'} = '';

$result_sections_list{'prototype_brace_no_brace'} = '';

$result_sectioning_root{'prototype_brace_no_brace'} = '';

$result_headings_list{'prototype_brace_no_brace'} = '';


$result_converted{'plaintext'}->{'prototype_brace_no_brace'} = '';


$result_converted{'html_text'}->{'prototype_brace_no_brace'} = '';


$result_converted{'xml'}->{'prototype_brace_no_brace'} = '<multitable endspaces=" "><columnprototypes><columnprototype bracketed="on"> aa</columnprototype> bb
</columnprototypes>
</multitable>
';

1;
