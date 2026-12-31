use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_for_end'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{myend}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:myend}
      {ignorable_leading_space:\\n}
    {raw:@end\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *normal_command@cartouche C2 l5
   *arguments_line C1
    *argument C1
    >SOURCEMARKS
    >macro_expansion<start;1>
     >*macro_call@myend C1
      >*argument C2
       >{ignorable_delimiter:{}
       >{ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l6:@myend
   |text_arg:{cartouche}
    *argument C3
     {ignorable_leading_space: }
     >SOURCEMARKS
     >macro_expansion<end;1>
     {normal_text:cartouche}
     {ignorable_leading_space:\\n}
';


$result_texis{'macro_for_end'} = '@macro myend
@end
@end macro

@cartouche
@end cartouche
';


$result_texts{'macro_for_end'} = '
';

$result_errors{'macro_for_end'} = '';

$result_nodes_list{'macro_for_end'} = '';

$result_sections_list{'macro_for_end'} = '';

$result_sectioning_root{'macro_for_end'} = '';

$result_headings_list{'macro_for_end'} = '';

1;
