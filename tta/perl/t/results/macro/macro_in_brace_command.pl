use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_in_brace_command'} = '*document_root C1
 *before_node_section C2
  *preamble C4
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{foo}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:foo}
      {ignorable_leading_space:\\n}
    {raw:foo-expansion\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l5
   |formal_args:A{}
   |macro_name:{abar}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:abar}
      {ignorable_leading_space:\\n}
    {raw:bar-expansion\\n}
    *normal_command@end C1 l7
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *normal_command@itemize C3 l9
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@bullet l9
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l10
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     *normal_command@email C1 l10
      *argument C5
       {ignorable_delimiter:{}
       >SOURCEMARKS
       >macro_expansion<start;1><p:1>
        >*macro_call@foo C1
         >*argument C2
          >{ignorable_delimiter:{}
          >{ignorable_delimiter:}}
       {normal_text:foo-expansion}
       >SOURCEMARKS
       >macro_expansion<end;1><p:13>
       *normal_command@@
       >SOURCEMARKS
       >macro_expansion<start;2>
        >*macro_call@abar C1
         >*argument C2
          >{ignorable_delimiter:{}
          >{ignorable_delimiter:}}
       {normal_text:bar-expansion}
       >SOURCEMARKS
       >macro_expansion<end;2><p:13>
       {ignorable_delimiter:}}
     {normal_text:,\\n}
     {normal_text:  also helped.\\n}
   *normal_command@end C1 l12
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
';


$result_texis{'macro_in_brace_command'} = '@macro foo
foo-expansion
@end macro

@macro abar
bar-expansion
@end macro

@itemize @bullet
@item @email{foo-expansion@@bar-expansion},
  also helped.
@end itemize
';


$result_texts{'macro_in_brace_command'} = '

foo-expansion@bar-expansion,
  also helped.
';

$result_errors{'macro_in_brace_command'} = '';

$result_nodes_list{'macro_in_brace_command'} = '';

$result_sections_list{'macro_in_brace_command'} = '';

$result_sectioning_root{'macro_in_brace_command'} = '';

$result_headings_list{'macro_in_brace_command'} = '';

1;
