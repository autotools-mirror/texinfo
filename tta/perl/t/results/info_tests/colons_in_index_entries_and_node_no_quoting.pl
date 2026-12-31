use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'colons_in_index_entries_and_node_no_quoting'} = '*document_root C4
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
  *normal_command@menu C4 l3
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l4
    {normal_text:* }
    *menu_entry_node C5
    |node_content:A{0|4}
    |normalized_target:{One_003a_003anode_002c-with-entries_002e}
     {normal_text:One}
     *normal_command@asis C1 l4
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:::}
       {ignorable_delimiter:}}
     {normal_text:node}
     *normal_command@comma C1 l4
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: with entries.}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l5
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{Concept-Index}
     {normal_text:Concept Index}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 l6
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C14 l8 {One@asis{::}node@comma{} with entries.}
 |node_number:{2}
 |target_identifier:{One_003a_003anode_002c-with-entries_002e}
  *arguments_line C1
   *argument C7
    {ignorable_leading_space: }
    {normal_text:One}
    *normal_command@asis C1 l8
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:::}
      {ignorable_delimiter:}}
    {normal_text:node}
    *normal_command@comma C1 l8
     *argument C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: with entries.}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *index_entry_command@cindex C1 l10
  |element_node:{One_003a_003anode_002c-with-entries_002e}
  |index_entry:I{cp,1}
   *argument C3
    {ignorable_leading_space: }
    {normal_text::}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 l11
  |element_node:{One_003a_003anode_002c-with-entries_002e}
  |index_entry:I{cp,2}
   *argument C3
    {ignorable_leading_space: }
    {normal_text::a}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 l12
  |element_node:{One_003a_003anode_002c-with-entries_002e}
  |index_entry:I{cp,3}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:b:c}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@example C3 l14
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C1
    {normal_text:some example just to have text\\n}
   *normal_command@end C1 l16
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *index_entry_command@cindex C1 l18
  |element_node:{One_003a_003anode_002c-with-entries_002e}
  |index_entry:I{cp,4}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:d::e}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 l19
  |element_node:{One_003a_003anode_002c-with-entries_002e}
  |index_entry:I{cp,5}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:f :d}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 l20
  |element_node:{One_003a_003anode_002c-with-entries_002e}
  |index_entry:I{cp,6}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:g: h}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:node one\\n}
  {empty_line:\\n}
 *normal_command@node C4 l24 {Concept Index}
 |node_isindex:{1}
 |node_number:{3}
 |target_identifier:{Concept-Index}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Concept Index}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 l26
  |global_command_number:{1}
  |misc_args:A{cp}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:cp}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
';


$result_texis{'colons_in_index_entries_and_node_no_quoting'} = '@node Top

@menu
* One@asis{::}node@comma{} with entries.::
* Concept Index::
@end menu

@node One@asis{::}node@comma{} with entries.

@cindex :
@cindex :a
@cindex b:c

@example
some example just to have text
@end example

@cindex d::e
@cindex f :d
@cindex g: h

node one

@node Concept Index

@printindex cp

';


$result_texts{'colons_in_index_entries_and_node_no_quoting'} = '
* One::node, with entries.::
* Concept Index::



some example just to have text


node one



';

$result_errors{'colons_in_index_entries_and_node_no_quoting'} = '';

$result_nodes_list{'colons_in_index_entries_and_node_no_quoting'} = '1|Top
 menus:
  One@asis{::}node@comma{} with entries.
  Concept Index
 node_directions:
  next->One@asis{::}node@comma{} with entries.
2|One@asis{::}node@comma{} with entries.
 node_directions:
  next->Concept Index
  prev->Top
  up->Top
3|Concept Index
 node_directions:
  prev->One@asis{::}node@comma{} with entries.
  up->Top
';

$result_sections_list{'colons_in_index_entries_and_node_no_quoting'} = '';

$result_sectioning_root{'colons_in_index_entries_and_node_no_quoting'} = '';

$result_headings_list{'colons_in_index_entries_and_node_no_quoting'} = '';

$result_indices_sort_strings{'colons_in_index_entries_and_node_no_quoting'} = 'cp:
 :
 :a
 b:c
 d::e
 f :d
 g: h
';

$result_converted_sort_strings{'file_info'}->{'colons_in_index_entries_and_node_no_quoting'} = 'cp:
 :
 :a
 b:c
 d::e
 f :d
 g: h
';

$result_converted_errors{'file_info'}->{'colons_in_index_entries_and_node_no_quoting'} = '* W l4|menu entry node name should not contain `:\'
 warning: menu entry node name should not contain `:\'

* W l8|node name should not contain `,\': One::node, with entries.
 warning: node name should not contain `,\': One::node, with entries.

* W l8|node name with index entries should not contain `:\'
 warning: node name with index entries should not contain `:\'

';

1;
