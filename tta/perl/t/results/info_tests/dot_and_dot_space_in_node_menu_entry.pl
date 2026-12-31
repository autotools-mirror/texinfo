use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'dot_and_dot_space_in_node_menu_entry'} = '*document_root C3
 *before_node_section C1
  *preamble
 *normal_command@node C4 l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@menu C3 l3
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C5 l4
    {normal_text:* }
    *menu_entry_name C1
     {normal_text:name}
    {normal_text:: }
    *menu_entry_node C3
    |node_content:A{0|2}
    |normalized_target:{aa_002ebb_002e-c}
     {normal_text:aa.bb}
     *normal_command@asis C1 l4
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:. }
       {ignorable_delimiter:}}
     {normal_text:c}
    {normal_text:\\n}
   *normal_command@end C1 l5
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l7 {aa.bb@asis{. }c}
 |node_number:{2}
 |target_identifier:{aa_002ebb_002e-c}
  *arguments_line C1
   *argument C5
    {ignorable_leading_space: }
    {normal_text:aa.bb}
    *normal_command@asis C1 l7
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:. }
      {ignorable_delimiter:}}
    {normal_text:c}
    {ignorable_leading_space:\\n}
';


$result_texis{'dot_and_dot_space_in_node_menu_entry'} = '@node Top

@menu
* name: aa.bb@asis{. }c
@end menu

@node aa.bb@asis{. }c
';


$result_texts{'dot_and_dot_space_in_node_menu_entry'} = '
* name: aa.bb. c

';

$result_errors{'dot_and_dot_space_in_node_menu_entry'} = '';

$result_nodes_list{'dot_and_dot_space_in_node_menu_entry'} = '1|Top
 menus:
  aa.bb@asis{. }c
 node_directions:
  next->aa.bb@asis{. }c
2|aa.bb@asis{. }c
 node_directions:
  prev->Top
  up->Top
';

$result_sections_list{'dot_and_dot_space_in_node_menu_entry'} = '';

$result_sectioning_root{'dot_and_dot_space_in_node_menu_entry'} = '';

$result_headings_list{'dot_and_dot_space_in_node_menu_entry'} = '';


$result_converted{'info'}->{'dot_and_dot_space_in_node_menu_entry'} = Encode::encode('utf-8', 'This is , produced from .


File: ,  Node: Top,  Next: aa.bb. c,  Up: (dir)

* Menu:

* name: aa.bb. c


File: ,  Node: aa.bb. c,  Prev: Top,  Up: Top


Tag Table:
Node: Top27
Node: aa.bb. c107

End Tag Table


Local Variables:
coding: utf-8
End:
');

$result_converted_errors{'info'}->{'dot_and_dot_space_in_node_menu_entry'} = '* W l4|menu entry node name should not contain `. \'
 warning: menu entry node name should not contain `. \'

';

1;
