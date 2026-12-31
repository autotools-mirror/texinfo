use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'index_special_region_no_insertcopying_titlepage_no_nodes'} = '*document_root C7
 *before_node_section C2
  *before_beginning C2
   {raw:\\input texinfo @c -*-texinfo-*-\\n}
   {empty_line:\\n}
  *preamble C4
   *normal_command@copying C14 index_special_region_no_insertcopying.texi:l3
    *arguments_line C1
     *line_arg C1
      {ignorable_leading_space: \\n}
    {empty_line:\\n}
    *index_entry_command@cindex C1 index_special_region_no_insertcopying.texi:l5
    |element_region:{copying}
    |index_entry:I{cp,1}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:Copying this document}
      {ignorable_space_after:\\n}
    *normal_command@anchor C1 index_special_region_no_insertcopying.texi:l6
    |target_identifier:{Copying-information}
     *brace_arg C3
     |element_region:{copying}
      {ignorable_delimiter:{}
      {normal_text:Copying information}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
    {empty_line:\\n}
    *paragraph C4
     {normal_text:This is a test manual, trivially and explicitly in the public\\n}
     {normal_text:domain}
     *normal_command@footnote C1 index_special_region_no_insertcopying.texi:l9
     |global_command_number:{1}
      *brace_arg C7
       {ignorable_delimiter:{}
       *normal_command@anchor C1 index_special_region_no_insertcopying.texi:l9
       |target_identifier:{Public-domain-reference}
        *brace_arg C3
        |element_region:{copying}
         {ignorable_delimiter:{}
         {normal_text:Public domain reference}
         {ignorable_delimiter:}}
       {ignorable_leading_space: }
       *paragraph C2
        {normal_text:The public\\n}
        {normal_text:domain is something you should allready know\\n}
       {empty_line:\\n}
       *index_entry_command@cindex C1 index_special_region_no_insertcopying.texi:l12
       |element_region:{copying}
       |index_entry:I{cp,2}
        *line_arg C3
         {ignorable_leading_space: }
         {normal_text:Public domain}
         {ignorable_space_after:\\n}
       {ignorable_delimiter:}}
     {normal_text:.\\n}
    {empty_line:\\n}
    *normal_command@printindex C1 index_special_region_no_insertcopying.texi:l15
    |global_command_number:{1}
    |misc_args:A{cp}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:cp}
      {ignorable_space_after:\\n}
    {empty_line:\\n}
    *normal_command@printindex C1 index_special_region_no_insertcopying.texi:l17
    |global_command_number:{2}
    |misc_args:A{cp}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:cp}
      {ignorable_space_after:\\n}
    *normal_command@printindex C1 index_special_region_no_insertcopying.texi:l18
    |global_command_number:{3}
    |misc_args:A{fn}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:fn}
      {ignorable_space_after:\\n}
    {empty_line:\\n}
    *normal_command@end C1 index_special_region_no_insertcopying.texi:l20
    |text_arg:{copying}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:copying}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@titlepage C10 index_special_region_no_insertcopying.texi:l22
    *arguments_line C1
     *line_arg C1
      {ignorable_leading_space:\\n}
    {empty_line:\\n}
    *index_entry_command@cindex C1 index_special_region_no_insertcopying.texi:l24
    |element_region:{titlepage}
    |index_entry:I{cp,3}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:Titlepage index}
      {ignorable_space_after:\\n}
    *normal_command@anchor C1 index_special_region_no_insertcopying.texi:l25
    |target_identifier:{Titlepage-anchor}
     *brace_arg C3
     |element_region:{titlepage}
      {ignorable_delimiter:{}
      {normal_text:Titlepage anchor}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
    {empty_line:\\n}
    *paragraph C3
     {normal_text:This is the titlepage}
     *normal_command@footnote C1 index_special_region_no_insertcopying.texi:l27
     |global_command_number:{2}
      *brace_arg C7
       {ignorable_delimiter:{}
       *normal_command@anchor C1 index_special_region_no_insertcopying.texi:l27
       |target_identifier:{Titlepage-footnote-anchor}
        *brace_arg C3
        |element_region:{titlepage}
         {ignorable_delimiter:{}
         {normal_text:Titlepage footnote anchor}
         {ignorable_delimiter:}}
       {ignorable_leading_space:\\n}
       *paragraph C1
        {normal_text:This is a fine document.\\n}
       {empty_line:\\n}
       *index_entry_command@cindex C1 index_special_region_no_insertcopying.texi:l30
       |element_region:{titlepage}
       |index_entry:I{cp,4}
        *line_arg C3
         {ignorable_leading_space: }
         {normal_text:Titlepage footnote}
         {ignorable_space_after:\\n}
       {ignorable_delimiter:}}
     {normal_text:\\n}
    {empty_line:\\n}
    *normal_command@insertcopying C1 index_special_region_no_insertcopying.texi:l33
    |global_command_number:{1}
     *line_following_arg C1
      {ignorable_leading_space:\\n}
    *normal_command@end C1 index_special_region_no_insertcopying.texi:l34
    |text_arg:{titlepage}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:titlepage}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
 *normal_command@node C1 index_special_region_no_insertcopying.texi:l36 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
 *normal_command@top C1 index_special_region_no_insertcopying.texi:l37 {Top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
 *normal_command@chapter C15 index_special_region_no_insertcopying.texi:l38 {Chapter}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
 |target_identifier:{Chapter}
  *arguments_line C1
   *line_arg C4
    {ignorable_leading_space: }
    {normal_text:Chapter}
    {ignorable_space_after:  }
    *normal_command@c C1
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:note this chapter is not associated to a node}
      {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@c C1
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:@insertcopying}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C6
   {normal_text:This test demonstrates }
   *normal_command@@
   {normal_text:anchor and indices in }
   *normal_command@@
   {normal_text:copying\\n}
   {normal_text:and titlepage, and various wrong index entries.\\n}
  {empty_line:\\n}
  *index_entry_command@findex C1 index_special_region_no_insertcopying.texi:l45
  |element_node:{Top}
  |index_entry:I{fn,1}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:findex entry}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *index_entry_command@cindex C1 index_special_region_no_insertcopying.texi:l47
   *line_arg C1
    {ignorable_leading_space:\\n}
  *normal_command@deffn C4 index_special_region_no_insertcopying.texi:l48
   *arguments_line C1 index_special_region_no_insertcopying.texi:l48
   |def_command:{deffn}
   |original_def_cmdname:{deffn}
    *line_arg C4
     *def_category C1
      *bracketed_arg C1 index_special_region_no_insertcopying.texi:l48
       {normal_text:truc}
     {spaces: }
     *def_name C1
      *bracketed_arg C1 index_special_region_no_insertcopying.texi:l48
       {ignorable_leading_space: }
     {ignorable_space_after:\\n}
   *normal_command@deffnx C1 index_special_region_no_insertcopying.texi:l49
   |def_command:{deffn}
   |original_def_cmdname:{deffnx}
    *line_arg C2
     *def_category C1
      *bracketed_arg C1 index_special_region_no_insertcopying.texi:l49
       {normal_text:truc}
     {ignorable_space_after:\\n}
   *normal_command@deffnx C1 index_special_region_no_insertcopying.texi:l50
   |def_command:{deffn}
   |original_def_cmdname:{deffnx}
    *line_arg C4
     *def_category C1
      *bracketed_arg index_special_region_no_insertcopying.texi:l50
     {spaces: }
     *def_name C1
      *bracketed_arg index_special_region_no_insertcopying.texi:l50
     {ignorable_space_after:\\n}
   *normal_command@end C1 index_special_region_no_insertcopying.texi:l51
   |text_arg:{deffn}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:deffn}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@ftable C4 index_special_region_no_insertcopying.texi:l53
   *arguments_line C1
    *line_arg C1
     {ignorable_leading_space:\\n}
   *table_entry C1
    *table_term C1
     *normal_command@item C1 index_special_region_no_insertcopying.texi:l54
      *line_arg C1
       {ignorable_leading_space:\\n}
   *table_entry C1
    *table_term C1
     *normal_command@item C1 index_special_region_no_insertcopying.texi:l55
     |element_node:{Top}
     |index_entry:I{fn,2}
      *line_arg C3
       {ignorable_leading_space: }
       {normal_text:fun}
       {ignorable_space_after:\\n}
   *normal_command@end C1 index_special_region_no_insertcopying.texi:l56
   |text_arg:{ftable}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:ftable}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@menu C3 index_special_region_no_insertcopying.texi:l58
   *arguments_line C1
    *line_arg C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 index_special_region_no_insertcopying.texi:l59
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{Copying-and-indices}
     {normal_text:Copying and indices}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 index_special_region_no_insertcopying.texi:l60
   |text_arg:{menu}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 index_special_region_no_insertcopying.texi:l62 {Copying and indices}
 |node_number:{2}
 |target_identifier:{Copying-and-indices}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Copying and indices}
    {ignorable_space_after:\\n}
 *normal_command@appendix C15 index_special_region_no_insertcopying.texi:l63 {Copying and indices}
 |section_heading_number:{A}
 |section_level:{1}
 |section_number:{3}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Copying and indices}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:In the appendix, we print the indices and references.\\n}
  {empty_line:\\n}
  *index_entry_command@findex C1 index_special_region_no_insertcopying.texi:l67
  |element_node:{Copying-and-indices}
  |index_entry:I{fn,3}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:another fun}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *index_entry_command@cindex C1 index_special_region_no_insertcopying.texi:l69
  |element_node:{Copying-and-indices}
  |index_entry:I{cp,5}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Copying appendix}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C4
   *normal_command@ref C1 index_special_region_no_insertcopying.texi:l71
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{Copying-information}
     {ignorable_delimiter:{}
     {normal_text:Copying information}
     {ignorable_delimiter:}}
   {normal_text: for the copying information.\\n}
   *normal_command@ref C1 index_special_region_no_insertcopying.texi:l72
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{Public-domain-reference}
     {ignorable_delimiter:{}
     {normal_text:Public domain reference}
     {ignorable_delimiter:}}
   {normal_text: for reference on the licence.\\n}
  {empty_line:\\n}
  *paragraph C4
   *normal_command@ref C1 index_special_region_no_insertcopying.texi:l74
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{Titlepage-anchor}
     {ignorable_delimiter:{}
     {normal_text:Titlepage anchor}
     {ignorable_delimiter:}}
   {normal_text: for the titlepage.\\n}
   *normal_command@ref C1 index_special_region_no_insertcopying.texi:l75
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{Titlepage-footnote-anchor}
     {ignorable_delimiter:{}
     {normal_text:Titlepage footnote anchor}
     {ignorable_delimiter:}}
   {normal_text: for reference on the titlepage.\\n}
  {empty_line:\\n}
  *normal_command@c C1
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:@insertcopying}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@contents C1 index_special_region_no_insertcopying.texi:l79
  |global_command_number:{1}
   *line_following_arg C1
    {ignorable_leading_space:\\n}
 *normal_command@bye C1
  *line_following_arg C1
   {ignorable_leading_space:\\n}
