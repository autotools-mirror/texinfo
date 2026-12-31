use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_in_accent'} = '*document_root C1
 *before_node_section C4
  *preamble C4
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{aletter}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:aletter}
      {ignorable_leading_space:\\n}
    {raw:a\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l5
   |formal_args:A{}
   |macro_name:{aspace}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:aspace}
      {ignorable_leading_space:\\n}
    {raw:  \\n}
    *normal_command@end C1 l7
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C8
   *normal_command@ringaccent C2 l9
   >SOURCEMARKS
   >macro_expansion<end;1>
    {space_after_cmd_before_arg: }
    >SOURCEMARKS
    >macro_expansion<start;1><p:1>
     >*macro_call@aletter C1
      >*argument C2
       >{ignorable_delimiter:{}
       >{ignorable_delimiter:}}
    *argument C1
     {normal_text:a}
   {normal_text:.\\n}
   *normal_command@ringaccent C2 l10
   >SOURCEMARKS
   >macro_expansion<end;2>
    {space_after_cmd_before_arg:}
    >SOURCEMARKS
    >macro_expansion<start;2>
     >*macro_call@aletter C1
      >*argument C2
       >{ignorable_delimiter:{}
       >{ignorable_delimiter:}}
    *argument C1
     {normal_text:a}
   {normal_text:.\\n}
   *normal_command@~ C2 l11
   >SOURCEMARKS
   >macro_expansion<end;3>
    {space_after_cmd_before_arg:}
    >SOURCEMARKS
    >macro_expansion<start;3>
     >*macro_call@aletter C1
      >*argument C2
       >{ignorable_delimiter:{}
       >{ignorable_delimiter:}}
    *argument C1
     {normal_text:a}
   {normal_text:.\\n}
   *normal_command@~ C1 l12
    *argument C3
     {ignorable_delimiter:{}
     >SOURCEMARKS
     >macro_expansion<start;4><p:1>
      >*macro_call@aletter C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
     {normal_text:a}
     >SOURCEMARKS
     >macro_expansion<end;4><p:1>
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ringaccent C2 l14
   >SOURCEMARKS
   >macro_expansion<end;6>
    {space_after_cmd_before_arg:  }
    >SOURCEMARKS
    >macro_expansion<start;5>
     >*macro_call@aspace C1
      >*argument C2
       >{ignorable_delimiter:{}
       >{ignorable_delimiter:}}
    >macro_expansion<end;5><p:2>
    >macro_expansion<start;6><p:2>
     >*macro_call@aletter C1
      >*argument C2
       >{ignorable_delimiter:{}
       >{ignorable_delimiter:}}
    *argument C1
     {normal_text:a}
   {normal_text:.\\n}
';


$result_texis{'macro_in_accent'} = '@macro aletter
a
@end macro

@macro aspace
  
@end macro

@ringaccent a.
@ringaccenta.
@~a.
@~{a}.

@ringaccent  a.
';


$result_texts{'macro_in_accent'} = '

a*.
a*.
a~.
a~.

a*.
';

$result_errors{'macro_in_accent'} = '';

$result_nodes_list{'macro_in_accent'} = '';

$result_sections_list{'macro_in_accent'} = '';

$result_sectioning_root{'macro_in_accent'} = '';

$result_headings_list{'macro_in_accent'} = '';

1;
