use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'leading_spaces_no_ignore'} = '*document_root C1
 *before_node_section C2
  *preamble C3
   *normal_command@macro C4 l1
   |formal_args:A{}
   |macro_name:{mymacro}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:mymacro}
      {ignorable_leading_space:\\n}
    {raw:  Some  here\\n}
    {raw:  text\\n}
    *normal_command@end C1 l4
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   {spaces_before_paragraph:  }
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@mymacro C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
  *paragraph C2
   {normal_text:Some  here\\n}
   {normal_text:  text\\n}
   >SOURCEMARKS
   >macro_expansion<end;1><p:6>
';


$result_texis{'leading_spaces_no_ignore'} = '@macro mymacro
  Some  here
  text
@end macro

  Some  here
  text
';


$result_texts{'leading_spaces_no_ignore'} = '
Some  here
  text
';

$result_errors{'leading_spaces_no_ignore'} = '';

$result_nodes_list{'leading_spaces_no_ignore'} = '';

$result_sections_list{'leading_spaces_no_ignore'} = '';

$result_sectioning_root{'leading_spaces_no_ignore'} = '';

$result_headings_list{'leading_spaces_no_ignore'} = '';

1;
