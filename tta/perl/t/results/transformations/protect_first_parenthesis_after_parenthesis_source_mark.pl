use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'protect_first_parenthesis_after_parenthesis_source_mark'} = '*document_root C1
 *before_node_section C3
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{vvv}
    *arguments_line C2
     *argument C3
      {ignorable_leading_space: }
      {raw:vvv}
      {ignorable_leading_space: }
     *argument C3
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:(\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *normal_command@anchor C1 l5
  |target_identifier:{_0028my_005ff_0029}
   *argument C4
    {ignorable_delimiter:{}
    >SOURCEMARKS
    >macro_expansion<start;1><p:1>
     >*macro_call@vvv C1
      >*argument C2
       >{ignorable_delimiter:{}
       >{ignorable_delimiter:}}
    *normal_command@asis C1
     *argument C3
      {ignorable_delimiter:{}
      >SOURCEMARKS
      >macro_expansion<end;1><p:1>
      {normal_text:(}
      {ignorable_delimiter:}}
    {normal_text:my_f)}
    {ignorable_delimiter:}}
  *paragraph C1
   {normal_text:.\\n}
';


$result_texis{'protect_first_parenthesis_after_parenthesis_source_mark'} = '@macro vvv {}
(
@end macro

@anchor{@asis{(}my_f)}.
';


$result_texts{'protect_first_parenthesis_after_parenthesis_source_mark'} = '
.
';

$result_errors{'protect_first_parenthesis_after_parenthesis_source_mark'} = '* E l5|syntax for an external node used for `(my_f)\'
 syntax for an external node used for `(my_f)\'

';

$result_nodes_list{'protect_first_parenthesis_after_parenthesis_source_mark'} = '';

$result_sections_list{'protect_first_parenthesis_after_parenthesis_source_mark'} = '';

$result_sectioning_root{'protect_first_parenthesis_after_parenthesis_source_mark'} = '';

$result_headings_list{'protect_first_parenthesis_after_parenthesis_source_mark'} = '';

1;
