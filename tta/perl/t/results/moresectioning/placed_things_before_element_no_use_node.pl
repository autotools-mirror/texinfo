use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'placed_things_before_element_no_use_node'} = '*document_root C2
 *before_node_section C18
  *preamble
  *normal_command@anchor C1 l1
  |target_identifier:{An-anchor}
   *argument C3
    {ignorable_delimiter:{}
    {normal_text:An anchor}
    {ignorable_delimiter:}}
  {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:Ref to the anchor:\\n}
   *normal_command@ref C1 l4
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{An-anchor}
     {ignorable_delimiter:{}
     {normal_text:An anchor}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:Ref to the anchor in footnote:\\n}
   *normal_command@ref C1 l7
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{Anchor-in-footnote}
     {ignorable_delimiter:{}
     {normal_text:Anchor in footnote}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@footnote C1 l9
   |global_command_number:{1}
    *argument C8
     {ignorable_delimiter:{}
     *paragraph C1
      {normal_text:In footnote.\\n}
     {empty_line:\\n}
     *normal_command@anchor C1 l11
     |target_identifier:{Anchor-in-footnote}
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:Anchor in footnote}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
     {empty_line:\\n}
     *paragraph C3
      {normal_text:Ref to main text anchor\\n}
      *normal_command@ref C1 l14
       *argument C3
       |node_content:A{1|1}
       |normalized_target:{An-anchor}
        {ignorable_delimiter:{}
        {normal_text:An anchor}
        {ignorable_delimiter:}}
      {normal_text:\\n}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *normal_command@float C3 l17
  |float_number:{1}
  |float_type:{}
  |global_command_number:{1}
  |target_identifier:{float-anchor}
   *arguments_line C2
    *argument C1
     {ignorable_leading_space: }
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:float anchor}
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:In float\\n}
   *normal_command@end C1 l19
   |text_arg:{float}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:float}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:Ref to float\\n}
   *normal_command@ref C1 l22
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{float-anchor}
     {ignorable_delimiter:{}
     {normal_text:float anchor}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *normal_command@menu C3 l24
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l25
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{An-anchor}
     {normal_text:An anchor}
    {normal_text:::                }
    *menu_entry_description C1
     *preformatted C1
      {normal_text:menu entry pointing to the anchor.\\n}
   *normal_command@end C1 l26
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *index_entry_command@cindex C1 l28
  |index_entry:I{cp,1}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:index entry}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@section C5 l30 {section}
 |section_heading_number:{1}
 |section_level:{2}
 |section_number:{1}
 |target_identifier:{section}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:section}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:Ref to anchor\\n}
   *normal_command@ref C1 l33
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{An-anchor}
     {ignorable_delimiter:{}
     {normal_text:An anchor}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:Ref to footnote anchor\\n}
   *normal_command@ref C1 l36
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{Anchor-in-footnote}
     {ignorable_delimiter:{}
     {normal_text:Anchor in footnote}
     {ignorable_delimiter:}}
   {normal_text:\\n}
';


$result_texis{'placed_things_before_element_no_use_node'} = '@anchor{An anchor}

Ref to the anchor:
@ref{An anchor}

Ref to the anchor in footnote:
@ref{Anchor in footnote}.

@footnote{In footnote.

@anchor{Anchor in footnote}

Ref to main text anchor
@ref{An anchor}
}

@float , float anchor
In float
@end float

Ref to float
@ref{float anchor}.

@menu
* An anchor::                menu entry pointing to the anchor.
@end menu

@cindex index entry

@section section

Ref to anchor
@ref{An anchor}

Ref to footnote anchor
@ref{Anchor in footnote}
';


$result_texts{'placed_things_before_element_no_use_node'} = '
Ref to the anchor:
An anchor

Ref to the anchor in footnote:
Anchor in footnote.



float anchor
In float

Ref to float
float anchor.

* An anchor::                menu entry pointing to the anchor.


1 section
=========

Ref to anchor
An anchor

Ref to footnote anchor
Anchor in footnote
';

