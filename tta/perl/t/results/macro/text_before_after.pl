use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'text_before_after'} = '*document_root C1
 *before_node_section C2
  *preamble
  *paragraph C2
   {normal_text:before }
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{mymacro}
    *arguments_line C1
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:mymacro}
      {ignorable_space_after:\\n}
    {raw:in macro\\n}
    *normal_command@end C1 l3
    |text_arg:{macro after}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:macro after}
      {ignorable_space_after:\\n}
';


$result_texis{'text_before_after'} = 'before @macro mymacro
in macro
@end macro after
';


$result_texts{'text_before_after'} = 'before ';

$result_errors{'text_before_after'} = '* W l1|@macro should only appear at the beginning of a line
 warning: @macro should only appear at the beginning of a line

* E l3|bad argument to @end: macro after
 bad argument to @end: macro after

';

$result_nodes_list{'text_before_after'} = '';

$result_sections_list{'text_before_after'} = '';

$result_sectioning_root{'text_before_after'} = '';

$result_headings_list{'text_before_after'} = '';

1;
