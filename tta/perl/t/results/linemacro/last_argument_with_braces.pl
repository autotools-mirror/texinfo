use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'last_argument_with_braces'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@linemacro C4 l1
   |formal_args:A{symbol|rest}
   |macro_name:{defbuiltin}
    *arguments_line C3
     *argument C3
      {ignorable_space: }
      {raw:defbuiltin}
      {ignorable_space: }
     *argument C2
      {ignorable_delimiter:{}
      {raw:symbol}
     *argument C5
      {ignorable_delimiter:,}
      {ignorable_space: }
      {raw:rest}
      {ignorable_delimiter:}}
      {ignorable_space:\\n}
    {raw:@defline \\symbol\\ f r\\n}
    {raw:@defline expand Builtin and \\rest\\\\n}
    *normal_command@end C1 l4
    |text_arg:{linemacro}
     *argument C3
      {ignorable_space: }
      {normal_text:linemacro}
      {ignorable_space:\\n}
   {empty_line:\\n}
  *normal_command@defblock C10 l6
   *arguments_line C1
    *argument C1
    >SOURCEMARKS
    >linemacro_expansion<start;1>
     >*linemacro_call@defbuiltin C2
      >*argument C4
       >{ignorable_space: }
       >{ignorable_delimiter:{}
       >{raw:my foo}
       >{ignorable_delimiter:}}
      >*argument C2
       >{ignorable_space: }
       >{raw:a last {} arg{ument}}
     {ignorable_space:\\n}
   *normal_command@defline C1 l7:@defbuiltin
   |def_command:{defline}
   |original_def_cmdname:{defline}
    *argument C9
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:my}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:foo}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:f}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:r}
     {ignorable_space:\\n}
   *normal_command@defline C1 l7:@defbuiltin
   |def_command:{defline}
   |original_def_cmdname:{defline}
    *argument C16
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:expand}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:Builtin}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:and}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:last}
     {spaces: }
     *def_arg C1
      *bracketed_arg C2 l7:@defbuiltin
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     *def_arg C1
      *bracketed_arg C3 l7:@defbuiltin
      >SOURCEMARKS
      >linemacro_expansion<end;1>
       {ignorable_delimiter:{}
       {normal_text:ument}
       {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *def_item C1
    {empty_line:\\n}
    >SOURCEMARKS
    >linemacro_expansion<start;2><p:1>
     >*linemacro_call@defbuiltin C2
      >*argument C4
       >{ignorable_space: }
       >{ignorable_delimiter:{}
       >{raw:my foo}
       >{ignorable_delimiter:}}
      >*argument C2
       >{ignorable_space: }
       >{raw:{} {}}
   *normal_command@defline C1 l9:@defbuiltin
   |def_command:{defline}
   |original_def_cmdname:{defline}
    *argument C9
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:my}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:foo}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:f}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:r}
     {ignorable_space:\\n}
   *normal_command@defline C1 l9:@defbuiltin
   |def_command:{defline}
   |original_def_cmdname:{defline}
    *argument C11
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:expand}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:Builtin}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:and}
     {spaces: }
     *def_arg C1
      *bracketed_arg C2 l9:@defbuiltin
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *bracketed_arg C2 l9:@defbuiltin
      >SOURCEMARKS
      >linemacro_expansion<end;2>
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *def_item C1
    {empty_line:\\n}
    >SOURCEMARKS
    >linemacro_expansion<start;3><p:1>
     >*linemacro_call@defbuiltin C2
      >*argument C4
       >{ignorable_space: }
       >{ignorable_delimiter:{}
       >{raw:my foo}
       >{ignorable_delimiter:}}
      >*argument C2
       >{ignorable_space: }
       >{raw:{second arg} remaining on {line}}
   *normal_command@defline C1 l11:@defbuiltin
   |def_command:{defline}
   |original_def_cmdname:{defline}
    *argument C9
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:my}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:foo}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:f}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:r}
     {ignorable_space:\\n}
   *normal_command@defline C1 l11:@defbuiltin
   |def_command:{defline}
   |original_def_cmdname:{defline}
    *argument C15
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:expand}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:Builtin}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:and}
     {spaces: }
     *def_arg C1
      *bracketed_arg C3 l11:@defbuiltin
       {ignorable_delimiter:{}
       {normal_text:second arg}
       {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:remaining}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:on}
     {spaces: }
     *def_arg C1
      *bracketed_arg C3 l11:@defbuiltin
      >SOURCEMARKS
      >linemacro_expansion<end;3>
       {ignorable_delimiter:{}
       {normal_text:line}
       {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l12
   |text_arg:{defblock}
    *argument C3
     {ignorable_space: }
     {normal_text:defblock}
     {ignorable_space:\\n}
';


$result_texis{'last_argument_with_braces'} = '@linemacro defbuiltin {symbol, rest}
@defline \\symbol\\ f r
@defline expand Builtin and \\rest\\
@end linemacro

@defblock
@defline my foo f r
@defline expand Builtin and a last {} arg{ument}

@defline my foo f r
@defline expand Builtin and {} {}

@defline my foo f r
@defline expand Builtin and {second arg} remaining on {line}
@end defblock
';


$result_texts{'last_argument_with_braces'} = '
my: foo f r
expand: Builtin and a last  argument

my: foo f r
expand: Builtin and  

my: foo f r
expand: Builtin and second arg remaining on line
';

$result_errors{'last_argument_with_braces'} = '';

$result_nodes_list{'last_argument_with_braces'} = '';

$result_sections_list{'last_argument_with_braces'} = '';

$result_sectioning_root{'last_argument_with_braces'} = '';

$result_headings_list{'last_argument_with_braces'} = '';

1;