$result_errors{'placed_things_before_element_no_use_node'} = '* W l28|entry for index `cp\' outside of any node
 warning: entry for index `cp\' outside of any node

';

$result_floats{'placed_things_before_element_no_use_node'} = ': 1
 F1: {float-anchor}
';

$result_nodes_list{'placed_things_before_element_no_use_node'} = '';

$result_sections_list{'placed_things_before_element_no_use_node'} = '1|section
';

$result_sectioning_root{'placed_things_before_element_no_use_node'} = 'level: 1
list:
 1|section
';

$result_headings_list{'placed_things_before_element_no_use_node'} = '';

$result_indices_sort_strings{'placed_things_before_element_no_use_node'} = 'cp:
 index entry
';


$result_converted{'info'}->{'placed_things_before_element_no_use_node'} = Encode::encode('utf-8', 'This is , produced from .

Ref to the anchor: *note An anchor::

   Ref to the anchor in footnote: *note Anchor in footnote::.

   (1)

In float

1
   Ref to float *note 1: float anchor.

* Menu:

* An anchor::                menu entry pointing to the anchor.

1 section
=========

Ref to anchor *note An anchor::

   Ref to footnote anchor *note Anchor in footnote::

   ---------- Footnotes ----------

   (1) In footnote.

   Ref to main text anchor *note An anchor::


Tag Table:
Ref: An anchor27
Ref: float anchor136
Ref: section262
Ref: Anchor in footnote427

End Tag Table


Local Variables:
coding: utf-8
End:
');

$result_converted_sort_strings{'info'}->{'placed_things_before_element_no_use_node'} = 'cp:
 index entry
';

$result_converted_errors{'info'}->{'placed_things_before_element_no_use_node'} = '* W |document without nodes
 warning: document without nodes

* W l1|@anchor outside of any node
 warning: @anchor outside of any node

* W l9|@footnote outside of any node
 warning: @footnote outside of any node

* W l17|@float outside of any node
 warning: @float outside of any node

* W l30|@section outside of any node
 warning: @section outside of any node

* W l11|@anchor outside of any node
 warning: @anchor outside of any node

';


$result_converted{'html'}->{'placed_things_before_element_no_use_node'} = '<!DOCTYPE html>
<html>
<!-- Created by texinfo, https://www.gnu.org/software/texinfo/ -->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>Untitled Document</title>

<meta name="description" content="Untitled Document">
<meta name="keywords" content="Untitled Document">
<meta name="resource-type" content="document">
<meta name="distribution" content="global">
<meta name="viewport" content="width=device-width,initial-scale=1">

<link href="#section" rel="start" title="1 section">
<style type="text/css">
a.copiable-link {visibility: hidden; text-decoration: none; line-height: 0em}
span:hover a.copiable-link {visibility: visible}
td.menu-entry-description {vertical-align: top; padding-left: 1em}
td.menu-entry-destination {vertical-align: top}
</style>


</head>

<body>
<a class="anchor" id="An-anchor"></a>
<p>Ref to the anchor:
<a class="ref" href="#An-anchor">An anchor</a>
</p>
<p>Ref to the anchor in footnote:
<a class="ref" href="#Anchor-in-footnote">Anchor in footnote</a>.
</p>
<p><a class="footnote" id="DOCF1" href="#FOOT1"><sup>1</sup></a>
</p>
<div class="float" id="float-anchor">
<p>In float
</p><div class="type-number-float"><p><strong class="strong">1</strong></p></div></div>
<p>Ref to float
<a class="ref" href="#float-anchor">1</a>.
</p>
<table class="menu">
<tr><td class="menu-entry-destination">&bull; <a href="#An-anchor" accesskey="1">An anchor</a>:</td><td class="menu-entry-description">menu entry pointing to the anchor.
</td></tr>
</table>

<a class="index-entry-id" id="index-index-entry"></a>

<div class="section-level-extent" id="section">
<h3 class="section"><span>1 section<a class="copiable-link" href="#section"> &para;</a></span></h3>

<p>Ref to anchor
<a class="ref" href="#An-anchor">An anchor</a>
</p>
<p>Ref to footnote anchor
<a class="ref" href="#Anchor-in-footnote">Anchor in footnote</a>
</p><div class="footnotes-segment">
<hr>
<h4 class="footnotes-heading">Footnotes</h4>

<h5 class="footnote-body-heading"><a id="FOOT1" href="#DOCF1">(1)</a></h5>
<p>In footnote.
</p>
<a class="anchor" id="Anchor-in-footnote"></a>
<p>Ref to main text anchor
<a class="ref" href="#An-anchor">An anchor</a>
</p>
</div>
</div>



</body>
</html>
';

$result_converted_sort_strings{'html'}->{'placed_things_before_element_no_use_node'} = 'cp:
 index entry
';

$result_converted_errors{'html'}->{'placed_things_before_element_no_use_node'} = '* W |must specify a title with a title command or @top
 warning: must specify a title with a title command or @top

';

1;
