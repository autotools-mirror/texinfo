use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'cpp_lines'} = '*document_root C4
 *before_node_section C4
  *before_beginning C1
   {raw:\\input texinfo\\n}
  *preamble C3
   *normal_command@setfilename C1 cpp_lines.texi:l2
   |text_arg:{cpp_lines.info}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:cpp_lines.info}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >line_directive<1><p:1>{#line 3 "a_file" \\n}
   >line_directive<2><p:1>{ # 66 "g_f" 4 \\n}
   {empty_line:\\n}
  *paragraph C2
   *normal_command@email C1 g_f:l68
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:before top}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
 *normal_command@node C1 g_f:l70 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@node C55 g_f:l71 {chap}
 |node_number:{2}
 |target_identifier:{chap}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chap}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C2
   {normal_text:# 10 25 209\\n}
   {normal_text:# 1 2\\n}
   >SOURCEMARKS
   >line_directive<3><p:6>{# 46\\n}
  {empty_line:\\n}
  *normal_command@verbatim C4 g_f:l48
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   {raw:\\n}
   {raw:  #line 5 "f"\\n}
   *normal_command@end C1 g_f:l51
   |text_arg:{verbatim}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:verbatim}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@macro C3 g_f:l53
  |formal_args:A{}
  |macro_name:{macr}
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {raw:macr}
     {ignorable_leading_space:\\n}
   {raw:# line 7 "k"\\n}
   *normal_command@end C1 g_f:l55
   |text_arg:{macro}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:macro}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@email C1 g_f:l57
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:after lacro def}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:# line 7 "k"\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@macr C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   >macro_expansion<end;1><p:12>
  {empty_line:\\n}
  *paragraph C2
   *normal_command@email C1 g_f:l61
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:after macro call}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *normal_command@macro C4 g_f:l63
  |formal_args:A{}
  |macro_name:{macrtwo}
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {raw:macrtwo}
     {ignorable_leading_space:\\n}
   {raw:line before\\n}
   {raw:# line 666 "x"\\n}
   *normal_command@end C1 g_f:l66
   |text_arg:{macro}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:macro}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@email C1 g_f:l68
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:after macrotwo def}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   {normal_text:line before\\n}
   >SOURCEMARKS
   >macro_expansion<start;2>
    >*macro_call@macrtwo C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   {normal_text:# line 666 "x"\\n}
   >SOURCEMARKS
   >macro_expansion<end;2><p:14>
  {empty_line:\\n}
  *paragraph C2
   *normal_command@email C1 g_f:l72
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:after macrotwo call}
     {ignorable_delimiter:}}
   {normal_text:. \\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >include<start;1><p:1>
   >*normal_command@include C1 g_f:l74
   >|text_arg:{file_with_cpp_lines.texi}
    >*argument C3
     >{ignorable_leading_space: }
     >{normal_text:file_with_cpp_lines.texi}
     >{ignorable_leading_space:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >line_directive<4><p:1>{#line 8 "inc"\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@email C1 inc:l10
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:in}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >line_directive<5><p:1>{#line 78 "grrr"\\n}
  >include<end;1><p:1>
  *paragraph C2
   *normal_command@email C1 g_f:l75
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:after inc}
     {ignorable_delimiter:}}
   {normal_text:. \\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@verb C1 g_f:l77
    *argument C6
     {ignorable_delimiter:{}
     {ignorable_delimiter::}
     {raw:\\n}
     {raw:#line 5 "in verb"\\n}
     {ignorable_delimiter::}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@email C1 g_f:l81
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:after verb}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:a}
   *normal_command@footnote C1 g_f:l83
   |global_command_number:{1}
    *argument C4
     {ignorable_delimiter:{}
     {ignorable_leading_space:\\n}
     >SOURCEMARKS
     >line_directive<6><p:1>{#line 25 "footnote"\\n}
     *paragraph C1
      {normal_text:in footnote}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:a}
   *normal_command@footnote C1 footnote:l28
   |global_command_number:{2}
    *argument C5
     {ignorable_delimiter:{}
     {ignorable_leading_space:\\n}
     >SOURCEMARKS
     >line_directive<7><p:1>{#line 35 "footnote2"\\n}
     {empty_line:\\n}
     *paragraph C1
      {normal_text:in 2footnote}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@email C2 footnote2:l40
    *argument C3
     {ignorable_delimiter:{}
     {ignorable_leading_space: \\n}
     >SOURCEMARKS
     >line_directive<8><p:2>{#line 50 "email1"\\n}
     {normal_text:etext1}
    *argument C5
     {ignorable_delimiter:,}
     {ignorable_leading_space:\\n}
     >SOURCEMARKS
     >line_directive<9><p:1>{#line 60 "email2"\\n}
     {normal_text:etext2}
     {ignorable_leading_space:\\n}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@email C2 email2:l64
    *argument C4
     {ignorable_delimiter:{}
     {ignorable_leading_space:\\n}
     {ignorable_leading_space: }
     {normal_text:no line directive mail space}
    *argument C6
     {ignorable_delimiter:,}
     {ignorable_leading_space:\\n}
     {ignorable_leading_space: }
     {normal_text:no line directive text space}
     {ignorable_leading_space:\\n}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@email C2 email2:l69
    *argument C4
     {ignorable_delimiter:{}
     {ignorable_leading_space: \\n}
     >SOURCEMARKS
     >line_directive<10><p:2>{#line 50 "email11"\\n}
     {ignorable_leading_space: }
     {normal_text:mail space}
    *argument C6
     {ignorable_delimiter:,}
     {ignorable_leading_space:\\n}
     >SOURCEMARKS
     >line_directive<11><p:1>{#line 60 "email12"\\n}
     {ignorable_leading_space: }
     {normal_text:text space}
     {ignorable_leading_space:\\n}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C1
   *normal_command@email C1 email12:l64
    *argument C3
     {ignorable_delimiter:{}
     {ignorable_leading_space: \\n}
     >SOURCEMARKS
     >line_directive<12><p:2>{#line 80 "email3"\\n}
     {ignorable_leading_space:\\n}
  *paragraph C1
   {normal_text:etext3,\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >line_directive<13><p:1>{#line 60 "email4"\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:etext4\\n}
  {empty_line:\\n}
  {empty_line:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >line_directive<14><p:1>{#line 70 "email3"\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >line_directive<15><p:1>{#line 5 "accentêd"\\n}
  {empty_line:\\n}
  *normal_command@documentlanguage C1 accentêd:l7
  |global_command_number:{1}
  |text_arg:{làng}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:làng}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@bye C1
  *argument C1
   {ignorable_leading_space:\\n}
';


$result_texis{'cpp_lines'} = '\\input texinfo
@setfilename cpp_lines.info


@email{before top}.

@node Top
@node chap

# 10 25 209
# 1 2

@verbatim

  #line 5 "f"
@end verbatim

@macro macr
# line 7 "k"
@end macro

@email{after lacro def}

# line 7 "k"

@email{after macro call}.

@macro macrtwo
line before
# line 666 "x"
@end macro

@email{after macrotwo def}

line before
# line 666 "x"

@email{after macrotwo call}. 



@email{in}

@email{after inc}. 

@verb{:
#line 5 "in verb"
:}

@email{after verb}

a@footnote{
in footnote}

a@footnote{

in 2footnote}


@email{ 
etext1,
etext2
}

@email{
 no line directive mail space,
 no line directive text space
}

@email{ 
 mail space,
 text space
}

@email{ 

etext3,


etext4





@documentlanguage làng

@bye
';


$result_texts{'cpp_lines'} = '

before top.


# 10 25 209
# 1 2


  #line 5 "f"


after lacro def

# line 7 "k"

after macro call.


after macrotwo def

line before
# line 666 "x"

after macrotwo call. 



in

after inc. 


#line 5 "in verb"


after verb

a

a


etext2

no line directive text space

text space

etext3,


etext4






';

$result_errors{'cpp_lines'} = '* E email12:l64|@email missing closing brace
 @email missing closing brace

* E email4:l63|misplaced }
 misplaced }

* W accentêd:l7|làng is not a valid language argument
 warning: làng is not a valid language argument

* W g_f:l71|node `chap\' not in menu
 warning: node `chap\' not in menu

';

$result_nodes_list{'cpp_lines'} = '1|Top
 node_directions:
  next->chap
2|chap
 node_directions:
  prev->Top
';

$result_sections_list{'cpp_lines'} = '';

$result_sectioning_root{'cpp_lines'} = '';

$result_headings_list{'cpp_lines'} = '';

1;
