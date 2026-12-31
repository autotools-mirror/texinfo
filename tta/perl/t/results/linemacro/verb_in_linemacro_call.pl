use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'verb_in_linemacro_call'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@linemacro C6 l1
   |formal_args:A{a|b|c|d}
   |macro_name:{mycommand}
    *arguments_line C5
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
     *line_following_arg C3
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:c}
     *line_following_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:d}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:first \\a\\\\n}
    {raw:second \\b\\\\n}
    {raw:third \\c\\\\n}
    {raw:@defline \\a\\ \\d\\\\n}
    *normal_command@end C1 l6
    |text_arg:{linemacro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:linemacro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
  *normal_command@defblock C4 l8
   *arguments_line C1
    *line_arg C1
     {ignorable_leading_space:\\n}
   *before_defline C1
    *paragraph C7
     {normal_text:first Name\\n}
     >SOURCEMARKS
     >linemacro_expansion<start;1>
      >*linemacro_call@mycommand C4
       >*line_following_arg C4
        >{ignorable_leading_space: }
        >{ignorable_delimiter:{}
        >{raw:Name}
        >{ignorable_delimiter:}}
       >*line_following_arg C2
        >{ignorable_leading_space: }
        >{raw:@verb{: in verb :}}
       >*line_following_arg C4
        >{ignorable_leading_space: }
        >{ignorable_delimiter:{}
        >{raw:A @verb{| in bracketed |} }
        >{ignorable_delimiter:}}
       >*line_following_arg C2
        >{ignorable_leading_space: }
        >{raw:other {j}}
     {normal_text:second }
     *normal_command@verb C1 l9:@mycommand
      *brace_arg C5
       {ignorable_delimiter:{}
       {ignorable_delimiter::}
       {raw: in verb }
       {ignorable_delimiter::}
       {ignorable_delimiter:}}
     {normal_text:\\n}
     {normal_text:third A }
     *normal_command@verb C1 l9:@mycommand
      *brace_arg C5
       {ignorable_delimiter:{}
       {ignorable_delimiter:|}
       {raw: in bracketed }
       {ignorable_delimiter:|}
       {ignorable_delimiter:}}
     {normal_text: \\n}
   *normal_command@defline C1 l9:@mycommand
   |def_command:{defline}
   |original_def_cmdname:{defline}
    *line_arg C7
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:Name}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:other}
     {spaces: }
     *def_arg C1
      *bracketed_arg C1 l9:@mycommand
      >SOURCEMARKS
      >linemacro_expansion<end;1>
       {normal_text:j}
     {ignorable_space_after:\\n}
   *normal_command@end C1 l10
   |text_arg:{defblock}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:defblock}
     {ignorable_space_after:\\n}
';


$result_texis{'verb_in_linemacro_call'} = '@linemacro mycommand {a, b, c, d}
first \\a\\
second \\b\\
third \\c\\
@defline \\a\\ \\d\\
@end linemacro

@defblock
first Name
second @verb{: in verb :}
third A @verb{| in bracketed |} 
@defline Name other {j}
@end defblock
';


$result_texts{'verb_in_linemacro_call'} = '
first Name
second  in verb 
third A  in bracketed  
Name: other j
';

$result_errors{'verb_in_linemacro_call'} = '';

$result_nodes_list{'verb_in_linemacro_call'} = '';

$result_sections_list{'verb_in_linemacro_call'} = '';

$result_sectioning_root{'verb_in_linemacro_call'} = '';

$result_headings_list{'verb_in_linemacro_call'} = '';

1;
