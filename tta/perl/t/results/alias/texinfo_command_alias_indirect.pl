use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'texinfo_command_alias_indirect'} = '*document_root C1
 *before_node_section C2
  *preamble C6
   *normal_command@macro C3 l1
   |formal_args:A{arg}
   |macro_name:{mystrong}
    *arguments_line C2
     *argument C3
      {ignorable_leading_space: }
      {raw:mystrong}
      {ignorable_leading_space: }
     *argument C4
      {ignorable_delimiter:{}
      {raw:arg}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:!!\\arg\\!!\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@alias C1 l5
   |misc_args:A{strong|mystrong}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:strong = mystrong}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@alias C1 l7
   |misc_args:A{new|strong}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:new = strong}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:!!aa!!\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@mystrong C1
    >|alias_of:{new}
     >*argument C3
      >{ignorable_delimiter:{}
      >{raw:aa}
      >{ignorable_delimiter:}}
   >macro_expansion<end;1><p:6>
';


$result_texis{'texinfo_command_alias_indirect'} = '@macro mystrong {arg}
!!\\arg\\!!
@end macro

@alias strong = mystrong

@alias new = strong

!!aa!!
';


$result_texts{'texinfo_command_alias_indirect'} = '


!!aa!!
';

$result_errors{'texinfo_command_alias_indirect'} = '';

$result_nodes_list{'texinfo_command_alias_indirect'} = '';

$result_sections_list{'texinfo_command_alias_indirect'} = '';

$result_sectioning_root{'texinfo_command_alias_indirect'} = '';

$result_headings_list{'texinfo_command_alias_indirect'} = '';


$result_converted{'plaintext'}->{'texinfo_command_alias_indirect'} = '!!aa!!
';

1;
