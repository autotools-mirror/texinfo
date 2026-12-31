use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'comma_value_in_macro_arg'} = '*document_root C1
 *before_node_section C2
  *preamble C4
   *normal_command@set C2
    *argument C2
     {ignorable_leading_space: }
     {raw:comma}
    *argument C3
     {ignorable_leading_space: }
     {raw:,}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l3
   |formal_args:A{arg1|arg2}
   |macro_name:{macro1}
    *arguments_line C3
     *argument C3
      {ignorable_leading_space: }
      {raw:macro1}
      {ignorable_leading_space: }
     *argument C4
      {ignorable_delimiter:{}
      {ignorable_leading_space: }
      {raw:arg1}
      {ignorable_leading_space: }
     *argument C6
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:arg2}
      {ignorable_leading_space: }
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:result: @emph{\\arg1\\} protected \\\\ -> \\\\arg1\\\\ @emph{\\arg2\\}\\n}
    *normal_command@end C1 l5
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C5
   {normal_text:result: }
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@macro1 C2
     >{space_after_cmd_before_arg: }
     >*argument C4
      >{ignorable_delimiter:{}
      >{ignorable_leading_space: }
      >{raw:arg1 @value{comma} arg2 }
      >{ignorable_delimiter:}}
   *normal_command@emph C1 l7:@macro1
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:arg1 , arg2 }
     >SOURCEMARKS
     >value_expansion<start;1><p:5>{,}
      >*normal_command@value C1
       >*argument C3
        >{ignorable_delimiter:{}
        >{normal_text:comma}
        >{ignorable_delimiter:}}
     >value_expansion<end;1><p:6>
     {ignorable_delimiter:}}
   {normal_text: protected \\ -> \\arg1\\ }
   *normal_command@emph C1 l7:@macro1
   >SOURCEMARKS
   >macro_expansion<end;1>
    *argument C2
     {ignorable_delimiter:{}
     {ignorable_delimiter:}}
   {normal_text:\\n}
';


$result_texis{'comma_value_in_macro_arg'} = '@set comma ,

@macro macro1 { arg1 , arg2 }
result: @emph{\\arg1\\} protected \\\\ -> \\\\arg1\\\\ @emph{\\arg2\\}
@end macro

result: @emph{arg1 , arg2 } protected \\ -> \\arg1\\ @emph{}
';


$result_texts{'comma_value_in_macro_arg'} = '

result: arg1 , arg2  protected \\ -> \\arg1\\ 
';

$result_errors{'comma_value_in_macro_arg'} = '';

$result_nodes_list{'comma_value_in_macro_arg'} = '';

$result_sections_list{'comma_value_in_macro_arg'} = '';

$result_sectioning_root{'comma_value_in_macro_arg'} = '';

$result_headings_list{'comma_value_in_macro_arg'} = '';

1;
