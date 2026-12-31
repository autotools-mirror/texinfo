use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'multiple_lang_chapters'} = '*document_root C13
 *before_node_section C2
  *before_beginning C1
   {empty_line:\\n}
  *preamble C5
   *normal_command@documentencoding C1 l2
   |global_command_number:{1}
   |input_encoding_name:{utf-8}
   |text_arg:{utf-8}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:utf-8}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@c C1
   >SOURCEMARKS
   >ignored_conditional_block<1>
    >*normal_command@iftex C3 l5
     >*arguments_line C1
      >*argument C1
       >{ignorable_leading_space:\\n}
     >{raw:@documentlanguage ja\\n}
     >*normal_command@end C1 l7
     >|text_arg:{iftex}
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:iftex}
       >{ignorable_leading_space:\\n}
   >expanded_conditional_command<start;1>
    >*normal_command@iflatex C1 l8
     >*arguments_line C1
      >*argument C1
       >{ignorable_leading_space:\\n}
    *argument C3
     {ignorable_leading_space: }
     {raw:@node Top is ignored in TeX and LaTeX, so switch here}
     {ignorable_leading_space:\\n}
   *normal_command@documentlanguage C1 l9
   |global_command_number:{1}
   |text_arg:{ja}
   >SOURCEMARKS
   >expanded_conditional_command<end;1>
    >*normal_command@end C1 l10
    >|text_arg:{iflatex}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:iflatex}
      >{ignorable_leading_space:\\n}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:ja}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
 *normal_command@node C1 l12 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C5 l13 {Multi language file}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Multi language file}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@menu C7 l15
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l16
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{chapter-ja}
     {normal_text:chapter ja}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l17
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{chapter-en}
     {normal_text:chapter en}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l18
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{chapter-fr_005fFR}
     {normal_text:chapter fr_FR}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l19
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{chapter-de}
     {normal_text:chapter de}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l20
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{chapter-pt_005fBR}
     {normal_text:chapter pt_BR}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 l21
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentlanguage C1 l23
  |global_command_number:{2}
  |text_arg:{ja}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:ja}
    {ignorable_leading_space:\\n}
 *normal_command@node C1 l24 {chapter ja}
 |node_number:{2}
 |target_identifier:{chapter-ja}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chapter ja}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C6 l25 {ja}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:ja}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:In japanese. }
   *normal_command@xref C1 l27
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{chapter-ja}
     {ignorable_delimiter:{}
     {normal_text:chapter ja}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  *normal_command@defivar C2 l28
   *arguments_line C1 l28
   |def_command:{defivar}
   |documentlanguage:{ja}
   |element_node:{chapter-ja}
   |index_entry:I{vr,1}
   |original_def_cmdname:{defivar}
    *argument C9
     (a){ignorable_leading_space: }
     *def_category C1
     |added_for_definition:{1}
      *untranslated_def_line_arg C1
      |documentlanguage:{ja}
      |translation_context:{category of instance variables in object-oriented programming for @defivar}
       {untranslated:Instance Variable}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:AAA}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:BBB}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:CCC}
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l29
   |text_arg:{defivar}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defivar}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentlanguage C1 l31
  |global_command_number:{3}
  |text_arg:{en}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:en}
    {ignorable_leading_space:\\n}
 *normal_command@node C1 l32 {chapter en}
 |node_number:{3}
 |target_identifier:{chapter-en}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chapter en}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C6 l33 {en}
 |section_heading_number:{2}
 |section_level:{1}
 |section_number:{3}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:en}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:In english. }
   *normal_command@xref C1 l35
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{chapter-ja}
     {ignorable_delimiter:{}
     {normal_text:chapter ja}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  *normal_command@defivar C2 l36
   *arguments_line C1 l36
   |def_command:{defivar}
   |documentlanguage:{en}
   |element_node:{chapter-en}
   |index_entry:I{vr,2}
   |original_def_cmdname:{defivar}
    *argument C9
     (a){ignorable_leading_space: }
     *def_category C1
     |added_for_definition:{1}
      *untranslated_def_line_arg C1
      |documentlanguage:{en}
      |translation_context:{category of instance variables in object-oriented programming for @defivar}
       {untranslated:Instance Variable}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:AAA}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:BBB}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:CCC}
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l37
   |text_arg:{defivar}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defivar}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentlanguage C1 l39
  |global_command_number:{4}
  |text_arg:{fr_FR}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:fr_FR}
    {ignorable_leading_space:\\n}
 *normal_command@node C1 l40 {chapter fr_FR}
 |node_number:{4}
 |target_identifier:{chapter-fr_005fFR}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chapter fr_FR}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C5 l41 {fr_FR}
 |section_heading_number:{3}
 |section_level:{1}
 |section_number:{4}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:fr_FR}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defivar C2 l43
   *arguments_line C1 l43
   |def_command:{defivar}
   |documentlanguage:{fr_FR}
   |element_node:{chapter-fr_005fFR}
   |index_entry:I{vr,3}
   |original_def_cmdname:{defivar}
    *argument C9
     (a){ignorable_leading_space: }
     *def_category C1
     |added_for_definition:{1}
      *untranslated_def_line_arg C1
      |documentlanguage:{fr_FR}
      |translation_context:{category of instance variables in object-oriented programming for @defivar}
       {untranslated:Instance Variable}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:AAA}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:BBB}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:CCC}
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l44
   |text_arg:{defivar}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defivar}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentlanguage C1 l46
  |global_command_number:{5}
  |text_arg:{de}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:de}
    {ignorable_leading_space:\\n}
 *normal_command@node C1 l47 {chapter de}
 |node_number:{5}
 |target_identifier:{chapter-de}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chapter de}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C3 l48 {de}
 |section_heading_number:{4}
 |section_level:{1}
 |section_number:{5}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:de}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentlanguage C1 l50
  |global_command_number:{6}
  |text_arg:{pt_BR}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:pt_BR}
    {ignorable_leading_space:\\n}
 *normal_command@node C1 l51 {chapter pt_BR}
 |node_number:{6}
 |target_identifier:{chapter-pt_005fBR}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chapter pt_BR}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C3 l52 {pt_bR}
 |section_heading_number:{5}
 |section_level:{1}
 |section_number:{6}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:pt_bR}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:In brazilian. }
   *normal_command@xref C1 l54
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{chapter-ja}
     {ignorable_delimiter:{}
     {normal_text:chapter ja}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'multiple_lang_chapters'} = '
