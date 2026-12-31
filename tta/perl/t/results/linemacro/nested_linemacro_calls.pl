use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'nested_linemacro_calls'} = '*document_root C1
 *before_node_section C2
  *preamble C4
   *normal_command@linemacro C3 l1
   |formal_args:A{a|b}
   |macro_name:{inside}
    *arguments_line C3
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:inside}
      {ignorable_space_after: }
     *line_following_arg C2
      {ignorable_delimiter:{}
      {raw:a}
     *line_following_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:b}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:inside {\\a\\ operator \\b\\}\\n}
    *normal_command@end C1 l3
    |text_arg:{linemacro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:linemacro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@linemacro C4 l5
   |formal_args:A{one|two|three}
   |macro_name:{outside}
    *arguments_line C4
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:outside}
      {ignorable_space_after: }
     *line_following_arg C2
      {ignorable_delimiter:{}
      {raw:one}
     *line_following_arg C3
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:two}
     *line_following_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:three}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:@defline \\one\\ {\\two\\} \\three\\\\n}
    {raw:@cindex \\two\\\\n}
    *normal_command@end C1 l8
    |text_arg:{linemacro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:linemacro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
  *normal_command@defblock C4 l10
   *arguments_line C1
    *argument C1
    >SOURCEMARKS
    >linemacro_expansion<start;1>
     >*linemacro_call@outside C3
      >*line_following_arg C4
       >{ignorable_leading_space: }
       >{ignorable_delimiter:{}
       >{raw:type}
       >{ignorable_delimiter:}}
      >*line_following_arg C4
       >{ignorable_leading_space: }
       >{ignorable_delimiter:{}
       >{raw:@inside {X} {Y}}
       >{ignorable_delimiter:}}
      >*line_following_arg C2
       >{ignorable_leading_space: }
       >{raw:( remaining, type typed )}
     {ignorable_leading_space:\\n}
   *normal_command@defline C1 l11:@outside
   |def_command:{defline}
   |original_def_cmdname:{defline}
    *argument C16
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:type}
     {spaces: }
     *def_name C1
      *bracketed_arg C1 l11:@outside
       {normal_text:inside X operator Y}
       >SOURCEMARKS
       >linemacro_expansion<start;2>
        >*linemacro_call@inside C2
         >*line_following_arg C4
          >{ignorable_leading_space: }
          >{ignorable_delimiter:{}
          >{raw:X}
          >{ignorable_delimiter:}}
         >*line_following_arg C2
          >{ignorable_leading_space: }
          >{raw:{Y}} ( remaining, type typed )}
     {spaces: }
     {delimiter:(}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:remaining}
     {delimiter:,}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:type}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:typed}
     {spaces: }
     {delimiter:)}
     >SOURCEMARKS
     >linemacro_expansion<end;2><p:1>
     {ignorable_space_after:\\n}
   *def_item C1
    *index_entry_command@cindex C1 l11:@outside
    |index_entry:I{cp,1}
     *argument C3
      {ignorable_leading_space: }
      >SOURCEMARKS
      >linemacro_expansion<start;3><p:1>
       >*linemacro_call@inside C2
        >*line_following_arg C4
         >{ignorable_leading_space: }
         >{ignorable_delimiter:{}
         >{raw:X}
         >{ignorable_delimiter:}}
        >*line_following_arg C4
         >{ignorable_leading_space: }
         >{ignorable_delimiter:{}
         >{raw:Y}
         >>SOURCEMARKS
         >>linemacro_expansion<end;1><p:3>
         >{ignorable_delimiter:}}
      {normal_text:inside X operator Y}
      >SOURCEMARKS
      >linemacro_expansion<end;3><p:19>
      {ignorable_space_after:\\n}
   *normal_command@end C1 l12
   |text_arg:{defblock}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defblock}
     {ignorable_space_after:\\n}
';


$result_texis{'nested_linemacro_calls'} = '@linemacro inside {a, b}
inside {\\a\\ operator \\b\\}
@end linemacro

@linemacro outside {one, two, three}
@defline \\one\\ {\\two\\} \\three\\
@cindex \\two\\
@end linemacro

@defblock
@defline type {inside X operator Y} ( remaining, type typed )
@cindex inside X operator Y
@end defblock
';


$result_texts{'nested_linemacro_calls'} = '

type: inside X operator Y ( remaining, type typed )
';

$result_errors{'nested_linemacro_calls'} = '* E l11:@inside|misplaced {
 misplaced { (possibly involving @inside)

* E l11:@inside|misplaced {
 misplaced { (possibly involving @inside)

* E l11:@inside|misplaced }
 misplaced } (possibly involving @inside)

* E l11:@inside|misplaced }
 misplaced } (possibly involving @inside)

* E l11:@inside|misplaced {
 misplaced { (possibly involving @inside)

* E l11:@inside|misplaced }
 misplaced } (possibly involving @inside)

* W l11|entry for index `cp\' outside of any node
 warning: entry for index `cp\' outside of any node

';

$result_nodes_list{'nested_linemacro_calls'} = '';

$result_sections_list{'nested_linemacro_calls'} = '';

$result_sectioning_root{'nested_linemacro_calls'} = '';

$result_headings_list{'nested_linemacro_calls'} = '';

$result_indices_sort_strings{'nested_linemacro_calls'} = 'cp:
 inside X operator Y
';

1;