';


$result_texis{'index_special_region_no_insertcopying_titlepage_no_nodes'} = '\\input texinfo @c -*-texinfo-*-

@copying 

@cindex Copying this document
@anchor{Copying information}

This is a test manual, trivially and explicitly in the public
domain@footnote{@anchor{Public domain reference} The public
domain is something you should allready know

@cindex Public domain
}.

@printindex cp

@printindex cp
@printindex fn

@end copying

@titlepage

@cindex Titlepage index
@anchor{Titlepage anchor}

This is the titlepage@footnote{@anchor{Titlepage footnote anchor}
This is a fine document.

@cindex Titlepage footnote
}

@insertcopying
@end titlepage

@node Top
@top Top
@chapter Chapter  @c note this chapter is not associated to a node

@c @insertcopying

This test demonstrates @@anchor and indices in @@copying
and titlepage, and various wrong index entries.

@findex findex entry

@cindex
@deffn{truc} { }
@deffnx{truc}
@deffnx{} {}
@end deffn

@ftable
@item
@item fun
@end ftable

@menu
* Copying and indices::
@end menu

@node Copying and indices
@appendix Copying and indices

In the appendix, we print the indices and references.

@findex another fun

@cindex Copying appendix

@ref{Copying information} for the copying information.
@ref{Public domain reference} for reference on the licence.

