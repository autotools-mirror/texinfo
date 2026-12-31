use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'index_nodes_no_split_no_use_nodes'} = '*document_root C7
 *before_node_section C2
  *before_beginning C2
   {raw:\\input texinfo @c -*-texinfo-*-\\n}
   {empty_line:\\n}
  *preamble
 *normal_command@node C13 index_nodes.texi:l3 {Top}
 |node_isindex:{1}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 index_nodes.texi:l4
  |element_node:{Top}
  |index_entry:I{cp,1}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:entry a}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 index_nodes.texi:l6
  |global_command_number:{1}
  |misc_args:A{cp}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:cp}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 index_nodes.texi:l8
  |global_command_number:{2}
  |misc_args:A{fn}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:fn}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:And one one more index\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 index_nodes.texi:l12
  |global_command_number:{3}
  |misc_args:A{cp}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:cp}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@menu C3 index_nodes.texi:l14
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 index_nodes.texi:l15
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{chap-first}
     {normal_text:chap first}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 index_nodes.texi:l16
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C7 index_nodes.texi:l18 {chap first}
 |node_isindex:{1}
 |node_number:{2}
 |target_identifier:{chap-first}
  *arguments_line C4
   *argument C2
    {ignorable_leading_space: }
    {normal_text:chap first}
   *argument C1
    {ignorable_delimiter:,}
   *argument C2
   |node_content:A{1|1}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {normal_text:Top}
   *argument C4
   |node_content:A{2|2}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
  *paragraph C5
   {normal_text:Text and then index entries\\n}
   *index_entry_command@cindex C1 index_nodes.texi:l20
   |element_node:{chap-first}
   |index_entry:I{cp,2}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:entry in node}
     {ignorable_leading_space:\\n}
   *index_entry_command@cindex C1 index_nodes.texi:l21
   |element_node:{chap-first}
   |index_entry:I{cp,3}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:! entry in node}
     {ignorable_leading_space:\\n}
   *index_entry_command@findex C1 index_nodes.texi:l22
   |element_node:{chap-first}
   |index_entry:I{fn,1}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:fun in node}
     {ignorable_leading_space:\\n}
   *index_entry_command@cindex C1 index_nodes.texi:l23
   |element_node:{chap-first}
   |index_entry:I{cp,4}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:entry in node}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 index_nodes.texi:l25
  |global_command_number:{4}
  |misc_args:A{cp}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:cp}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@menu C3 index_nodes.texi:l27
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 index_nodes.texi:l28
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{second}
     {normal_text:second}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 index_nodes.texi:l29
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C5 index_nodes.texi:l31 {second}
 |node_isindex:{1}
 |node_number:{3}
 |target_identifier:{second}
  *arguments_line C4
   *argument C2
    {ignorable_leading_space: }
    {normal_text:second}
   *argument C1
    {ignorable_delimiter:,}
   *argument C1
    {ignorable_delimiter:,}
   *argument C3
   |node_content:A{1|1}
   |normalized_target:{chap-first}
    {ignorable_delimiter:,}
    {normal_text:chap first}
    {ignorable_leading_space:\\n}
  *normal_command@menu C4 index_nodes.texi:l32
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 index_nodes.texi:l33
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{a-node}
     {normal_text:a node}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 index_nodes.texi:l34
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{another}
     {normal_text:another}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 index_nodes.texi:l35
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 index_nodes.texi:l37
  |global_command_number:{5}
  |misc_args:A{fn}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:fn}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C6 index_nodes.texi:l39 {another}
 |node_number:{4}
 |target_identifier:{another}
  *arguments_line C4
   *argument C2
    {ignorable_leading_space: }
    {normal_text:another}
   *argument C2
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
   *argument C3
   |node_content:A{2|2}
   |normalized_target:{a-node}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:a node}
   *argument C4
   |node_content:A{2|2}
   |normalized_target:{second}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:second}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *index_entry_command@cindex C1 index_nodes.texi:l41
  |element_node:{another}
  |index_entry:I{cp,5}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:something}
    {ignorable_leading_space:\\n}
  *index_entry_command@findex C1 index_nodes.texi:l42
  |element_node:{another}
  |index_entry:I{fn,2}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:somewhere}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 index_nodes.texi:l43
  |element_node:{another}
  |index_entry:I{cp,6}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:another}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C10 index_nodes.texi:l45 {a node}
 |node_isindex:{1}
 |node_number:{5}
 |target_identifier:{a-node}
  *arguments_line C4
   *argument C2
    {ignorable_leading_space: }
    {normal_text:a node}
   *argument C3
   |node_content:A{2|2}
   |normalized_target:{another}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:another}
   *argument C2
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
   *argument C3
   |node_content:A{1|1}
   |normalized_target:{second}
    {ignorable_delimiter:,}
    {normal_text:second}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 index_nodes.texi:l46
  |element_node:{a-node}
  |index_entry:I{cp,7}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:entry after printindex}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 index_nodes.texi:l48
  |global_command_number:{6}
  |misc_args:A{cp}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:cp}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *index_entry_command@findex C1 index_nodes.texi:l50
  |element_node:{a-node}
  |index_entry:I{fn,3}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:a function}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 index_nodes.texi:l51
  |element_node:{a-node}
  |index_entry:I{cp,8}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:a concept a node}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 index_nodes.texi:l53
  |global_command_number:{7}
  |misc_args:A{cp}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:cp}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@bye C1
  *argument C1
   {ignorable_leading_space:\\n}
