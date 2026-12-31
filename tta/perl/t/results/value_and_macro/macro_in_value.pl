use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_in_value'} = '*document_root C1
 *before_node_section C4
  *preamble C4
   *normal_command@macro C5 l1
   |formal_args:A{}
   |macro_name:{ab}
    *arguments_line C1
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:ab}
      {ignorable_space_after:\\n}
    {raw:a\\n}
    {raw:\\n}
    {raw:b\\n}
    *normal_command@end C1 l5
    |text_arg:{macro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@set C2
    *line_following_arg C2
     {ignorable_leading_space: }
     {raw:flagab}
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:@ab}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:flagab: a\\n}
   >SOURCEMARKS
   >value_expansion<start;1><p:8>{@ab}
    >*normal_command@value C1
     >*brace_arg C3
      >{ignorable_delimiter:{}
      >{normal_text:flagab}
      >{ignorable_delimiter:}}
   >macro_expansion<start;1><p:8>
    >*macro_call@ab
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
   >SOURCEMARKS
   >macro_expansion<end;1><p:1>
   >value_expansion<end;1><p:1>
';


$result_texis{'macro_in_value'} = '@macro ab
a

b
@end macro

@set flagab @ab

flagab: a

b
';


$result_texts{'macro_in_value'} = '

flagab: a

b
';

$result_errors{'macro_in_value'} = '';

$result_nodes_list{'macro_in_value'} = '';

$result_sections_list{'macro_in_value'} = '';

$result_sectioning_root{'macro_in_value'} = '';

$result_headings_list{'macro_in_value'} = '';

1;