@ref{Titlepage anchor} for the titlepage.
@ref{Titlepage footnote anchor} for reference on the titlepage.

@c @insertcopying

@contents
@bye
';


$result_texts{'index_special_region_no_insertcopying_titlepage_no_nodes'} = '

Top
***
1 Chapter
*********


This test demonstrates @anchor and indices in @copying
and titlepage, and various wrong index entries.


truc: 
truc: 
: 


fun

* Copying and indices::

Appendix A Copying and indices
******************************

In the appendix, we print the indices and references.



Copying information for the copying information.
Public domain reference for reference on the licence.

Titlepage anchor for the titlepage.
Titlepage footnote anchor for reference on the titlepage.


';

$result_errors{'index_special_region_no_insertcopying_titlepage_no_nodes'} = '* W index_special_region_no_insertcopying.texi:l47|@cindex missing argument
 warning: @cindex missing argument

* W index_special_region_no_insertcopying.texi:l48|missing name for @deffn
 warning: missing name for @deffn

* W index_special_region_no_insertcopying.texi:l49|missing name for @deffnx
 warning: missing name for @deffnx

* W index_special_region_no_insertcopying.texi:l50|missing name for @deffnx
 warning: missing name for @deffnx

* E index_special_region_no_insertcopying.texi:l53|missing @ftable argument
 missing @ftable argument

