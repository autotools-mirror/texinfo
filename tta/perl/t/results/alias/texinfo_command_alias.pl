use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'texinfo_command_alias'} = '*document_root C1
 *before_node_section C7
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
   |misc_args:A{strong|mystrong}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:strong = mystrong}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:!!aa!!\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@mystrong C1
    >|alias_of:{strong}
     >*argument C3
      >{ignorable_delimiter:{}
      >{raw:aa}
      >{ignorable_delimiter:}}
   >macro_expansion<end;1><p:6>
  {empty_line:\\n}
  *normal_command@definfoenclose C1 l9
  |misc_args:A{mystrong|;|:}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:mystrong,;,:}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C2
   *definfoenclose_command@mystrong C1 l11
   |alias_of:{strong}
   |infoenclose_begin:{;}
   |infoenclose_end:{:}
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:bb}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
';


$result_texis{'texinfo_command_alias'} = '@macro mystrong {arg}
!!\\arg\\!!
@end macro

@alias strong = mystrong

!!aa!!

@definfoenclose mystrong,;,:

@mystrong{bb}

';


$result_texts{'texinfo_command_alias'} = '

!!aa!!


bb

';

$result_errors{'texinfo_command_alias'} = '* W l9|@definfoenclose is obsolete
 warning: @definfoenclose is obsolete

';

$result_nodes_list{'texinfo_command_alias'} = '';

$result_sections_list{'texinfo_command_alias'} = '';

$result_sectioning_root{'texinfo_command_alias'} = '';

$result_headings_list{'texinfo_command_alias'} = '';


$result_converted{'plaintext'}->{'texinfo_command_alias'} = '!!aa!!

   ;bb:

';

1;
