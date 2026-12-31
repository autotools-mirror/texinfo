use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'paragraph_and_macro'} = '*document_root C1
 *before_node_section C9
  *preamble C11
   *normal_command@macro C2 l1
   |formal_args:A{}
   |macro_name:{aempty}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:aempty}
      {ignorable_leading_space:\\n}
    *normal_command@end C1 l2
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l4
   |formal_args:A{}
   |macro_name:{aspace}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:aspace}
      {ignorable_leading_space:\\n}
    {raw:   \\n}
    *normal_command@end C1 l6
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l8
   |formal_args:A{}
   |macro_name:{word}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:word}
      {ignorable_leading_space:\\n}
    {raw:a word\\n}
    *normal_command@end C1 l10
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@aempty C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   >macro_expansion<end;1>
   {empty_line:\\n}
   {empty_line:    \\n}
   >SOURCEMARKS
   >macro_expansion<start;2><p:2>
    >*macro_call@aempty C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   >macro_expansion<end;2><p:2>
   {empty_line:\\n}
   {spaces_before_paragraph: }
   >SOURCEMARKS
   >macro_expansion<start;3>
    >*macro_call@aempty C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   >macro_expansion<end;3>
  *paragraph C1
   {normal_text:text after empty.\\n}
  {empty_line:\\n}
  {empty_line:   \\n}
  >SOURCEMARKS
  >macro_expansion<start;4>
   >*macro_call@aspace C1
    >*argument C2
     >{ignorable_delimiter:{}
     >{ignorable_delimiter:}}
  >macro_expansion<end;4><p:3>
  {empty_line:\\n}
  {empty_line:       \\n}
  >SOURCEMARKS
  >macro_expansion<start;5><p:2>
   >*macro_call@aspace C1
    >*argument C2
     >{ignorable_delimiter:{}
     >{ignorable_delimiter:}}
  >macro_expansion<end;5><p:5>
  {empty_line:\\n}
  {spaces_before_paragraph:    }
  >SOURCEMARKS
  >macro_expansion<start;6>
   >*macro_call@aspace C1
    >*argument C2
     >{ignorable_delimiter:{}
     >{ignorable_delimiter:}}
  >macro_expansion<end;6><p:3>
  *paragraph C1
   {normal_text:text after space.\\n}
';


$result_texis{'paragraph_and_macro'} = '@macro aempty
@end macro

@macro aspace
   
@end macro

@macro word
a word
@end macro



    

 text after empty.

   

       

    text after space.
';


$result_texts{'paragraph_and_macro'} = '




    

text after empty.

   

       

text after space.
';

$result_errors{'paragraph_and_macro'} = '';

$result_nodes_list{'paragraph_and_macro'} = '';

$result_sections_list{'paragraph_and_macro'} = '';

$result_sectioning_root{'paragraph_and_macro'} = '';

$result_headings_list{'paragraph_and_macro'} = '';

1;