* W index_special_region_no_insertcopying.texi:l54|@item missing argument
 warning: @item missing argument

';

$result_nodes_list{'index_special_region_no_insertcopying_titlepage_no_nodes'} = '1|Top
 associated_section: Top
 associated_title_command: Top
 menus:
  Copying and indices
 node_directions:
  next->Copying and indices
2|Copying and indices
 associated_section: A Copying and indices
 associated_title_command: A Copying and indices
 node_directions:
  prev->Top
  up->Top
';

$result_sections_list{'index_special_region_no_insertcopying_titlepage_no_nodes'} = '1|Top
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->Chapter
 section_children:
  1|Chapter
  2|Copying and indices
2|Chapter
 section_directions:
  next->Copying and indices
  up->Top
 toplevel_directions:
  next->Copying and indices
  prev->Top
  up->Top
3|Copying and indices
 associated_anchor_command: Copying and indices
 associated_node: Copying and indices
 section_directions:
  prev->Chapter
  up->Top
 toplevel_directions:
  prev->Chapter
  up->Top
';

$result_sectioning_root{'index_special_region_no_insertcopying_titlepage_no_nodes'} = 'level: -1
list:
 1|Top
';

$result_headings_list{'index_special_region_no_insertcopying_titlepage_no_nodes'} = '';

$result_indices_sort_strings{'index_special_region_no_insertcopying_titlepage_no_nodes'} = 'cp:
 Copying appendix
 Copying this document
 Public domain
 Titlepage footnote
 Titlepage index
fn:
 another fun
 findex entry
 fun
';

$result_converted_sort_strings{'file_info'}->{'index_special_region_no_insertcopying_titlepage_no_nodes'} = 'cp:
 Copying appendix
 Copying this document
 Public domain
 Titlepage footnote
 Titlepage index
fn:
 another fun
 findex entry
 fun
';

$result_converted_sort_strings{'file_html'}->{'index_special_region_no_insertcopying_titlepage_no_nodes'} = 'cp:
 Copying appendix
 Copying this document
 Public domain
 Titlepage footnote
 Titlepage index
fn:
 another fun
 findex entry
 fun
';

$result_converted_sort_strings{'file_plaintext'}->{'index_special_region_no_insertcopying_titlepage_no_nodes'} = 'cp:
 Copying appendix
 Copying this document
 Public domain
 Titlepage footnote
 Titlepage index
fn:
 another fun
 findex entry
 fun
';

1;
