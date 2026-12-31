use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'texinfo_command_alias_indirect_before'} = '*document_root C1
 *before_node_section C2
  *preamble C6
   *normal_command@macro C3 l1
   |formal_args:A{arg}
   |macro_name:{mystrong}
    *arguments_line C2
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:mystrong}
      {ignorable_space_after: }
     *line_following_arg C4
      {ignorable_delimiter:{}
      {raw:arg}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:!!\\arg\\!!\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@alias C1 l5
   |misc_args:A{new|strong}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:new = strong}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@alias C1 l7
   |misc_args:A{strong|mystrong}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:strong = mystrong}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C2
   *normal_command@strong C1 l9
   |alias_of:{new}
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:aa}
     {ignorable_delimiter:}}
   {normal_text:\\n}
';


$result_texis{'texinfo_command_alias_indirect_before'} = '@macro mystrong {arg}
!!\\arg\\!!
@end macro

@alias new = strong

@alias strong = mystrong

@strong{aa}
';


$result_texts{'texinfo_command_alias_indirect_before'} = '


aa
';

$result_errors{'texinfo_command_alias_indirect_before'} = '';

$result_nodes_list{'texinfo_command_alias_indirect_before'} = '';

$result_sections_list{'texinfo_command_alias_indirect_before'} = '';

$result_sectioning_root{'texinfo_command_alias_indirect_before'} = '';

$result_headings_list{'texinfo_command_alias_indirect_before'} = '';


$result_converted{'plaintext'}->{'texinfo_command_alias_indirect_before'} = '*aa*
';

1;
