use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'verb_with_brace_in_linemacro_call'} = '*document_root C1
 *before_node_section C3
  *preamble C2
   *normal_command@linemacro C3 l1
   |formal_args:A{a|b|c}
   |macro_name:{mycommand}
    *arguments_line C4
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:mycommand}
      {ignorable_space_after: }
     *line_following_arg C2
      {ignorable_delimiter:{}
      {raw:a}
     *line_following_arg C3
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:b}
     *line_following_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:c}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:\\a\\, \\b\\ \\c\\\\n}
    *normal_command@end C1 l3
    |text_arg:{linemacro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:linemacro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >linemacro_expansion<start;1><p:1>
    >*linemacro_call@mycommand C3
     >*line_following_arg C2
      >{ignorable_leading_space: }
      >{raw:@verb{: in }}
     >*line_following_arg C2
      >{ignorable_leading_space: }
      >{raw:verb}
     >*line_following_arg C2
      >{ignorable_leading_space: }
      >{raw::} other last}
  *paragraph C2
   *normal_command@verb C1 l5:@mycommand
    *brace_arg C5
     {ignorable_delimiter:{}
     {ignorable_delimiter::}
     {raw: in }, verb }
     {ignorable_delimiter::}
     {ignorable_delimiter:}}
   {normal_text: other last\\n}
   >SOURCEMARKS
   >linemacro_expansion<end;1><p:11>
  {empty_line:\\n}
';


$result_texis{'verb_with_brace_in_linemacro_call'} = '@linemacro mycommand {a, b, c}
\\a\\, \\b\\ \\c\\
@end linemacro

@verb{: in }, verb :} other last

';


$result_texts{'verb_with_brace_in_linemacro_call'} = '
 in }, verb  other last

';

$result_errors{'verb_with_brace_in_linemacro_call'} = '';

$result_nodes_list{'verb_with_brace_in_linemacro_call'} = '';

$result_sections_list{'verb_with_brace_in_linemacro_call'} = '';

$result_sectioning_root{'verb_with_brace_in_linemacro_call'} = '';

$result_headings_list{'verb_with_brace_in_linemacro_call'} = '';

1;
