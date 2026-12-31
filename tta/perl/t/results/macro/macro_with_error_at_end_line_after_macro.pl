use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_with_error_at_end_line_after_macro'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{string}
   |macro_name:{witherror}
    *arguments_line C2
     *argument C2
      {ignorable_leading_space: }
      {raw:witherror}
     *argument C4
      {ignorable_delimiter:{}
      {raw:string}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:@center\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >macro_expansion<start;1><p:1>
    >*macro_call@witherror C1
     >*argument C3
      >{ignorable_delimiter:{}
      >{raw:aaa}
      >{ignorable_delimiter:}}
  *normal_command@center C1 l5:@witherror
   *argument C1
    {ignorable_leading_space:\\n}
    >SOURCEMARKS
    >macro_expansion<end;1>
';


$result_texis{'macro_with_error_at_end_line_after_macro'} = '@macro witherror{string}
@center
@end macro

@center
';


$result_texts{'macro_with_error_at_end_line_after_macro'} = '

';

$result_errors{'macro_with_error_at_end_line_after_macro'} = '* W l5:@witherror|@center missing argument
 warning: @center missing argument (possibly involving @witherror)

';

$result_nodes_list{'macro_with_error_at_end_line_after_macro'} = '';

$result_sections_list{'macro_with_error_at_end_line_after_macro'} = '';

$result_sectioning_root{'macro_with_error_at_end_line_after_macro'} = '';

$result_headings_list{'macro_with_error_at_end_line_after_macro'} = '';

1;
