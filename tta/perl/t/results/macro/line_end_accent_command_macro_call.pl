use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'line_end_accent_command_macro_call'} = '*document_root C1
 *before_node_section C11
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{expand}
    *arguments_line C2
     *argument C3
      {ignorable_leading_space: }
      {raw:expand}
      {ignorable_leading_space: }
     *argument C3
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:@center A @ringaccent \\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >macro_expansion<start;1><p:1>
    >*macro_call@expand C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
  *normal_command@center C1 l5:@expand
   *argument C4
    {ignorable_leading_space: }
    {normal_text:A }
    *normal_command@ringaccent C1 l5:@expand
     {space_after_cmd_before_arg: }
     >SOURCEMARKS
     >macro_expansion<end;1><p:1>
    {ignorable_leading_space:\\n}
  {spaces_before_paragraph: }
  *paragraph C1
   {normal_text:a\\n}
  {empty_line:\\n}
  *normal_command@macro C3 l8
  |formal_args:A{}
  |macro_name:{nospace}
   *arguments_line C2
    *argument C3
     {ignorable_leading_space: }
     {raw:nospace}
     {ignorable_leading_space: }
    *argument C3
     {ignorable_delimiter:{}
     {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   {raw:@center B @ringaccent\\n}
   *normal_command@end C1 l10
   |text_arg:{macro}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:macro}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >macro_expansion<start;2><p:1>
   >*macro_call@nospace C1
    >*argument C2
     >{ignorable_delimiter:{}
     >{ignorable_delimiter:}}
  *normal_command@center C1 l12:@nospace
   *argument C4
    {ignorable_leading_space: }
    {normal_text:B }
    *normal_command@ringaccent C1 l12:@nospace
     {space_after_cmd_before_arg:}
     >SOURCEMARKS
     >macro_expansion<end;2>
    {ignorable_leading_space:\\n}
  {spaces_before_paragraph: }
  *paragraph C1
   {normal_text:A\\n}
  {empty_line:\\n}
';


$result_texis{'line_end_accent_command_macro_call'} = '@macro expand {}
@center A @ringaccent 
@end macro

@center A @ringaccent 
 a

@macro nospace {}
@center B @ringaccent
@end macro

@center B @ringaccent
 A

';


$result_texts{'line_end_accent_command_macro_call'} = '
A *
a


B *
A

';

$result_errors{'line_end_accent_command_macro_call'} = '* W l5|command `@ringaccent\' must not be followed by new line
 warning: command `@ringaccent\' must not be followed by new line

* W l12|command `@ringaccent\' must not be followed by new line
 warning: command `@ringaccent\' must not be followed by new line

';

$result_nodes_list{'line_end_accent_command_macro_call'} = '';

$result_sections_list{'line_end_accent_command_macro_call'} = '';

$result_sectioning_root{'line_end_accent_command_macro_call'} = '';

$result_headings_list{'line_end_accent_command_macro_call'} = '';

1;
