use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'parenthesis_in_node_name_explicit_refs'} = '*document_root C7
 *before_node_section C1
  *preamble
 *normal_command@node C1 l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C6 l2
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C1
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:in top.\\n}
  {empty_line:\\n}
  *normal_command@menu C4 l6
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l7
    {normal_text:* }
    *menu_entry_node C2
    |node_content:A{0|1}
    |normalized_target:{One_003a}
     {normal_text:One}
     *normal_command@asis C1 l7
      *argument C3
       {ignorable_delimiter:{}
       {normal_text::}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l8
    {normal_text:* }
    *menu_entry_node C3
    |manual_content:A{1|1}
     {normal_text:(}
     {normal_text:Two}
     {normal_text:)}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 l9
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l11 {One:}
 |node_number:{2}
 |target_identifier:{One_003a}
  *arguments_line C4
   *argument C2
    {ignorable_leading_space: }
    {normal_text:One:}
   *argument C5
   |manual_content:A{3|3}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:(}
    {normal_text:Two}
    {normal_text:)}
   *argument C3
   |node_content:A{2|2}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:Top}
   *argument C4
   |node_content:A{2|2}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C4 l12 {One:}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:One:}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:AA.\\n}
  {empty_line:\\n}
 *normal_command@node C1 l16 {@asis{(}Two)}
 |added_element:{1}
 |node_number:{3}
 |target_identifier:{_0028Two_0029}
  *arguments_line C1
   *argument C4
    {ignorable_leading_space: }
    *normal_command@asis C1
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:(}
      {ignorable_delimiter:}}
    {normal_text:Two)}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C5 l16 {(Two)}
 |section_heading_number:{2}
 |section_level:{1}
 |section_number:{3}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:(Two)}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:AA.\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@xref C1 l20
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{_0028Two_0029}
     {ignorable_delimiter:{}
     {normal_text:(Two)}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'parenthesis_in_node_name_explicit_refs'} = '@node Top
@top

in top.

@menu
* One@asis{:}::
* (Two)::
@end menu

@node One:, (Two), Top, Top
@chapter One:

AA.

@node @asis{(}Two)
@chapter (Two)

AA.

@xref{(Two)}.
';


$result_texts{'parenthesis_in_node_name_explicit_refs'} = '
in top.

* One:::
* (Two)::

1 One:
******

AA.

2 (Two)
*******

AA.

(Two).
';

$result_errors{'parenthesis_in_node_name_explicit_refs'} = '* W l20|@xref to `(Two)\', different from node name `@asis{(}Two)\'
 warning: @xref to `(Two)\', different from node name `@asis{(}Two)\'

* W l1|node `Top\' lacks menu item for `@asis{(}Two)\' but is above it in sectioning
 warning: node `Top\' lacks menu item for `@asis{(}Two)\' but is above it in sectioning

* W l7|@menu entry node name `One@asis{:}\' different from node name `One:\'
 warning: @menu entry node name `One@asis{:}\' different from node name `One:\'

';

$result_nodes_list{'parenthesis_in_node_name_explicit_refs'} = '1|Top
 associated_section
 associated_title_command
 menus:
  One@asis{:}
  (Two)
 node_directions:
  next->One:
2|One:
 associated_section: 1 One:
 associated_title_command: 1 One:
 node_directions:
  next->(Two)
  prev->Top
  up->Top
3|@asis{(}Two)
 associated_section: 2 (Two)
 associated_title_command: 2 (Two)
 node_directions:
  prev->One:
  up->Top
';

$result_sections_list{'parenthesis_in_node_name_explicit_refs'} = '1
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->One:
 section_children:
  1|One:
  2|(Two)
2|One:
 associated_anchor_command: One:
 associated_node: One:
 section_directions:
  next->(Two)
  up->
 toplevel_directions:
  next->(Two)
  prev->
  up->
3|(Two)
 associated_anchor_command: @asis{(}Two)
 associated_node: @asis{(}Two)
 section_directions:
  prev->One:
  up->
 toplevel_directions:
  prev->One:
  up->
';

$result_sectioning_root{'parenthesis_in_node_name_explicit_refs'} = 'level: -1
list:
 1|
';

$result_headings_list{'parenthesis_in_node_name_explicit_refs'} = '';


$result_converted{'info'}->{'parenthesis_in_node_name_explicit_refs'} = Encode::encode('utf-8', 'This is , produced from .


File: ,  Node: Top,  Next: One:,  Up: (dir)

in top.

* Menu:

* One:::
* (Two)::


File: ,  Node: One:,  Next: (Two),  Prev: Top,  Up: Top

1 One:
******

AA.


File: ,  Node: (Two),  Prev: One:,  Up: Top

2 (Two)
*******

AA.

   *Note (Two)::.


Tag Table:
Node: Top27
Node: One:114
Node: (Two)193

End Tag Table


Local Variables:
coding: utf-8
End:
');

$result_converted_errors{'info'}->{'parenthesis_in_node_name_explicit_refs'} = '* W l7|menu entry node name should not contain `:\'
 warning: menu entry node name should not contain `:\'

';

1;
