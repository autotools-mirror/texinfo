use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_expansion_in_set_comment_leading_spaces'} = '*document_root C1
 *before_node_section C1
  *preamble C4
   *normal_command@macro C3 l1
   |formal_args:A{a}
   |macro_name:{mymac}
    *arguments_line C2
     *argument C3
      {ignorable_leading_space: }
      {raw:mymac}
      {ignorable_leading_space: }
     *argument C4
      {ignorable_delimiter:{}
      {raw:a}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:@set flag \\a\\ @comment \\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >macro_expansion<start;1><p:1>
    >*macro_call@mymac C1
     >*argument C3
      >{ignorable_delimiter:{}
      >{raw:v}
      >{ignorable_delimiter:}}
   *normal_command@set C2
    *argument C2
     {ignorable_leading_space: }
     {raw:flag}
    *argument C4
     {ignorable_leading_space: }
     {raw:v}
     {ignorable_leading_space: }
     *normal_command@comment C1
      *argument C3
       {ignorable_leading_space:  }
       >SOURCEMARKS
       >macro_expansion<end;1><p:1>
       {raw:here}
       {ignorable_leading_space:\\n}
   {empty_line:\\n}
';


$result_texis{'macro_expansion_in_set_comment_leading_spaces'} = '@macro mymac {a}
@set flag \\a\\ @comment 
@end macro

@set flag v @comment  here

';


$result_texts{'macro_expansion_in_set_comment_leading_spaces'} = '

';

$result_errors{'macro_expansion_in_set_comment_leading_spaces'} = '';

$result_nodes_list{'macro_expansion_in_set_comment_leading_spaces'} = '';

$result_sections_list{'macro_expansion_in_set_comment_leading_spaces'} = '';

$result_sectioning_root{'macro_expansion_in_set_comment_leading_spaces'} = '';

$result_headings_list{'macro_expansion_in_set_comment_leading_spaces'} = '';

1;
