use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'value_in_macro_body'} = '*document_root C1
 *before_node_section C2
  *preamble C4
   *normal_command@set C2
    *argument C2
     {ignorable_leading_space: }
     {raw:bodyarg}
    *argument C3
     {ignorable_leading_space: }
     {raw:\\arg\\}
     {ignorable_leading_space: \\n}
   {empty_line:\\n}
   *normal_command@macro C3 l3
   |formal_args:A{arg}
   |macro_name:{testvaluebody}
    *arguments_line C2
     *argument C3
      {ignorable_leading_space: }
      {raw:testvaluebody}
      {ignorable_leading_space: }
     *argument C6
      {ignorable_delimiter:{}
      {ignorable_leading_space: }
      {raw:arg}
      {ignorable_leading_space: }
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:result: @emph{\\@value{bodyarg}\\  }\\n}
    *normal_command@end C1 l5
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C3
   {normal_text:result: }
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@testvaluebody C1
     >*argument C3
      >{ignorable_delimiter:{}
      >{raw:macro_arg1}
      >{ignorable_delimiter:}}
   *normal_command@emph C1 l7:@testvaluebody
   >SOURCEMARKS
   >macro_expansion<end;1>
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:\\\\arg\\  }
     >SOURCEMARKS
     >value_expansion<start;1><p:1>{\\arg\\}
      >*normal_command@value C1
       >*argument C3
        >{ignorable_delimiter:{}
        >{normal_text:bodyarg}
        >{ignorable_delimiter:}}
     >value_expansion<end;1><p:6>
     {ignorable_delimiter:}}
   {normal_text:\\n}
';


$result_texis{'value_in_macro_body'} = '@set bodyarg \\arg\\ 

@macro testvaluebody { arg }
result: @emph{\\@value{bodyarg}\\  }
@end macro

result: @emph{\\\\arg\\  }
';


$result_texts{'value_in_macro_body'} = '

result: \\\\arg\\  
';

$result_errors{'value_in_macro_body'} = '* E l7|\\ in @testvaluebody expansion followed `@value{bodyarg}\' instead of parameter name or \\
 \\ in @testvaluebody expansion followed `@value{bodyarg}\' instead of parameter name or \\

';

$result_nodes_list{'value_in_macro_body'} = '';

$result_sections_list{'value_in_macro_body'} = '';

$result_sectioning_root{'value_in_macro_body'} = '';

$result_headings_list{'value_in_macro_body'} = '';

1;
