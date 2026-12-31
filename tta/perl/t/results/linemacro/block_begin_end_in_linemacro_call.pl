use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'block_begin_end_in_linemacro_call'} = '*document_root C1
 *before_node_section C18
  *preamble C2
   *normal_command@linemacro C3 l1
   |formal_args:A{a}
   |macro_name:{lm}
    *arguments_line C2
     *argument C3
      {ignorable_leading_space: }
      {raw:lm}
      {ignorable_leading_space: }
     *argument C4
      {ignorable_delimiter:{}
      {raw:a}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:b \\a\\ a\\n}
    *normal_command@end C1 l3
    |text_arg:{linemacro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:linemacro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:b \\n}
   >SOURCEMARKS
   >linemacro_expansion<start;1>
    >*linemacro_call@lm C1
     >*argument C4
      >{ignorable_leading_space: }
      >{ignorable_delimiter:{}
      >{raw:\\n@quotation aa\\nin quotation\\n}
      >{ignorable_delimiter:}}
  *normal_command@quotation C3 l8:@lm
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {normal_text:aa}
     {ignorable_leading_space:\\n}
   *paragraph C2
    {normal_text:in quotation\\n}
    {normal_text: a\\n}
    >SOURCEMARKS
    >linemacro_expansion<end;1><p:2>
   *normal_command@end C1 l9
   |text_arg:{quotation}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:quotation}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@quotation C3 l11
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {normal_text:hh}
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:b \\n}
    >SOURCEMARKS
    >linemacro_expansion<start;2>
     >*linemacro_call@lm C1
      >*argument C4
       >{ignorable_leading_space: }
       >{ignorable_delimiter:{}
       >{raw:\\n@end quotation\\n\\n}
       >{ignorable_delimiter:}}
   *normal_command@end C1 l15:@lm
   |text_arg:{quotation}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:quotation}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  {spaces_before_paragraph: }
  *paragraph C1
   {normal_text:a\\n}
   >SOURCEMARKS
   >linemacro_expansion<end;2><p:1>
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b \\n}
   >SOURCEMARKS
   >linemacro_expansion<start;3>
    >*linemacro_call@lm C1
     >*argument C4
      >{ignorable_leading_space: }
      >{ignorable_delimiter:{}
      >{raw:\\n@quotation}
      >{ignorable_delimiter:}}
  *normal_command@quotation C5 l18:@lm
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {normal_text:a}
     >SOURCEMARKS
     >linemacro_expansion<end;3><p:1>
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:in quotation\\n}
   {empty_line:\\n}
   *paragraph C1
    {normal_text:aa.\\n}
   *normal_command@end C1 l22
   |text_arg:{quotation}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:quotation}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C2
   {normal_text:b \\n}
   >SOURCEMARKS
   >linemacro_expansion<start;4>
    >*linemacro_call@lm C1
     >*argument C4
      >{ignorable_leading_space: }
      >{ignorable_delimiter:{}
      >{raw:\\n@ignore\\nignored }
      >{ignorable_delimiter:}}
   *normal_command@ignore C5 l26:@lm
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    {raw:ignored  a}
    >SOURCEMARKS
    >linemacro_expansion<end;4><p:10>
    {raw:\\n}
    {raw:still ignored\\n}
    *normal_command@end C1 l28
    |text_arg:{ignore}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:ignore}
      {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C2
   {normal_text:b \\n}
   >SOURCEMARKS
   >linemacro_expansion<start;5>
    >*linemacro_call@lm C1
     >*argument C4
      >{ignorable_leading_space: }
      >{ignorable_delimiter:{}
      >{raw:\\n@macro mymac {e, f}\\nargs \\e\\|\\f\\|\\n@defline @lm {\\e\\} {\\f\\}\\n}
      >{ignorable_delimiter:}}
   *normal_command@macro C6 l34:@lm
   |formal_args:A{e|f}
   |macro_name:{mymac}
    *arguments_line C3
     *argument C3
      {ignorable_leading_space: }
      {raw:mymac}
      {ignorable_leading_space: }
     *argument C2
      {ignorable_delimiter:{}
      {raw:e}
     *argument C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:f}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:args \\e\\|\\f\\|\\n}
    {raw:@defline @lm {\\e\\} {\\f\\}\\n}
    {raw: a}
    >SOURCEMARKS
    >linemacro_expansion<end;5><p:2>
    {raw:\\n}
    *normal_command@end C1 l35
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defblock C5 l37
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *before_defline C1
    *paragraph C1
     {normal_text:args arg1|arg2|\\n}
     >SOURCEMARKS
     >macro_expansion<start;1>
      >*macro_call@mymac C2
       >*argument C2
        >{ignorable_delimiter:{}
        >{raw:arg1}
       >*argument C4
        >{ignorable_delimiter:,}
        >{ignorable_leading_space: }
        >{raw:arg2}
        >{ignorable_delimiter:}}
   *normal_command@defline C1 l38:@mymac
   |def_command:{defline}
   |original_def_cmdname:{defline}
    *argument C9
     {ignorable_leading_space: }
     >SOURCEMARKS
     >linemacro_expansion<start;6><p:1>
      >*linemacro_call@lm C1
       >*argument C2
        >{ignorable_leading_space: }
        >{raw:{arg1} {arg2}}
     *def_category C1
      *def_line_arg C1
       {normal_text:b}
     {spaces: }
     *def_name C1
      *bracketed_arg C1 l38:@lm
       {normal_text:arg1}
     {spaces: }
     *def_arg C1
      *bracketed_arg C1 l38:@lm
       {normal_text:arg2}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a}
       >SOURCEMARKS
       >linemacro_expansion<end;6><p:1>
     {ignorable_leading_space:\\n}
   *def_item C2
    {spaces_before_paragraph: }
    *paragraph C1
     {normal_text:a\\n}
     >SOURCEMARKS
     >macro_expansion<end;1><p:1>
   *normal_command@end C1 l39
   |text_arg:{defblock}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defblock}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
';


$result_texis{'block_begin_end_in_linemacro_call'} = '@linemacro lm {a}
b \\a\\ a
@end linemacro

b 
@quotation aa
in quotation
 a
@end quotation

@quotation hh
b 
@end quotation

 a

b 
@quotation a
in quotation

aa.
@end quotation

b 
@ignore
ignored  a
still ignored
@end ignore

b 
@macro mymac {e, f}
args \\e\\|\\f\\|
@defline @lm {\\e\\} {\\f\\}
 a
@end macro

@defblock
args arg1|arg2|
@defline b {arg1} {arg2} a
 a
@end defblock

';


$result_texts{'block_begin_end_in_linemacro_call'} = '
b 
aa
in quotation
 a

hh
b 

a

b 
a
in quotation

aa.

b 

b 

args arg1|arg2|
b: arg1 arg2 a
a

';

$result_errors{'block_begin_end_in_linemacro_call'} = '';

$result_nodes_list{'block_begin_end_in_linemacro_call'} = '';

$result_sections_list{'block_begin_end_in_linemacro_call'} = '';

$result_sectioning_root{'block_begin_end_in_linemacro_call'} = '';

$result_headings_list{'block_begin_end_in_linemacro_call'} = '';

1;
