use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'call_macro_in_linemacro_call'} = '*document_root C1
 *before_node_section C2
  *preamble C4
   *normal_command@linemacro C4 l1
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
    {raw:@quotation \\a\\\\n}
    {raw:now second arg: \\b\\\\n}
    *normal_command@end C1 l4
    |text_arg:{linemacro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:linemacro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C5 l6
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
    *normal_command@end C1 l10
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
      >{raw:aa\\n  @mymacro{@emph ,\\n   ggg} }
      >{ignorable_delimiter:}}
     >*argument C2
      >{ignorable_leading_space: }
      >{raw:jj @var{T}}
  *normal_command@quotation C7 l14:@lm
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {normal_text:aa}
     {ignorable_leading_space:\\n}
   {spaces_before_paragraph:  }
   >SOURCEMARKS
   >macro_expansion<start;1><p:2>
    >*macro_call@mymacro C2
     >*argument C2
      >{ignorable_delimiter:{}
      >{raw:@emph }
     >*argument C4
      >{ignorable_delimiter:,}
      >{ignorable_leading_space:\\n}
      >{raw:   ggg}
      >{ignorable_delimiter:}}
   *normal_command@table C3 l14:@mymacro
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      *normal_command@emph l14:@mymacro
      {ignorable_leading_space: \\n}
    *table_entry C1
     *table_term C1
      *normal_command@item C1 l14:@mymacro
       *argument C3
        {ignorable_leading_space:    }
        {normal_text:ggg}
        {ignorable_leading_space:\\n}
    *normal_command@end C1 l14:@mymacro
    |text_arg:{table}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:table}
      >SOURCEMARKS
      >macro_expansion<end;1><p:5>
      {ignorable_leading_space: \\n}
   *paragraph C3
    {normal_text:now second arg: jj }
    *normal_command@var C1 l14:@lm
    >SOURCEMARKS
    >linemacro_expansion<end;1>
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:T}
      {ignorable_delimiter:}}
    {normal_text:\\n}
   {empty_line: \\n}
   {empty_line:\\n}
   *normal_command@end C1 l17
   |text_arg:{quotation}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:quotation}
     {ignorable_leading_space:\\n}
';


$result_texis{'call_macro_in_linemacro_call'} = '@linemacro lm {a, b}
@quotation \\a\\
now second arg: \\b\\
@end linemacro

@macro mymacro {c, d}
@table \\c\\
@item \\d\\
@end table
@end macro

@quotation aa
  @table @emph 
@item    ggg
@end table 
now second arg: jj @var{T}
 

@end quotation
';


$result_texts{'call_macro_in_linemacro_call'} = '

aa
ggg
now second arg: jj T
 

';

$result_errors{'call_macro_in_linemacro_call'} = '';

$result_nodes_list{'call_macro_in_linemacro_call'} = '';

$result_sections_list{'call_macro_in_linemacro_call'} = '';

$result_sectioning_root{'call_macro_in_linemacro_call'} = '';

$result_headings_list{'call_macro_in_linemacro_call'} = '';

1;
