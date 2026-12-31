use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'line_after_recursive_call'} = '*document_root C1
 *before_node_section C2
  *preamble C1
   *normal_command@macro C5 l1
   |formal_args:A{}
   |macro_name:{mac}
    *arguments_line C1
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:mac}
      {ignorable_space_after:\\n}
    {raw:ggg\\n}
    {raw:@mac xxx\\n}
    {raw:fff\\n}
    *normal_command@end C1 l5
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
  *paragraph C3
   {normal_text:ggg\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@mac
   {normal_text: xxx\\n}
   >SOURCEMARKS
   >macro_expansion<2>
    >*macro_call@mac
   {normal_text:fff}
   >SOURCEMARKS
   >macro_expansion<end;1><p:3>
';


$result_texis{'line_after_recursive_call'} = '@macro mac
ggg
@mac xxx
fff
@end macro
ggg
 xxx
fff';


$result_texts{'line_after_recursive_call'} = 'ggg
 xxx
fff';

$result_errors{'line_after_recursive_call'} = '* E l6:@mac|recursive call of macro mac is not allowed; use @rmacro if needed
 recursive call of macro mac is not allowed; use @rmacro if needed (possibly involving @mac)

';

$result_nodes_list{'line_after_recursive_call'} = '';

$result_sections_list{'line_after_recursive_call'} = '';

$result_sectioning_root{'line_after_recursive_call'} = '';

$result_headings_list{'line_after_recursive_call'} = '';

1;
