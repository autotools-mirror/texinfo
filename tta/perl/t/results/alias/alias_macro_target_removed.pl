use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'alias_macro_target_removed'} = '*document_root C1
 *before_node_section C6
  *preamble C4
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
   |misc_args:A{new|mystrong}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:new = mystrong}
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
  {empty_line:\\n}
  *normal_command@unmacro C1
   *argument C3
    {ignorable_leading_space: }
    {raw:mystrong}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:bb\\n}
';


$result_texis{'alias_macro_target_removed'} = '@macro mystrong {arg}
!!\\arg\\!!
@end macro

@alias new = mystrong

!!aa!!

@unmacro mystrong

bb
';


$result_texts{'alias_macro_target_removed'} = '

!!aa!!


bb
';

$result_errors{'alias_macro_target_removed'} = '* E l11|unknown command `mystrong\'
 unknown command `mystrong\'

* E l11|misplaced {
 misplaced {

* E l11|misplaced }
 misplaced }

';

$result_nodes_list{'alias_macro_target_removed'} = '';

$result_sections_list{'alias_macro_target_removed'} = '';

$result_sectioning_root{'alias_macro_target_removed'} = '';

$result_headings_list{'alias_macro_target_removed'} = '';

1;
