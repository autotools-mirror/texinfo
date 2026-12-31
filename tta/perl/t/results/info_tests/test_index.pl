use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'test_index'} = '*document_root C13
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
 *normal_command@top C12 l2 {Element top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Element top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@xref C1 l4
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{a-counting-anchor}
     {ignorable_delimiter:{}
     {normal_text:a counting anchor}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *paragraph C5
   {normal_text:before menu.\\n}
   *index_entry_command@cindex C1 l7
   |element_node:{Top}
   |index_entry:I{cp,1}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:in Top}
     {ignorable_leading_space:\\n}
   *index_entry_command@cindex C1 l8
   |element_node:{Top}
   |index_entry:I{cp,2}
    *argument C3
     {ignorable_leading_space: }
     *normal_command@@
     {ignorable_leading_space:\\n}
   *index_entry_command@cindex C1 l9
   |element_node:{Top}
   |index_entry:I{cp,3}
    *argument C3
     {ignorable_leading_space: }
     *normal_command@exclamdown C1 l9
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *index_entry_command@cindex C1 l10
   |element_node:{Top}
   |index_entry:I{cp,4}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:"}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@deffn C4 l12
   *arguments_line C1 l12
   |def_command:{deffn}
   |element_node:{Top}
   |index_entry:I{fn,1}
   |original_def_cmdname:{deffn}
    *argument C9
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:fset}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@var C1 l12
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:i}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:g}
     {ignorable_leading_space:\\n}
   *normal_command@deffnx C1 l13
   |def_command:{deffn}
   |element_node:{Top}
   |index_entry:I{fn,2}
   |original_def_cmdname:{deffnx}
    *argument C9
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:truc}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:machin}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:bidule}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:chose}
     {ignorable_leading_space:\\n}
   *def_item C1
    {empty_line:\\n}
   *normal_command@end C1 l15
   |text_arg:{deffn}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deffn}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@ftable C4 l17
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@emph l17
     {ignorable_leading_space:\\n}
   *table_entry C2
    *table_term C1
     *normal_command@item C1 l18
     |element_node:{Top}
     |index_entry:I{fn,3}
      *argument C3
       {ignorable_leading_space: }
       {normal_text:a fun}
       {ignorable_leading_space:\\n}
    *table_definition C2
     *paragraph C1
      {normal_text:Var text\\n}
     {empty_line:\\n}
   *table_entry C2
    *table_term C2
     *normal_command@item C1 l21
     |element_node:{Top}
     |index_entry:I{fn,4}
      *argument C3
       {ignorable_leading_space: }
       {normal_text:second fun}
       {ignorable_leading_space:\\n}
     *normal_command@itemx C1 l22
     |element_node:{Top}
     |index_entry:I{fn,5}
      *argument C3
       {ignorable_leading_space: }
       {normal_text:itemx fun}
       {ignorable_leading_space:\\n}
    *table_definition C1
     {empty_line:\\n}
   *normal_command@end C1 l24
   |text_arg:{ftable}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:ftable}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@menu C4 l26
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l27
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{name}
     {normal_text:name}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l28
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{name1-looooooooooooooooooooooooooooooooooooooooooooooooooooooooong}
     {normal_text:name1 looooooooooooooooooooooooooooooooooooooooooooooooooooooooong}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 l29
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l31 {name}
 |node_number:{2}
 |target_identifier:{name}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:name}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C171 l32 {A chapter}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:A chapter}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *index_entry_command@cindex C1 l34
  |element_node:{name}
  |index_entry:I{cp,5}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:index entry looooooooooooooooooooooooooooooooooooooooooooooooooooooooong}
    {ignorable_leading_space:\\n}
  *index_entry_command@findex C1 l35
  |element_node:{name}
  |index_entry:I{fn,6}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:function index entry}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:A paragraph \\n}
   *index_entry_command@findex C1 l38
   |element_node:{name}
   |index_entry:I{fn,7}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:other function}
     {ignorable_leading_space:\\n}
   {normal_text:end paragraph\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:a\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:a\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:a\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:a\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:a\\n}
  {empty_line:\\n}
  *index_entry_command@findex C1 l51
  |element_node:{name}
  |index_entry:I{fn,8}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:after lines.}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:b\\n}
  {empty_line:\\n}
  *index_entry_command@findex C1 l203
  |element_node:{name}
  |index_entry:I{fn,9}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:after more than 100 lines}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l205 {name1 looooooooooooooooooooooooooooooooooooooooooooooooooooooooong}
 |node_isindex:{1}
 |node_number:{3}
 |target_identifier:{name1-looooooooooooooooooooooooooooooooooooooooooooooooooooooooong}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:name1 looooooooooooooooooooooooooooooooooooooooooooooooooooooooong}
    {ignorable_leading_space:\\n}
 *normal_command@appendix C13 l206 {Index}
 |section_heading_number:{A}
 |section_level:{1}
 |section_number:{3}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Index}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *index_entry_command@cindex C1 l208
  |element_node:{name1-looooooooooooooooooooooooooooooooooooooooooooooooooooooooong}
  |index_entry:I{cp,6}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:index entry in appendix before para}
    {ignorable_leading_space:\\n}
  *paragraph C1
   {normal_text:Para.\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:Concept index\\n}
  *normal_command@printindex C1 l212
  |global_command_number:{1}
  |misc_args:A{cp}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:cp}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *index_entry_command@findex C1 l214
  |element_node:{name1-looooooooooooooooooooooooooooooooooooooooooooooooooooooooong}
  |index_entry:I{fn,10}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:index entry between indices}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:Functions index\\n}
  *normal_command@printindex C1 l217
  |global_command_number:{2}
  |misc_args:A{fn}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:fn}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@appendixsec C2 l219 {appendixsec}
 |section_heading_number:{A.1}
 |section_level:{2}
 |section_number:{4}
 |target_identifier:{appendixsec}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:appendixsec}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@appendixsubsec C2 l221 {appendixsubsec}
 |section_heading_number:{A.1.1}
 |section_level:{3}
 |section_number:{5}
 |target_identifier:{appendixsubsec}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:appendixsubsec}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@appendixsubsubsec C4 l223 {appendixsubsubsec}
 |section_heading_number:{A.1.1.1}
 |section_level:{4}
 |section_number:{6}
 |target_identifier:{appendixsubsubsec}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:appendixsubsubsec}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@chapheading C1 l225
  |global_command_number:{1}
  |heading_number:{1}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chapheading}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@centerchap C2 l227 {centerchap}
 |section_level:{1}
 |section_number:{7}
 |target_identifier:{centerchap}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:centerchap}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@chapter C7 l229 {chapter end}
 |section_heading_number:{B}
 |section_level:{1}
 |section_number:{8}
 |target_identifier:{chapter-end}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chapter end}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *index_entry_command@cindex C1 l231
  |element_node:{name1-looooooooooooooooooooooooooooooooooooooooooooooooooooooooong}
  |index_entry:I{cp,7}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:index in chapter end}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@anchor C1 l233
  |target_identifier:{a-counting-anchor}
   *argument C3
    {ignorable_delimiter:{}
    {normal_text:a counting anchor}
    {ignorable_delimiter:}}
  {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@bye C1
  *argument C1
   {ignorable_leading_space:\\n}
';


$result_texis{'test_index'} = '@node Top
@top Element top

@xref{a counting anchor}.

before menu.
@cindex in Top
@cindex @@
@cindex @exclamdown{}
@cindex "

@deffn fset @var{i} a g
@deffnx truc machin bidule chose

@end deffn

@ftable @emph
@item a fun
Var text

@item second fun
@itemx itemx fun

@end ftable

@menu
* name::
* name1 looooooooooooooooooooooooooooooooooooooooooooooooooooooooong::
@end menu

@node name
@chapter A chapter

@cindex index entry looooooooooooooooooooooooooooooooooooooooooooooooooooooooong
@findex function index entry

A paragraph 
@findex other function
end paragraph

a

a

a

a

a

@findex after lines.

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

@findex after more than 100 lines

@node name1 looooooooooooooooooooooooooooooooooooooooooooooooooooooooong
@appendix Index

@cindex index entry in appendix before para
Para.

Concept index
@printindex cp

@findex index entry between indices

Functions index
@printindex fn

@appendixsec appendixsec

@appendixsubsec appendixsubsec

@appendixsubsubsec appendixsubsubsec

@chapheading chapheading

@centerchap centerchap

@chapter chapter end

@cindex index in chapter end

@anchor{a counting anchor}

@bye
';


$result_texts{'test_index'} = 'Element top
***********

a counting anchor.

before menu.

fset: i a g
truc: machin bidule chose


a fun
Var text

second fun
itemx fun


* name::
* name1 looooooooooooooooooooooooooooooooooooooooooooooooooooooooong::

1 A chapter
***********


A paragraph 
end paragraph

a

a

a

a

a


b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b

b


Appendix A Index
****************

Para.

Concept index


Functions index

A.1 appendixsec
===============

A.1.1 appendixsubsec
--------------------

A.1.1.1 appendixsubsubsec
.........................

chapheading
***********

centerchap
**********

B chapter end
*************



';

$result_errors{'test_index'} = '* W l227|@centerchap is obsolete
 warning: @centerchap is obsolete

';

$result_nodes_list{'test_index'} = '1|Top
 associated_section: Element top
 associated_title_command: Element top
 menus:
  name
  name1 looooooooooooooooooooooooooooooooooooooooooooooooooooooooong
 node_directions:
  next->name
2|name
 associated_section: 1 A chapter
 associated_title_command: 1 A chapter
 node_directions:
  next->name1 looooooooooooooooooooooooooooooooooooooooooooooooooooooooong
  prev->Top
  up->Top
3|name1 looooooooooooooooooooooooooooooooooooooooooooooooooooooooong
 associated_section: A Index
 associated_title_command: A Index
 node_directions:
  prev->name
  up->Top
';

$result_sections_list{'test_index'} = '1|Element top
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->A chapter
 section_children:
  1|A chapter
  2|Index
  3|centerchap
  4|chapter end
2|A chapter
 associated_anchor_command: name
 associated_node: name
 section_directions:
  next->Index
  up->Element top
 toplevel_directions:
  next->Index
  prev->Element top
  up->Element top
3|Index
 associated_anchor_command: name1 looooooooooooooooooooooooooooooooooooooooooooooooooooooooong
 associated_node: name1 looooooooooooooooooooooooooooooooooooooooooooooooooooooooong
 section_directions:
  next->centerchap
  prev->A chapter
  up->Element top
 toplevel_directions:
  next->centerchap
  prev->A chapter
  up->Element top
 section_children:
  1|appendixsec
4|appendixsec
 section_directions:
  up->Index
 section_children:
  1|appendixsubsec
5|appendixsubsec
 section_directions:
  up->appendixsec
 section_children:
  1|appendixsubsubsec
6|appendixsubsubsec
 section_directions:
  up->appendixsubsec
7|centerchap
 section_directions:
  next->chapter end
  prev->Index
  up->Element top
 toplevel_directions:
  next->chapter end
  prev->Index
  up->Element top
8|chapter end
 section_directions:
  prev->centerchap
  up->Element top
 toplevel_directions:
  prev->centerchap
  up->Element top
';

$result_sectioning_root{'test_index'} = 'level: -1
list:
 1|Element top
';

$result_headings_list{'test_index'} = '1|chapheading
';

$result_indices_sort_strings{'test_index'} = 'cp:
 ¡
 "
 @
 in Top
 index entry in appendix before para
 index entry looooooooooooooooooooooooooooooooooooooooooooooooooooooooong
 index in chapter end
fn:
 a fun
 after lines.
 after more than 100 lines
 function index entry
 i
 index entry between indices
 itemx fun
 machin
 other function
 second fun
';


$result_converted{'info'}->{'test_index'} = Encode::encode('utf-8', 'This is , produced from .


File: ,  Node: Top,  Next: name,  Up: (dir)

Element top
***********

*Note a counting anchor::.

   before menu.

 -- fset: I a g
 -- truc: machin bidule chose

_a fun_
     Var text

_second fun_
_itemx fun_

* Menu:

* name::
* name1 looooooooooooooooooooooooooooooooooooooooooooooooooooooooong::


File: ,  Node: name,  Next: name1 looooooooooooooooooooooooooooooooooooooooooooooooooooooooong,  Prev: Top,  Up: Top

1 A chapter
***********

A paragraph end paragraph

   a

   a

   a

   a

   a

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b

   b


File: ,  Node: name1 looooooooooooooooooooooooooooooooooooooooooooooooooooooooong,  Prev: name,  Up: Top

Appendix A Index
****************

Para.

   Concept index

 [index ]
* Menu:

* ¡:                                     Top.                   (line 8)
* ":                                     Top.                   (line 8)
* @:                                     Top.                   (line 8)
* in Top:                                Top.                   (line 8)
* index entry in appendix before para:   name1 looooooooooooooooooooooooooooooooooooooooooooooooooooooooong.
                                                                (line 6)
* index entry looooooooooooooooooooooooooooooooooooooooooooooooooooooooong: name.
                                                                (line 6)
* index in chapter end:                  name1 looooooooooooooooooooooooooooooooooooooooooooooooooooooooong.
                                                                (line 4)

   Functions index

 [index ]
* Menu:

* a fun:                                 Top.                 (line  13)
* after lines.:                          name.                (line  18)
* after more than 100 lines:             name.                (line 167)
* function index entry:                  name.                (line   6)
* I:                                     Top.                 (line  10)
* index entry between indices:           name1 looooooooooooooooooooooooooooooooooooooooooooooooooooooooong.
                                                              (line  24)
* itemx fun:                             Top.                 (line  17)
* machin:                                Top.                 (line  11)
* other function:                        name.                (line   6)
* second fun:                            Top.                 (line  16)

A.1 appendixsec
===============

A.1.1 appendixsubsec
--------------------

A.1.1.1 appendixsubsubsec
.........................

chapheading
***********

centerchap
**********

B chapter end
*************


Tag Table:
Node: Top27
Node: name330
Node: name1 looooooooooooooooooooooooooooooooooooooooooooooooooooooooong982
Ref: Index: cp1150
Ref: Index: fn2004
Ref: appendixsec2865
Ref: appendixsubsec2898
Ref: appendixsubsubsec2941
Ref: centerchap3019
Ref: chapter end3042
Ref: a counting anchor3071

End Tag Table


Local Variables:
coding: utf-8
End:
');

$result_converted_sort_strings{'info'}->{'test_index'} = 'cp:
 ¡
 "
 @
 in Top
 index entry in appendix before para
 index entry looooooooooooooooooooooooooooooooooooooooooooooooooooooooong
 index in chapter end
fn:
 a fun
 after lines.
 after more than 100 lines
 function index entry
 i
 index entry between indices
 itemx fun
 machin
 other function
 second fun
';

1;