';


$result_texis{'index_nodes_no_split_no_use_nodes'} = '\\input texinfo @c -*-texinfo-*-

@node Top
@cindex entry a

@printindex cp

@printindex fn

And one one more index

@printindex cp

@menu
* chap first::
@end menu

@node chap first,,Top, Top
Text and then index entries
@cindex entry in node
@cindex ! entry in node
@findex fun in node
@cindex entry in node

@printindex cp

@menu
* second::
@end menu

@node second,,,chap first
@menu
* a node::
* another::
@end menu

@printindex fn

@node another, , a node, second

@cindex something
@findex somewhere
@cindex another

@node a node, another, ,second
@cindex entry after printindex

@printindex cp

@findex a function
@cindex a concept a node

@printindex cp

@bye
';


$result_texts{'index_nodes_no_split_no_use_nodes'} = '


And one one more index


* chap first::

Text and then index entries


* second::

* a node::
* another::








';

$result_errors{'index_nodes_no_split_no_use_nodes'} = '';

$result_nodes_list{'index_nodes_no_split_no_use_nodes'} = '1|Top
 menus:
  chap first
 node_directions:
  next->chap first
2|chap first
 menus:
  second
 node_directions:
  prev->Top
  up->Top
3|second
 menus:
  a node
  another
 node_directions:
  up->chap first
4|another
 node_directions:
  prev->a node
  up->second
5|a node
 node_directions:
  next->another
  up->second
';

$result_sections_list{'index_nodes_no_split_no_use_nodes'} = '';

$result_sectioning_root{'index_nodes_no_split_no_use_nodes'} = '';

$result_headings_list{'index_nodes_no_split_no_use_nodes'} = '';

$result_indices_sort_strings{'index_nodes_no_split_no_use_nodes'} = 'cp:
 ! entry in node
 a concept a node
 another
 entry a
 entry after printindex
 entry in node
 entry in node
 something
fn:
 a function
 fun in node
 somewhere
';

$result_converted_sort_strings{'file_html'}->{'index_nodes_no_split_no_use_nodes'} = 'cp:
 ! entry in node
 a concept a node
 another
 entry a
 entry after printindex
 entry in node
 entry in node
 something
fn:
 a function
 fun in node
 somewhere
';

$result_converted_errors{'file_html'}->{'index_nodes_no_split_no_use_nodes'} = '* W index_nodes.texi|must specify a title with a title command or @top
 warning: must specify a title with a title command or @top

* W index_nodes.texi:l21|entry for index `cp\' for @printindex cp outside of any section
 warning: entry for index `cp\' for @printindex cp outside of any section

* W index_nodes.texi:l51|entry for index `cp\' for @printindex cp outside of any section
 warning: entry for index `cp\' for @printindex cp outside of any section

* W index_nodes.texi:l43|entry for index `cp\' for @printindex cp outside of any section
 warning: entry for index `cp\' for @printindex cp outside of any section

* W index_nodes.texi:l4|entry for index `cp\' for @printindex cp outside of any section
 warning: entry for index `cp\' for @printindex cp outside of any section

* W index_nodes.texi:l46|entry for index `cp\' for @printindex cp outside of any section
 warning: entry for index `cp\' for @printindex cp outside of any section

* W index_nodes.texi:l20|entry for index `cp\' for @printindex cp outside of any section
 warning: entry for index `cp\' for @printindex cp outside of any section

* W index_nodes.texi:l23|entry for index `cp\' for @printindex cp outside of any section
 warning: entry for index `cp\' for @printindex cp outside of any section

* W index_nodes.texi:l41|entry for index `cp\' for @printindex cp outside of any section
 warning: entry for index `cp\' for @printindex cp outside of any section

* W index_nodes.texi:l50|entry for index `fn\' for @printindex fn outside of any section
 warning: entry for index `fn\' for @printindex fn outside of any section

* W index_nodes.texi:l22|entry for index `fn\' for @printindex fn outside of any section
 warning: entry for index `fn\' for @printindex fn outside of any section

* W index_nodes.texi:l42|entry for index `fn\' for @printindex fn outside of any section
 warning: entry for index `fn\' for @printindex fn outside of any section

';

$result_converted_sort_strings{'file_plaintext'}->{'index_nodes_no_split_no_use_nodes'} = 'cp:
 ! entry in node
 a concept a node
 another
 entry a
 entry after printindex
 entry in node
 entry in node
 something
fn:
 a function
 fun in node
 somewhere
';

1;
