use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'unknown_documentscript_selection'} = '*document_root C5
 *before_node_section C2
  *before_beginning C1
   {empty_line:\\n}
  *preamble C5
   *normal_command@copying C3 l2
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *normal_command@defivar C2 l3
     *arguments_line C1 l3
     |def_command:{defivar}
     |element_region:{copying}
     |index_entry:I{vr,1}
     |original_def_cmdname:{defivar}
      *argument C9
       (a){ignorable_leading_space: }
       *def_category C1
       |added_for_definition:{1}
        *def_line_arg C1
         {normal_text:Instance Variable}
       {spaces: }
       *def_class C1
        *def_line_arg C1
         {normal_text:SSS}
       {spaces: }
       *def_name C1
        *def_line_arg C1
         {normal_text:BBB}
       {spaces: }
       *def_arg C1
        *def_line_arg C1
         {normal_text:CCC}
       {ignorable_leading_space:\\n}
     *normal_command@end C1 l4
     |text_arg:{defivar}
      *argument C3
       {ignorable_leading_space: }
       {normal_text:defivar}
       {ignorable_leading_space:\\n}
    *normal_command@end C1 l5
    |text_arg:{copying}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:copying}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@documentlanguage C1 l7
   |global_command_number:{1}
   |text_arg:{sr}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:sr}
     {ignorable_leading_space:\\n}
   *normal_command@documentscript C1 l8
   |global_command_number:{1}
   |text_arg:{UkNo}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:UkNo}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
 *normal_command@node C1 l10 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C2 l11 {top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l13 {chap}
 |node_number:{2}
 |target_identifier:{chap}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chap}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C17 l14 {Chap}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Chap}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defivar C2 l16
   *arguments_line C1 l16
   |def_command:{defivar}
   |documentlanguage:{sr}
   |documentscript:{UkNo}
   |element_node:{chap}
   |index_entry:I{vr,2}
   |original_def_cmdname:{defivar}
    *argument C9
     (a){ignorable_leading_space: }
     *def_category C1
     |added_for_definition:{1}
      *untranslated_def_line_arg C1
      |documentlanguage:{sr}
      |documentscript:{UkNo}
      |translation_context:{category of instance variables in object-oriented programming for @defivar}
       {untranslated:Instance Variable}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:some}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:other}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:ivar}
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l17
   |text_arg:{defivar}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defivar}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentscript C1 l19
  |global_command_number:{2}
  |text_arg:{}
   *argument C1
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defivar C2 l21
   *arguments_line C1 l21
   |def_command:{defivar}
   |documentlanguage:{sr}
   |element_node:{chap}
   |index_entry:I{vr,3}
   |original_def_cmdname:{defivar}
    *argument C9
     (a){ignorable_leading_space: }
     *def_category C1
     |added_for_definition:{1}
      *untranslated_def_line_arg C1
      |documentlanguage:{sr}
      |translation_context:{category of instance variables in object-oriented programming for @defivar}
       {untranslated:Instance Variable}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:after}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:reset}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:ivar}
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l22
   |text_arg:{defivar}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defivar}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentscript C1 l24
  |global_command_number:{3}
  |text_arg:{Bad}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Bad}
    {ignorable_leading_space:\\n}
  *normal_command@documentlanguage C1 l25
  |global_command_number:{2}
  |text_arg:{az}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:az}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defivar C2 l27
   *arguments_line C1 l27
   |def_command:{defivar}
   |documentlanguage:{az}
   |element_node:{chap}
   |index_entry:I{vr,4}
   |original_def_cmdname:{defivar}
    *argument C9
     (a){ignorable_leading_space: }
     *def_category C1
     |added_for_definition:{1}
      *untranslated_def_line_arg C1
      |documentlanguage:{az}
      |translation_context:{category of instance variables in object-oriented programming for @defivar}
       {untranslated:Instance Variable}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:script}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:before}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:change}
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l28
   |text_arg:{defivar}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defivar}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentscript C1 l30
  |global_command_number:{4}
  |text_arg:{wwrong}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:wwrong}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defivar C2 l32
   *arguments_line C1 l32
   |def_command:{defivar}
   |documentlanguage:{az}
   |documentscript:{wwrong}
   |element_node:{chap}
   |index_entry:I{vr,5}
   |original_def_cmdname:{defivar}
    *argument C9
     (a){ignorable_leading_space: }
     *def_category C1
     |added_for_definition:{1}
      *untranslated_def_line_arg C1
      |documentlanguage:{az}
      |documentscript:{wwrong}
      |translation_context:{category of instance variables in object-oriented programming for @defivar}
       {untranslated:Instance Variable}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:after}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:script}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:change}
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l33
   |text_arg:{defivar}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defivar}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
';


$result_texis{'unknown_documentscript_selection'} = '
@copying
@defivar SSS BBB CCC
@end defivar
@end copying

@documentlanguage sr
@documentscript UkNo

@node Top
@top top

@node chap
@chapter Chap

@defivar some other ivar
@end defivar

@documentscript

@defivar after reset ivar
@end defivar

@documentscript Bad
@documentlanguage az

@defivar script before change
@end defivar

@documentscript wwrong

@defivar after script change
@end defivar

';


$result_texts{'unknown_documentscript_selection'} = '

top
***

1 Chap
******

Променљива примерка од some: other ivar


Променљива примерка од after: reset ivar


Instance Variable of script: before change


Instance Variable of after: script change

';

$result_errors{'unknown_documentscript_selection'} = '* W l8|unknown language script name `UkNo\'
 warning: unknown language script name `UkNo\'

* W l24|unknown language script name `Bad\'
 warning: unknown language script name `Bad\'

* W l30|unknown language script name `wwrong\'
 warning: unknown language script name `wwrong\'

';

$result_nodes_list{'unknown_documentscript_selection'} = '1|Top
 associated_section: top
 associated_title_command: top
 node_directions:
  next->chap
2|chap
 associated_section: 1 Chap
 associated_title_command: 1 Chap
 node_directions:
  prev->Top
  up->Top
';

$result_sections_list{'unknown_documentscript_selection'} = '1|top
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->Chap
 section_children:
  1|Chap
2|Chap
 associated_anchor_command: chap
 associated_node: chap
 section_directions:
  up->top
 toplevel_directions:
  prev->top
  up->top
';

$result_sectioning_root{'unknown_documentscript_selection'} = 'level: -1
list:
 1|top
';

$result_headings_list{'unknown_documentscript_selection'} = '';

$result_indices_sort_strings{'unknown_documentscript_selection'} = 'vr:
 BBB of SSS
 before of script
 other од some
 reset од after
 script of after
';


$result_converted{'plaintext'}->{'unknown_documentscript_selection'} = 'top
***

1 Chap
******

 -- Променљива примерка од some: other ivar

 -- Променљива примерка од after: reset ivar

 -- Instance Variable of script: before change

 -- Instance Variable of after: script change

';

$result_converted_sort_strings{'plaintext'}->{'unknown_documentscript_selection'} = 'vr:
 BBB of SSS
 before of script
 other од some
 reset од after
 script of after
';

1;
