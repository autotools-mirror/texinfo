use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'anchor_in_menu_entry_name'} = '*document_root C3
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
   *menu_entry C6 l4
    {normal_text:* }
    *menu_entry_name C4
     {normal_text:name }
     *normal_command@anchor C1 l4
     |target_identifier:{point}
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:point}
       {ignorable_delimiter:}}
     {ignorable_leading_space: }
     {normal_text:after anchor}
    {normal_text:: }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{first}
     {normal_text:first}
    {normal_text:.}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 l5
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l7 {first}
 |node_number:{2}
 |target_identifier:{first}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:first}
    {ignorable_leading_space:\\n}
';


$result_texis{'anchor_in_menu_entry_name'} = '@node Top

@menu
* name @anchor{point} after anchor: first.
@end menu

@node first
';


$result_texts{'anchor_in_menu_entry_name'} = '
* name after anchor: first.

';

$result_errors{'anchor_in_menu_entry_name'} = '';

$result_nodes_list{'anchor_in_menu_entry_name'} = '1|Top
 menus:
  first
 node_directions:
  next->first
2|first
 node_directions:
  prev->Top
  up->Top
';

$result_sections_list{'anchor_in_menu_entry_name'} = '';

$result_sectioning_root{'anchor_in_menu_entry_name'} = '';

$result_headings_list{'anchor_in_menu_entry_name'} = '';


$result_converted{'info'}->{'anchor_in_menu_entry_name'} = Encode::encode('utf-8', 'This is , produced from .


File: ,  Node: Top,  Next: first,  Up: (dir)

* Menu:

* name after anchor: first.


File: ,  Node: first,  Prev: Top,  Up: Top


Tag Table:
Node: Top27
Node: first113

End Tag Table


Local Variables:
coding: utf-8
End:
');

1;
