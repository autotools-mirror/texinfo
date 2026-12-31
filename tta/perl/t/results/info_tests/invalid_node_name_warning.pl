use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'invalid_node_name_warning'} = '*document_root C5
 *before_node_section C2
  *before_beginning C1
   {empty_line:\\n}
  *preamble
 *normal_command@node C4 l2 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@menu C5 l4
   *arguments_line C1
    *line_arg C1
     {ignorable_leading_space:\\n}
   *menu_entry C5 l5
    {normal_text:* }
    *menu_entry_name C1
     *normal_command@asis C1 l5
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:truc:}
       {ignorable_delimiter:}}
    {normal_text:: }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{nodename_002e-a}
     *normal_command@asis C1 l5
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:nodename. a}
       {ignorable_delimiter:}}
    {normal_text:\\n}
   *menu_entry C6 l6
    {normal_text:* }
    *menu_entry_name C1
     {normal_text:machin}
    {normal_text:: }
    *menu_entry_node C3
    |node_content:A{0|2}
    |normalized_target:{node_002ccomma}
     {normal_text:node}
     *normal_command@comma C1 l6
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text:comma}
    {normal_text:, }
    *menu_entry_description C1
     *preformatted C1
      {normal_text:def\\n}
   *menu_entry C4 l7
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{bidule_003a}
     *normal_command@asis C1 l7
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:bidule:}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 l8
   |text_arg:{menu}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C2 l10 {@asis{nodename. a}}
 |node_number:{2}
 |target_identifier:{nodename_002e-a}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@asis C1 l10
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:nodename. a}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C2 l12 {node@comma{}comma}
 |node_number:{3}
 |target_identifier:{node_002ccomma}
  *arguments_line C1
   *line_arg C5
    {ignorable_leading_space: }
    {normal_text:node}
    *normal_command@comma C1 l12
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text:comma}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C3 l14 {@asis{bidule:}}
 |node_number:{4}
 |target_identifier:{bidule_003a}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@asis C1 l14
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:bidule:}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C6
   *normal_command@ref C2 l16
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{nodename_002e-a}
     {ignorable_delimiter:{}
     *normal_command@asis C1 l16
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:nodename. a}
       {ignorable_delimiter:}}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     *normal_command@asis C1 l16
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:truc:}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@ref C2 l16
    *brace_arg C4
    |node_content:A{1|3}
    |normalized_target:{node_002ccomma}
     {ignorable_delimiter:{}
     {normal_text:node}
     *normal_command@comma C1 l16
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text:comma}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:machin}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@ref C1 l17
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{bidule_003a}
     {ignorable_delimiter:{}
     *normal_command@asis C1 l17
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:bidule:}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'invalid_node_name_warning'} = '
@node Top

@menu
* @asis{truc:}: @asis{nodename. a}
* machin: node@comma{}comma, def
* @asis{bidule:}::
@end menu

@node @asis{nodename. a}

@node node@comma{}comma

@node @asis{bidule:}

@ref{@asis{nodename. a}, @asis{truc:}}. @ref{node@comma{}comma, machin}.
@ref{@asis{bidule:}}.
';


$result_texts{'invalid_node_name_warning'} = '
* truc:: nodename. a
* machin: node,comma, def
* bidule:::




nodename. a. node,comma.
bidule:.
';

$result_errors{'invalid_node_name_warning'} = '';

$result_nodes_list{'invalid_node_name_warning'} = '1|Top
 menus:
  @asis{nodename. a}
  node@comma{}comma
  @asis{bidule:}
 node_directions:
  next->@asis{nodename. a}
2|@asis{nodename. a}
 node_directions:
  next->node@comma{}comma
  prev->Top
  up->Top
3|node@comma{}comma
 node_directions:
  next->@asis{bidule:}
  prev->@asis{nodename. a}
  up->Top
4|@asis{bidule:}
 node_directions:
  prev->node@comma{}comma
  up->Top
';

$result_sections_list{'invalid_node_name_warning'} = '';

$result_sectioning_root{'invalid_node_name_warning'} = '';

$result_headings_list{'invalid_node_name_warning'} = '';


$result_converted{'info'}->{'invalid_node_name_warning'} = Encode::encode('utf-8', 'This is , produced from .


File: ,  Node: Top,  Next: nodename. a,  Up: (dir)

* Menu:

* truc:: nodename. a
* machin: node,comma, def
* bidule:::


File: ,  Node: nodename. a,  Next: node,comma,  Prev: Top,  Up: Top


File: ,  Node: node,comma,  Next: bidule:,  Prev: nodename. a,  Up: Top


File: ,  Node: bidule:,  Prev: node,comma,  Up: Top

*note truc:: nodename. a.  *note machin: node,comma.  *note bidule:::.


Tag Table:
Node: Top27
Node: nodename. a158
Node: node,comma231
Node: bidule:308

End Tag Table


Local Variables:
coding: utf-8
End:
');

$result_converted_errors{'info'}->{'invalid_node_name_warning'} = '* W l5|menu entry name should not contain `:\'
 warning: menu entry name should not contain `:\'

* W l5|menu entry node name should not contain `. \'
 warning: menu entry node name should not contain `. \'

* W l6|menu entry node name should not contain `,\'
 warning: menu entry node name should not contain `,\'

* W l7|menu entry node name should not contain `:\'
 warning: menu entry node name should not contain `:\'

* W l12|node name should not contain `,\': node,comma
 warning: node name should not contain `,\': node,comma

* W l16|@ref cross-reference name should not contain `:\'
 warning: @ref cross-reference name should not contain `:\'

* W l16|@ref node name should not contain `.\'
 warning: @ref node name should not contain `.\'

* W l16|@ref node name should not contain `,\'
 warning: @ref node name should not contain `,\'

* W l17|@ref node name should not contain `:\'
 warning: @ref node name should not contain `:\'

';

1;
