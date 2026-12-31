use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'nodes_before_top_split_chapter_no_nodes'} = '*document_root C9
 *before_node_section C2
  *before_beginning C2
   {raw:\\input texinfo @c -*-texinfo-*-\\n}
   {empty_line:\\n}
  *preamble C3
   *normal_command@c C1
    *argument C3
     {ignorable_leading_space: }
     {raw:test nodes before Top node}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   {empty_line:\\n}
 *normal_command@node C6 nodes_before_top.texi:l6 {first before top}
 |node_isindex:{1}
 |node_number:{1}
 |target_identifier:{first-before-top}
  *arguments_line C4
   *argument C2
    {ignorable_leading_space: }
    {normal_text:first before top}
   *argument C3
   |node_content:A{2|2}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:Top}
   *argument C2
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
   *argument C5
   |manual_content:A{2|2}
    {ignorable_delimiter:,}
    {normal_text:(}
    {normal_text:dir}
    {normal_text:)}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 nodes_before_top.texi:l7
  |element_node:{first-before-top}
  |index_entry:I{cp,1}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:first before top}
    {ignorable_leading_space:\\n}
  *normal_command@printindex C1 nodes_before_top.texi:l8
  |global_command_number:{1}
  |misc_args:A{cp}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:cp}
    {ignorable_leading_space:\\n}
  *paragraph C1
   {normal_text:in first node\\n}
  *normal_command@menu C3 nodes_before_top.texi:l10
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 nodes_before_top.texi:l11
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{node-in-menu-before-top}
     {normal_text:node in menu before top}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 nodes_before_top.texi:l12
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C9 nodes_before_top.texi:l14 {node in menu before top}
 |node_isindex:{1}
 |node_number:{2}
 |target_identifier:{node-in-menu-before-top}
  *arguments_line C4
   *argument C2
    {ignorable_leading_space: }
    {normal_text:node in menu before top}
   *argument C1
    {ignorable_delimiter:,}
   *argument C1
    {ignorable_delimiter:,}
   *argument C3
   |node_content:A{1|1}
   |normalized_target:{first-before-top}
    {ignorable_delimiter:,}
    {normal_text:first before top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *index_entry_command@cindex C1 nodes_before_top.texi:l16
  |element_node:{node-in-menu-before-top}
  |index_entry:I{cp,2}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:node in menu before top}
    {ignorable_leading_space:\\n}
  *normal_command@printindex C1 nodes_before_top.texi:l17
  |global_command_number:{2}
  |misc_args:A{cp}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:cp}
    {ignorable_leading_space:\\n}
  *paragraph C1
   {normal_text:node in menu before top text\\n}
  {empty_line:\\n}
  *index_entry_command@cindex C1 nodes_before_top.texi:l20
  |element_node:{node-in-menu-before-top}
  |index_entry:I{cp,3}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:printindex node in menu before top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  {empty_line:\\n}
 *normal_command@node C13 nodes_before_top.texi:l23 {Top}
 |node_isindex:{1}
 |node_number:{3}
 |target_identifier:{Top}
  *arguments_line C3
   *argument C2
    {ignorable_leading_space: }
    {normal_text:Top}
   *argument C2
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
   *argument C3
   |node_content:A{1|1}
   |normalized_target:{first-before-top}
    {ignorable_delimiter:,}
    {normal_text:first before top}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 nodes_before_top.texi:l24
  |element_node:{Top}
  |index_entry:I{cp,4}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:entry a}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 nodes_before_top.texi:l26
  |global_command_number:{3}
  |misc_args:A{cp}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:cp}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 nodes_before_top.texi:l28
  |global_command_number:{4}
  |misc_args:A{fn}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:fn}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:And one one more index\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 nodes_before_top.texi:l32
  |global_command_number:{5}
  |misc_args:A{cp}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:cp}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@menu C3 nodes_before_top.texi:l34
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 nodes_before_top.texi:l35
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{chap-first}
     {normal_text:chap first}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 nodes_before_top.texi:l36
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C7 nodes_before_top.texi:l38 {chap first}
 |node_isindex:{1}
 |node_number:{4}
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
  *paragraph C4
   {normal_text:Text and then index entries\\n}
   *index_entry_command@cindex C1 nodes_before_top.texi:l40
   |element_node:{chap-first}
   |index_entry:I{cp,5}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:! entry in node}
     {ignorable_leading_space:\\n}
   *index_entry_command@findex C1 nodes_before_top.texi:l41
   |element_node:{chap-first}
   |index_entry:I{fn,1}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:fun in node}
     {ignorable_leading_space:\\n}
   *index_entry_command@cindex C1 nodes_before_top.texi:l42
   |element_node:{chap-first}
   |index_entry:I{cp,6}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:entry in node}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 nodes_before_top.texi:l44
  |global_command_number:{6}
  |misc_args:A{cp}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:cp}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@menu C3 nodes_before_top.texi:l46
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 nodes_before_top.texi:l47
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{second}
     {normal_text:second}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 nodes_before_top.texi:l48
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C5 nodes_before_top.texi:l50 {second}
 |node_isindex:{1}
 |node_number:{5}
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
  *normal_command@menu C4 nodes_before_top.texi:l51
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 nodes_before_top.texi:l52
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{a-node}
     {normal_text:a node}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 nodes_before_top.texi:l53
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{another}
     {normal_text:another}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 nodes_before_top.texi:l54
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 nodes_before_top.texi:l56
  |global_command_number:{7}
  |misc_args:A{fn}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:fn}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C6 nodes_before_top.texi:l58 {another}
 |node_number:{6}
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
  *index_entry_command@cindex C1 nodes_before_top.texi:l60
  |element_node:{another}
  |index_entry:I{cp,7}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:something}
    {ignorable_leading_space:\\n}
  *index_entry_command@findex C1 nodes_before_top.texi:l61
  |element_node:{another}
  |index_entry:I{fn,2}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:somewhere}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 nodes_before_top.texi:l62
  |element_node:{another}
  |index_entry:I{cp,8}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:another}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C10 nodes_before_top.texi:l64 {a node}
 |node_isindex:{1}
 |node_number:{7}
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
  *index_entry_command@cindex C1 nodes_before_top.texi:l65
  |element_node:{a-node}
  |index_entry:I{cp,9}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:entry after printindex}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 nodes_before_top.texi:l67
  |global_command_number:{8}
  |misc_args:A{cp}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:cp}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *index_entry_command@findex C1 nodes_before_top.texi:l69
  |element_node:{a-node}
  |index_entry:I{fn,3}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:a function}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 nodes_before_top.texi:l70
  |element_node:{a-node}
  |index_entry:I{cp,10}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:a concept a node}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 nodes_before_top.texi:l72
  |global_command_number:{9}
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


