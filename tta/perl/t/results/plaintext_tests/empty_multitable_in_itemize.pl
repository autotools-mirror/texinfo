use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'empty_multitable_in_itemize'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@itemize C3 l1
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {normal_text:a--n itemize line}
     {ignorable_leading_space:\\n}
   *normal_command@item C5 l2
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C1
     {normal_text:in macro\\n}
    {empty_line:\\n}
    *normal_command@multitable C2 l4
    |max_columns:{0}
     *arguments_line C1
      *argument C1
       {ignorable_leading_space:\\n}
     *normal_command@end C1 l5
     |text_arg:{multitable}
      *argument C3
       {ignorable_leading_space: }
       {normal_text:multitable}
       {ignorable_leading_space:\\n}
    {empty_line:\\n}
   *normal_command@end C1 l7
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
';


$result_texis{'empty_multitable_in_itemize'} = '@itemize a--n itemize line
@item in macro

@multitable
@end multitable

@end itemize
';


$result_texts{'empty_multitable_in_itemize'} = 'in macro


';

$result_errors{'empty_multitable_in_itemize'} = '* W l4|empty multitable
 warning: empty multitable

';

$result_nodes_list{'empty_multitable_in_itemize'} = '';

$result_sections_list{'empty_multitable_in_itemize'} = '';

$result_sectioning_root{'empty_multitable_in_itemize'} = '';

$result_headings_list{'empty_multitable_in_itemize'} = '';


$result_converted{'plaintext'}->{'empty_multitable_in_itemize'} = '   a-n itemize line in macro

';

1;