@documentencoding utf-8

@c @node Top is ignored in TeX and LaTeX, so switch here
@documentlanguage ja

@node Top
@top Multi language file

@menu
* chapter ja::
* chapter en::
* chapter fr_FR::
* chapter de::
* chapter pt_BR::
@end menu

@documentlanguage ja
@node chapter ja
@chapter ja

In japanese. @xref{chapter ja}.
@defivar AAA BBB CCC
@end defivar

@documentlanguage en
@node chapter en
@chapter en

In english. @xref{chapter ja}.
@defivar AAA BBB CCC
@end defivar

@documentlanguage fr_FR
@node chapter fr_FR
@chapter fr_FR

@defivar AAA BBB CCC
@end defivar

@documentlanguage de
@node chapter de
@chapter de

@documentlanguage pt_BR
@node chapter pt_BR
@chapter pt_bR

In brazilian. @xref{chapter ja}.
';


$result_texts{'multiple_lang_chapters'} = '

Multi language file
*******************

* chapter ja::
* chapter en::
* chapter fr_FR::
* chapter de::
* chapter pt_BR::

1 ja
****

In japanese. chapter ja.
Instance Variable of AAA: BBB CCC

2 en
****

In english. chapter ja.
Instance Variable of AAA: BBB CCC

3 fr_FR
*******

Variable d\'instance de AAA: BBB CCC

4 de
****

5 pt_bR
*******

In brazilian. chapter ja.
';

$result_errors{'multiple_lang_chapters'} = '';

$result_nodes_list{'multiple_lang_chapters'} = '1|Top
 associated_section: Multi language file
 associated_title_command: Multi language file
 menus:
  chapter ja
  chapter en
  chapter fr_FR
  chapter de
  chapter pt_BR
 node_directions:
  next->chapter ja
2|chapter ja
 associated_section: 1 ja
 associated_title_command: 1 ja
 node_directions:
  next->chapter en
  prev->Top
  up->Top
3|chapter en
 associated_section: 2 en
 associated_title_command: 2 en
 node_directions:
  next->chapter fr_FR
  prev->chapter ja
  up->Top
4|chapter fr_FR
 associated_section: 3 fr_FR
 associated_title_command: 3 fr_FR
 node_directions:
  next->chapter de
  prev->chapter en
  up->Top
5|chapter de
 associated_section: 4 de
 associated_title_command: 4 de
 node_directions:
  next->chapter pt_BR
  prev->chapter fr_FR
  up->Top
6|chapter pt_BR
 associated_section: 5 pt_bR
 associated_title_command: 5 pt_bR
 node_directions:
  prev->chapter de
  up->Top
';

$result_sections_list{'multiple_lang_chapters'} = '1|Multi language file
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->ja
 section_children:
  1|ja
  2|en
  3|fr_FR
  4|de
  5|pt_bR
2|ja
 associated_anchor_command: chapter ja
 associated_node: chapter ja
 section_directions:
  next->en
  up->Multi language file
 toplevel_directions:
  next->en
  prev->Multi language file
  up->Multi language file
3|en
 associated_anchor_command: chapter en
 associated_node: chapter en
 section_directions:
  next->fr_FR
  prev->ja
  up->Multi language file
 toplevel_directions:
  next->fr_FR
  prev->ja
  up->Multi language file
4|fr_FR
 associated_anchor_command: chapter fr_FR
 associated_node: chapter fr_FR
 section_directions:
  next->de
  prev->en
  up->Multi language file
 toplevel_directions:
  next->de
  prev->en
  up->Multi language file
5|de
 associated_anchor_command: chapter de
 associated_node: chapter de
 section_directions:
  next->pt_bR
  prev->fr_FR
  up->Multi language file
 toplevel_directions:
  next->pt_bR
  prev->fr_FR
  up->Multi language file
6|pt_bR
 associated_anchor_command: chapter pt_BR
 associated_node: chapter pt_BR
 section_directions:
  prev->de
  up->Multi language file
 toplevel_directions:
  prev->de
  up->Multi language file
';

$result_sectioning_root{'multiple_lang_chapters'} = 'level: -1
list:
 1|Multi language file
';

$result_headings_list{'multiple_lang_chapters'} = '';

$result_indices_sort_strings{'multiple_lang_chapters'} = 'vr:
 BBB de AAA
 BBB of AAA
 BBB of AAA
';

$result_converted_sort_strings{'file_html'}->{'multiple_lang_chapters'} = 'vr:
 BBB de AAA
 BBB of AAA
 BBB of AAA
';

$result_converted_sort_strings{'file_info'}->{'multiple_lang_chapters'} = 'vr:
 BBB de AAA
 BBB of AAA
 BBB of AAA
';

1;
