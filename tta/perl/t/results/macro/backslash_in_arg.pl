use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'backslash_in_arg'} = '*document_root C3
 *before_node_section C1
  *preamble
 *normal_command@node C1 l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@node C9 l2 {chap}
 |node_isindex:{1}
 |node_number:{2}
 |target_identifier:{chap}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chap}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@macro C3 l4
  |formal_args:A{TEXT}
  |macro_name:{funindex}
   *arguments_line C2
    *argument C3
     {ignorable_leading_space: }
     {raw:funindex}
     {ignorable_leading_space: }
    *argument C4
     {ignorable_delimiter:{}
     {raw:TEXT}
     {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   {raw:@findex \\TEXT\\\\n}
   *normal_command@end C1 l6
   |text_arg:{macro}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:macro}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >macro_expansion<start;1><p:1>
   >*macro_call_line@funindex C1
    >*argument C2
     >{ignorable_leading_space: }
     >{normal_text:\\\\q}
  *index_entry_command@findex C1 l8:@funindex
  |element_node:{chap}
  |index_entry:I{fn,1}
  >SOURCEMARKS
  >macro_expansion<start;2>
   >*macro_call@funindex C1
    >*argument C3
     >{ignorable_delimiter:{}
     >{raw:\\r}
     >>SOURCEMARKS
     >>macro_arg_escape_backslash<1>
     >{ignorable_delimiter:}}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:\\\\q}
    >SOURCEMARKS
    >macro_expansion<end;1><p:3>
    {ignorable_leading_space:\\n}
  *index_entry_command@findex C1 l9:@funindex
  |element_node:{chap}
  |index_entry:I{fn,2}
  >SOURCEMARKS
  >macro_expansion<start;3>
   >*macro_call_line@funindex C1
    >*argument C2
     >{ignorable_leading_space: }
     >{normal_text:\\q}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:\\r}
    >SOURCEMARKS
    >macro_expansion<end;2><p:2>
    {ignorable_leading_space:\\n}
  *index_entry_command@findex C1 l10:@funindex
  |element_node:{chap}
  |index_entry:I{fn,3}
  >SOURCEMARKS
  >macro_expansion<start;4>
   >*macro_call@funindex C1
    >*argument C3
     >{ignorable_delimiter:{}
     >{raw:\\r}
     >{ignorable_delimiter:}}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:\\q}
    >SOURCEMARKS
    >macro_expansion<end;3><p:2>
    {ignorable_leading_space:\\n}
  *index_entry_command@findex C1 l11:@funindex
  |element_node:{chap}
  |index_entry:I{fn,4}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:\\r}
    >SOURCEMARKS
    >macro_expansion<end;4><p:2>
    {ignorable_leading_space:\\n}
  *normal_command@printindex C1 l12
  |global_command_number:{1}
  |misc_args:A{fn}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:fn}
    {ignorable_leading_space:\\n}
';


$result_texis{'backslash_in_arg'} = '@node Top
@node chap

@macro funindex {TEXT}
@findex \\TEXT\\
@end macro

@findex \\\\q
@findex \\r
@findex \\q
@findex \\r
@printindex fn
';


$result_texts{'backslash_in_arg'} = '

';

$result_errors{'backslash_in_arg'} = '* W l2|node `chap\' not in menu
 warning: node `chap\' not in menu

';

$result_nodes_list{'backslash_in_arg'} = '1|Top
 node_directions:
  next->chap
2|chap
 node_directions:
  prev->Top
';

$result_sections_list{'backslash_in_arg'} = '';

$result_sectioning_root{'backslash_in_arg'} = '';

$result_headings_list{'backslash_in_arg'} = '';

$result_indices_sort_strings{'backslash_in_arg'} = 'fn:
 \\\\q
 \\q
 \\r
 \\r
';

1;
