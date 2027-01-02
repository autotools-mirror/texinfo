use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_expansion_in_multitable_prototype'} = '*document_root C1
 *before_node_section C2
  *preamble C4
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{simple}
    *arguments_line C1
     *argument C3
      {ignorable_space: }
      {raw:simple}
      {ignorable_space:\\n}
    {raw:ab\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_space: }
      {normal_text:macro}
      {ignorable_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l5
   |formal_args:A{arg}
   |macro_name:{endbrace}
    *arguments_line C2
     *argument C3
      {ignorable_space: }
      {raw:endbrace}
      {ignorable_space: }
     *argument C4
      {ignorable_delimiter:{}
      {raw:arg}
      {ignorable_delimiter:}}
      {ignorable_space:\\n}
    {raw:c\\arg\\d}\\n}
    *normal_command@end C1 l7
    |text_arg:{macro}
     *argument C3
      {ignorable_space: }
      {normal_text:macro}
      {ignorable_space:\\n}
   {empty_line:\\n}
  *normal_command@multitable C3 l9
  |max_columns:{5}
   *arguments_line C6
    *argument C4 l9
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:h ab i}
     >SOURCEMARKS
     >macro_expansion<start;1><p:2>
      >*macro_call@simple C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
     >macro_expansion<end;1><p:4>
     {ignorable_delimiter:}}
    *argument C4 l9
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:j ab}
     >SOURCEMARKS
     >macro_expansion<start;2><p:2>
      >*macro_call@simple C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
     >macro_expansion<end;2><p:4>
     {ignorable_delimiter:}}
    *argument C6 l9
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:k }
     *normal_command@emph C1 l9
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:s}
       {ignorable_delimiter:}}
     {normal_text:nab}
     >SOURCEMARKS
     >macro_expansion<start;3><p:1>
      >*macro_call@simple C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
     >macro_expansion<end;3><p:3>
     {ignorable_delimiter:}}
    *argument C6 l9
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:g c}
     >SOURCEMARKS
     >macro_expansion<start;4><p:2>
      >*macro_call@endbrace C1
       >*argument C3
        >{ignorable_delimiter:{}
        >{raw:@code{l}}
        >{ignorable_delimiter:}}
     *normal_command@code C1 l9:@endbrace
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:l}
       {ignorable_delimiter:}}
     {normal_text:d}
     {ignorable_delimiter:}}
    *argument C4 l9
    |bracketed_prototype:{1}
     {ignorable_space: }
     >SOURCEMARKS
     >macro_expansion<end;4>
     {ignorable_delimiter:{}
     {normal_text:h cTd}
     >SOURCEMARKS
     >macro_expansion<start;5><p:2>
      >*macro_call@endbrace C1
       >*argument C3
        >{ignorable_delimiter:{}
        >{raw:T}
        >{ignorable_delimiter:}}
     {ignorable_delimiter:}}
    *argument C1
     {ignorable_space:\\n}
     >SOURCEMARKS
     >macro_expansion<end;5>
   *multitable_body C1
    *row C5
    |row_number:{1}
     *normal_command@item C2 l10
     |cell_number:{1}
      {ignorable_space: }
      *paragraph C1
       {normal_text:l1 }
     *normal_command@tab C2 l10
     |cell_number:{2}
      {ignorable_space: }
      *paragraph C1
       {normal_text:t1 }
     *normal_command@tab C2 l10
     |cell_number:{3}
      {ignorable_space: }
      *paragraph C1
       {normal_text:t2 }
     *normal_command@tab C2 l10
     |cell_number:{4}
      {ignorable_space: }
      *paragraph C1
       {normal_text:t3 }
     *normal_command@tab C2 l10
     |cell_number:{5}
      {ignorable_space: }
      *paragraph C1
       {normal_text:t4\\n}
   *normal_command@end C1 l11
   |text_arg:{multitable}
    *argument C3
     {ignorable_space: }
     {normal_text:multitable}
     {ignorable_space:\\n}
';


$result_texis{'macro_expansion_in_multitable_prototype'} = '@macro simple
ab
@end macro

@macro endbrace {arg}
c\\arg\\d}
@end macro

@multitable {h ab i} {j ab} {k @emph{s}nab} {g c@code{l}d} {h cTd}
@item l1 @tab t1 @tab t2 @tab t3 @tab t4
@end multitable
';


$result_texts{'macro_expansion_in_multitable_prototype'} = '

l1 t1 t2 t3 t4
';

$result_errors{'macro_expansion_in_multitable_prototype'} = '';

$result_nodes_list{'macro_expansion_in_multitable_prototype'} = '';

$result_sections_list{'macro_expansion_in_multitable_prototype'} = '';

$result_sectioning_root{'macro_expansion_in_multitable_prototype'} = '';

$result_headings_list{'macro_expansion_in_multitable_prototype'} = '';

1;