$result_texis{'nodes_before_top_split_chapter_no_nodes'} = '\\input texinfo @c -*-texinfo-*-

@c test nodes before Top node


@node first before top, Top, ,(dir)
@cindex first before top
@printindex cp
in first node
@menu
* node in menu before top::
@end menu

@node node in menu before top,,,first before top

@cindex node in menu before top
@printindex cp
node in menu before top text

@cindex printindex node in menu before top


@node Top, ,first before top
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


$result_texts{'nodes_before_top_split_chapter_no_nodes'} = '

in first node
* node in menu before top::


node in menu before top text






And one one more index


* chap first::

Text and then index entries


* second::

* a node::
* another::








';

$result_errors{'nodes_before_top_split_chapter_no_nodes'} = '* W nodes_before_top.texi:l6|node `first before top\' not in menu
 warning: node `first before top\' not in menu

';

$result_nodes_list{'nodes_before_top_split_chapter_no_nodes'} = '1|first before top
 menus:
  node in menu before top
 node_directions:
  next->Top
  up->(dir)
2|node in menu before top
 node_directions:
  up->first before top
3|Top
 menus:
  chap first
 node_directions:
  prev->first before top
4|chap first
 menus:
  second
 node_directions:
  prev->Top
  up->Top
5|second
 menus:
  a node
  another
 node_directions:
  up->chap first
6|another
 node_directions:
  prev->a node
  up->second
7|a node
 node_directions:
  next->another
  up->second
';

$result_sections_list{'nodes_before_top_split_chapter_no_nodes'} = '';

$result_sectioning_root{'nodes_before_top_split_chapter_no_nodes'} = '';

$result_headings_list{'nodes_before_top_split_chapter_no_nodes'} = '';

$result_indices_sort_strings{'nodes_before_top_split_chapter_no_nodes'} = 'cp:
 ! entry in node
 a concept a node
 another
 entry a
 entry after printindex
 entry in node
 first before top
 node in menu before top
 printindex node in menu before top
 something
fn:
 a function
 fun in node
 somewhere
';

$result_converted_sort_strings{'file_html'}->{'nodes_before_top_split_chapter_no_nodes'} = 'cp:
 ! entry in node
 a concept a node
 another
 entry a
 entry after printindex
 entry in node
 first before top
 node in menu before top
 printindex node in menu before top
 something
fn:
 a function
 fun in node
 somewhere
';

$result_converted_errors{'file_html'}->{'nodes_before_top_split_chapter_no_nodes'} = '* W nodes_before_top.texi|must specify a title with a title command or @top
 warning: must specify a title with a title command or @top

* W nodes_before_top.texi:l40|entry for index `cp\' for @printindex cp outside of any section
 warning: entry for index `cp\' for @printindex cp outside of any section

* W nodes_before_top.texi:l70|entry for index `cp\' for @printindex cp outside of any section
 warning: entry for index `cp\' for @printindex cp outside of any section

* W nodes_before_top.texi:l62|entry for index `cp\' for @printindex cp outside of any section
 warning: entry for index `cp\' for @printindex cp outside of any section

* W nodes_before_top.texi:l24|entry for index `cp\' for @printindex cp outside of any section
 warning: entry for index `cp\' for @printindex cp outside of any section

* W nodes_before_top.texi:l65|entry for index `cp\' for @printindex cp outside of any section
 warning: entry for index `cp\' for @printindex cp outside of any section

* W nodes_before_top.texi:l42|entry for index `cp\' for @printindex cp outside of any section
 warning: entry for index `cp\' for @printindex cp outside of any section

* W nodes_before_top.texi:l7|entry for index `cp\' for @printindex cp outside of any section
 warning: entry for index `cp\' for @printindex cp outside of any section

* W nodes_before_top.texi:l16|entry for index `cp\' for @printindex cp outside of any section
 warning: entry for index `cp\' for @printindex cp outside of any section

* W nodes_before_top.texi:l20|entry for index `cp\' for @printindex cp outside of any section
 warning: entry for index `cp\' for @printindex cp outside of any section

* W nodes_before_top.texi:l60|entry for index `cp\' for @printindex cp outside of any section
 warning: entry for index `cp\' for @printindex cp outside of any section

* W nodes_before_top.texi:l69|entry for index `fn\' for @printindex fn outside of any section
 warning: entry for index `fn\' for @printindex fn outside of any section

* W nodes_before_top.texi:l41|entry for index `fn\' for @printindex fn outside of any section
 warning: entry for index `fn\' for @printindex fn outside of any section

* W nodes_before_top.texi:l61|entry for index `fn\' for @printindex fn outside of any section
 warning: entry for index `fn\' for @printindex fn outside of any section

';

1;
