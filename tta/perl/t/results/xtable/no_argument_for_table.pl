use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'no_argument_for_table'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@table C3 l1
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *table_entry C2
    *table_term C1
     *normal_command@item C1 l2
      *argument C3
       {ignorable_leading_space: }
       {normal_text:item}
       {ignorable_leading_space:\\n}
    *table_definition C1
     *paragraph C1
      {normal_text:In item.\\n}
   *normal_command@end C1 l4
   |text_arg:{table}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:table}
     {ignorable_leading_space:\\n}
';


$result_texis{'no_argument_for_table'} = '@table
@item item
In item.
@end table
';


$result_texts{'no_argument_for_table'} = 'item
In item.
';

$result_errors{'no_argument_for_table'} = '* E l1|missing @table argument
 missing @table argument

';

$result_nodes_list{'no_argument_for_table'} = '';

$result_sections_list{'no_argument_for_table'} = '';

$result_sectioning_root{'no_argument_for_table'} = '';

$result_headings_list{'no_argument_for_table'} = '';

1;
