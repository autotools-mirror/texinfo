use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'multitable_not_closed'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@multitable C1 l1
  |max_columns:{2}
   *arguments_line C3
    *argument C4 l1
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:r}
     {ignorable_delimiter:}}
    *argument C4 l1
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:t}
     {ignorable_delimiter:}}
    *argument C1
     {ignorable_space:\\n}
';


$result_texis{'multitable_not_closed'} = '@multitable {r} {t}
';


$result_texts{'multitable_not_closed'} = '';

$result_errors{'multitable_not_closed'} = '* E l1|no matching `@end multitable\'
 no matching `@end multitable\'

';

$result_nodes_list{'multitable_not_closed'} = '';

$result_sections_list{'multitable_not_closed'} = '';

$result_sectioning_root{'multitable_not_closed'} = '';

$result_headings_list{'multitable_not_closed'} = '';

1;
