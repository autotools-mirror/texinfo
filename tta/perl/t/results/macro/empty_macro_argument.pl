use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'empty_macro_argument'} = '*document_root C1
 *before_node_section C6
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{mymacro}
    *arguments_line C2
     *argument C2
      {ignorable_leading_space: }
      {raw:mymacro}
     *argument C3
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:text\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:text text text text\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@mymacro C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   >macro_expansion<end;1><p:4>
   >macro_expansion<start;2><p:5>
    >*macro_call@mymacro C1
     >*argument C3
      >{ignorable_delimiter:{}
      >{ignorable_leading_space: }
      >{ignorable_delimiter:}}
   >macro_expansion<end;2><p:9>
   >macro_expansion<start;3><p:10>
    >*macro_call@mymacro C1
     >*argument C3
      >{ignorable_delimiter:{}
      >{ignorable_leading_space:  }
      >{ignorable_delimiter:}}
   >macro_expansion<end;3><p:14>
   >macro_expansion<start;4><p:15>
    >*macro_call@mymacro C1
     >*argument C4
      >{ignorable_delimiter:{}
      >{ignorable_leading_space:  }
      >{raw:x}
      >{ignorable_delimiter:}}
   >macro_expansion<end;4><p:19>
  {empty_line:\\n}
  *normal_command@macro C3 l7
  |formal_args:A{arg}
  |macro_name:{mytwo}
   *arguments_line C2
    *argument C2
     {ignorable_leading_space: }
     {raw:mytwo}
    *argument C4
     {ignorable_delimiter:{}
     {raw:arg}
     {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   {raw:X\\arg\\X\\n}
   *normal_command@end C1 l9
   |text_arg:{macro}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:macro}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:XX XX XX XxX}
   >SOURCEMARKS
   >macro_expansion<start;5>
    >*macro_call@mytwo C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   >macro_expansion<end;5><p:2>
   >macro_expansion<start;6><p:3>
    >*macro_call@mytwo C1
     >*argument C3
      >{ignorable_delimiter:{}
      >{ignorable_leading_space: }
      >{ignorable_delimiter:}}
   >macro_expansion<end;6><p:5>
   >macro_expansion<start;7><p:6>
    >*macro_call@mytwo C1
     >*argument C3
      >{ignorable_delimiter:{}
      >{ignorable_leading_space:  }
      >{ignorable_delimiter:}}
   >macro_expansion<end;7><p:8>
   >macro_expansion<start;8><p:9>
    >*macro_call@mytwo C1
     >*argument C4
      >{ignorable_delimiter:{}
      >{ignorable_leading_space:  }
      >{raw:x}
      >{ignorable_delimiter:}}
   >macro_expansion<end;8><p:12>
';


$result_texis{'empty_macro_argument'} = '@macro mymacro{}
text
@end macro

text text text text

@macro mytwo{arg}
X\\arg\\X
@end macro

XX XX XX XxX';


$result_texts{'empty_macro_argument'} = '
text text text text


XX XX XX XxX';

$result_errors{'empty_macro_argument'} = '* E l5|macro `mymacro\' declared without argument called with an argument
 macro `mymacro\' declared without argument called with an argument

';

$result_nodes_list{'empty_macro_argument'} = '';

$result_sections_list{'empty_macro_argument'} = '';

$result_sectioning_root{'empty_macro_argument'} = '';

$result_headings_list{'empty_macro_argument'} = '';

1;
