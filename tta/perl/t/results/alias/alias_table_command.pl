use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'alias_table_command'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@alias C1 l1
   |misc_args:A{myalias|code}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:myalias = code}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *normal_command@table C3 l3
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@code l3
     |alias_of:{myalias}
     {ignorable_leading_space:\\n}
   *table_entry C1
    *table_term C1
     *normal_command@item C1 l4
      *argument C3
       {ignorable_leading_space: }
       {normal_text:table item (code)}
       {ignorable_leading_space:\\n}
   *normal_command@end C1 l5
   |text_arg:{table}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:table}
     {ignorable_leading_space:\\n}
';


$result_texis{'alias_table_command'} = '@alias myalias = code

@table @code
@item table item (code)
@end table
';


$result_texts{'alias_table_command'} = '
table item (code)
';

$result_errors{'alias_table_command'} = '';

$result_nodes_list{'alias_table_command'} = '';

$result_sections_list{'alias_table_command'} = '';

$result_sectioning_root{'alias_table_command'} = '';

$result_headings_list{'alias_table_command'} = '';

1;
