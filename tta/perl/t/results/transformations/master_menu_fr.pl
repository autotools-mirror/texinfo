use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'master_menu_fr'} = '*document_root C7
 *before_node_section C2
  *before_beginning C2
   {raw:\\input texinfo.tex\\n}
   {empty_line:\\n}
  *preamble C2
   *normal_command@documentlanguage C1 no_master_menu_fr.texi:l3
   |global_command_number:{1}
   |text_arg:{fr}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:fr}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
 *normal_command@node C1 no_master_menu_fr.texi:l5 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C4 no_master_menu_fr.texi:l6 {max}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:max}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@menu C5 no_master_menu_fr.texi:l8
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 no_master_menu_fr.texi:l9
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{chap}
     {normal_text:chap}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_comment C1
    *preformatted C1
     {empty_line:\\n}
   *normal_command@detailmenu C4
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *menu_comment C1
     *preformatted C12
      {normal_text: --- Liste d}
      *normal_command@\' C1
       *argument C1
        {normal_text:e}
      {normal_text:taill}
      *normal_command@\' C1
       *argument C1
        {normal_text:e}
      {normal_text:e des n}
      *normal_command@oe C1
       *argument C2
        {ignorable_delimiter:{}
        {ignorable_delimiter:}}
      {normal_text:uds ---}
      {normal_text:\\n}
      {empty_line:\\n}
      {normal_text:chap}
      {empty_line:\\n}
      {empty_line:\\n}
    *menu_entry C4
     {normal_text:* }
     *menu_entry_node C1
     |node_content:A{0|0}
     |normalized_target:{section}
      {normal_text:section}
     {normal_text:::}
     *menu_entry_description C1
      *preformatted C1
       {normal_text:\\n}
    *normal_command@end C1
    |text_arg:{detailmenu}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:detailmenu}
      {ignorable_leading_space:\\n}
   *normal_command@end C1 no_master_menu_fr.texi:l10
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 no_master_menu_fr.texi:l12 {chap}
 |node_number:{2}
 |target_identifier:{chap}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chap}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C4 no_master_menu_fr.texi:l13 {chap}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chap}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@menu C3 no_master_menu_fr.texi:l15
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 no_master_menu_fr.texi:l16
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{section}
     {normal_text:section}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 no_master_menu_fr.texi:l17
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 no_master_menu_fr.texi:l19 {section}
 |node_number:{3}
 |target_identifier:{section}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:section}
    {ignorable_leading_space:\\n}
 *normal_command@section C1 no_master_menu_fr.texi:l20 {sec}
 |section_heading_number:{1.1}
 |section_level:{2}
 |section_number:{3}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:sec}
    {ignorable_leading_space:\\n}
';


$result_texis{'master_menu_fr'} = '\\input texinfo.tex

@documentlanguage fr

@node Top
@top max

@menu
* chap::

@detailmenu
 --- Liste d@\'etaill@\'ee des n@oe{}uds ---

chap

* section::
@end detailmenu
@end menu

@node chap
@chapter chap

@menu
* section::
@end menu

@node section
@section sec
';


$result_texts{'master_menu_fr'} = '
max
***

* chap::

 -- Liste de\'taille\'e des noeuds --

chap

* section::

1 chap
******

* section::

1.1 sec
=======
';

$result_errors{'master_menu_fr'} = '';

$result_nodes_list{'master_menu_fr'} = '1|Top
 associated_section: max
 associated_title_command: max
 menus:
  chap
 node_directions:
  next->chap
2|chap
 associated_section: 1 chap
 associated_title_command: 1 chap
 menus:
  section
 node_directions:
  prev->Top
  up->Top
3|section
 associated_section: 1.1 sec
 associated_title_command: 1.1 sec
 node_directions:
  up->chap
';

$result_sections_list{'master_menu_fr'} = '1|max
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->chap
 section_children:
  1|chap
2|chap
 associated_anchor_command: chap
 associated_node: chap
 section_directions:
  up->max
 toplevel_directions:
  prev->max
  up->max
 section_children:
  1|sec
3|sec
 associated_anchor_command: section
 associated_node: section
 section_directions:
  up->chap
';

$result_sectioning_root{'master_menu_fr'} = 'level: -1
list:
 1|max
';

$result_headings_list{'master_menu_fr'} = '';


$result_converted{'info'}->{'master_menu_fr'} = Encode::encode('utf-8', 'This is , produced from no_master_menu_fr.texi.


File: ,  Node: Top,  Next: chap,  Up: (dir)

max
***

* Menu:

* chap::

 -- Liste détaillée des nœuds --

chap

* section::


File: ,  Node: chap,  Prev: Top,  Up: Top

1 chap
******

* Menu:

* section::


File: ,  Node: section,  Up: chap

1.1 sec
=======


Tag Table:
Node: Top49
Node: chap180
Node: section262

End Tag Table


Local Variables:
coding: utf-8
Info-documentlanguage: fr
End:
');

1;
