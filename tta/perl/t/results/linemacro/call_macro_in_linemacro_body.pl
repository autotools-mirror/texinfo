use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'call_macro_in_linemacro_body'} = '*document_root C1
 *before_node_section C2
  *preamble C4
   *normal_command@linemacro C5 l1
   |formal_args:A{a|b}
   |macro_name:{lm}
    *arguments_line C3
     *argument C3
      {ignorable_leading_space: }
      {raw:lm}
      {ignorable_leading_space: }
     *argument C2
      {ignorable_delimiter:{}
      {raw:a}
     *argument C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:b}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:@mymacro{@code{}\\n}
    {raw:@var{\\a\\}\\n}
    {raw:now second arg: \\b\\}\\n}
    *normal_command@end C1 l5
    |text_arg:{linemacro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:linemacro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C5 l7
   |formal_args:A{c|d}
   |macro_name:{mymacro}
    *arguments_line C3
     *argument C3
      {ignorable_leading_space: }
      {raw:mymacro}
      {ignorable_leading_space: }
     *argument C2
      {ignorable_delimiter:{}
      {raw:c}
     *argument C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:d}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:@table \\c\\\\n}
    {raw:@item \\d\\\\n}
    {raw:@end table\\n}
    *normal_command@end C1 l11
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >linemacro_expansion<start;1><p:1>
    >*linemacro_call@lm C2
     >*argument C4
      >{ignorable_leading_space: }
      >{ignorable_delimiter:{}
      >{raw:something}
      >{ignorable_delimiter:}}
     >*argument C4
      >{ignorable_leading_space: }
      >{ignorable_delimiter:{}
      >{raw:gg , yy \\n  zz}
      >{ignorable_delimiter:}}
   >macro_expansion<start;1><p:1>
    >*macro_call@mymacro C2
     >*argument C2
      >{ignorable_delimiter:{}
      >{raw:@code{}\\n@var{something}\\nnow second arg: gg }
     >*argument C4
      >{ignorable_delimiter:,}
      >{ignorable_leading_space: }
      >{raw:yy \\n  zz}
      >{ignorable_delimiter:}}
  *normal_command@table C4 l14:@mymacro
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@code C1 l14:@mymacro
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *before_item C1
    *paragraph C3
     *normal_command@var C1 l14:@mymacro
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:something}
       {ignorable_delimiter:}}
     {normal_text:\\n}
     {normal_text:now second arg: gg \\n}
   *table_entry C2
    *table_term C1
     *normal_command@item C1 l14:@mymacro
      *argument C3
       {ignorable_leading_space: }
       {normal_text:yy}
       {ignorable_leading_space: \\n}
    *table_definition C2
     {spaces_before_paragraph:  }
     *paragraph C1
      {normal_text:zz\\n}
   *normal_command@end C1 l14:@mymacro
   |text_arg:{table}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:table}
     >SOURCEMARKS
     >macro_expansion<end;1><p:5>
     >linemacro_expansion<end;1><p:5>
     {ignorable_leading_space:\\n}
';


$result_texis{'call_macro_in_linemacro_body'} = '@linemacro lm {a, b}
@mymacro{@code{}
@var{\\a\\}
now second arg: \\b\\}
@end linemacro

@macro mymacro {c, d}
@table \\c\\
@item \\d\\
@end table
@end macro

@table @code{}
@var{something}
now second arg: gg 
@item yy 
  zz
@end table
';


$result_texts{'call_macro_in_linemacro_body'} = '

something
now second arg: gg 
yy
zz
';

$result_errors{'call_macro_in_linemacro_body'} = '';

$result_nodes_list{'call_macro_in_linemacro_body'} = '';

$result_sections_list{'call_macro_in_linemacro_body'} = '';

$result_sectioning_root{'call_macro_in_linemacro_body'} = '';

$result_headings_list{'call_macro_in_linemacro_body'} = '';

1;
