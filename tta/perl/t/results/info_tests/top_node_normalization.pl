use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'top_node_normalization'} = '*document_root C2
 *before_node_section C1
  *preamble
 *normal_command@node C5 l1 {ToP}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:ToP}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C4
   *normal_command@xref C1 l3
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{Top}
     {ignorable_delimiter:{}
     {normal_text:TOP}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@xref C1 l3
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{Top}
     {ignorable_delimiter:{}
     {normal_text:tOP}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *normal_command@menu C3 l5
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l6
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{Top}
     {normal_text:tOP}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 l7
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
';


$result_texis{'top_node_normalization'} = '@node ToP

@xref{TOP}. @xref{tOP}.

@menu
* tOP::
@end menu
';


$result_texts{'top_node_normalization'} = '
TOP. tOP.

* tOP::
';

$result_errors{'top_node_normalization'} = '* W l3|@xref to `TOP\', different from node name `ToP\'
 warning: @xref to `TOP\', different from node name `ToP\'

* W l3|@xref to `tOP\', different from node name `ToP\'
 warning: @xref to `tOP\', different from node name `ToP\'

* W l6|@menu entry node name `tOP\' different from node name `ToP\'
 warning: @menu entry node name `tOP\' different from node name `ToP\'

';

$result_nodes_list{'top_node_normalization'} = '1|ToP
 menus:
  tOP
 node_directions:
  next->ToP
';

$result_sections_list{'top_node_normalization'} = '';

$result_sectioning_root{'top_node_normalization'} = '';

$result_headings_list{'top_node_normalization'} = '';


$result_converted{'info'}->{'top_node_normalization'} = Encode::encode('utf-8', 'This is , produced from .


File: ,  Node: Top,  Next: Top,  Up: (dir)

*Note ToP::.  *Note ToP::.

* Menu:

* tOP::


Tag Table:
Node: Top27

End Tag Table


Local Variables:
coding: utf-8
End:
');

1;
