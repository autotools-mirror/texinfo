use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'spaces_after_unknown_command_in_call'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@linemacro C5 l1
   |formal_args:A{first|second|rest}
   |macro_name:{mylinecommand}
    *arguments_line C4
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:mylinecommand}
      {ignorable_space_after: }
     *line_following_arg C2
      {ignorable_delimiter:{}
      {raw:first}
     *line_following_arg C3
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:second}
     *line_following_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:rest}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:@defblock\\n}
    {raw:@defline category \\first\\ A \\second\\ B \\rest\\\\n}
    {raw:@end defblock\\n}
    *normal_command@end C1 l5
    |text_arg:{linemacro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:linemacro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >linemacro_expansion<start;1><p:1>
    >*linemacro_call@mylinecommand C3
     >*line_following_arg C2
      >{ignorable_leading_space: }
      >{raw:@abc}
     >*line_following_arg C4
      >{ignorable_leading_space: }
      >{ignorable_delimiter:{}
      >{raw:d}
      >{ignorable_delimiter:}}
     >*line_following_arg C2
      >{ignorable_leading_space: }
      >{raw:@ringaccent b rest}
  *normal_command@defblock C3 l7:@mylinecommand
   *arguments_line C1
    *line_arg C1
     {ignorable_leading_space:\\n}
   *normal_command@defline C1 l7:@mylinecommand
   |def_command:{defline}
   |original_def_cmdname:{defline}
    *line_arg C13
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:category}
     {spaces:  }
     *def_name C1
      *def_line_arg C1
       {normal_text:A}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:d}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:B}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@ringaccent C2 l7:@mylinecommand
        {space_after_cmd_before_arg: }
        *following_arg C1
         {normal_text:b}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:rest}
     {ignorable_space_after:\\n}
   *normal_command@end C1 l7:@mylinecommand
   |text_arg:{defblock}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:defblock}
     >SOURCEMARKS
     >linemacro_expansion<end;1><p:8>
     {ignorable_space_after:\\n}
';


$result_texis{'spaces_after_unknown_command_in_call'} = '@linemacro mylinecommand {first, second, rest}
@defblock
@defline category \\first\\ A \\second\\ B \\rest\\
@end defblock
@end linemacro

@defblock
@defline category  A d B @ringaccent b rest
@end defblock
';


$result_texts{'spaces_after_unknown_command_in_call'} = '
category: A d B b* rest
';

$result_errors{'spaces_after_unknown_command_in_call'} = '* E l7:@mylinecommand|unknown command `abc\'
 unknown command `abc\' (possibly involving @mylinecommand)

';

$result_nodes_list{'spaces_after_unknown_command_in_call'} = '';

$result_sections_list{'spaces_after_unknown_command_in_call'} = '';

$result_sectioning_root{'spaces_after_unknown_command_in_call'} = '';

$result_headings_list{'spaces_after_unknown_command_in_call'} = '';

1;
