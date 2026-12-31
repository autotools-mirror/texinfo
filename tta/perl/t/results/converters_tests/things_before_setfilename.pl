use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'things_before_setfilename'} = '*document_root C5
 *before_node_section C2
  *before_beginning C27
   {raw:\\input texinfo\\n}
   {empty_line:\\n}
   *normal_command@anchor C1 things_before_setfilename.texi:l3
   |target_identifier:{An-anchor}
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:An anchor}
     {ignorable_delimiter:}}
   {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *paragraph C3
    {normal_text:Ref to the anchor:\\n}
    *normal_command@ref C1 things_before_setfilename.texi:l6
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
    *normal_command@ref C1 things_before_setfilename.texi:l9
     *argument C3
     |node_content:A{1|1}
     |normalized_target:{Anchor-in-footnote}
      {ignorable_delimiter:{}
      {normal_text:Anchor in footnote}
      {ignorable_delimiter:}}
    {normal_text:.\\n}
   {empty_line:\\n}
   *paragraph C2
    *normal_command@footnote C1 things_before_setfilename.texi:l11
    |global_command_number:{1}
     *argument C8
      {ignorable_delimiter:{}
      *paragraph C1
       {normal_text:In footnote.\\n}
      {empty_line:\\n}
      *normal_command@anchor C1 things_before_setfilename.texi:l13
      |target_identifier:{Anchor-in-footnote}
       *argument C3
        {ignorable_delimiter:{}
        {normal_text:Anchor in footnote}
        {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
      {empty_line:\\n}
      *paragraph C3
       {normal_text:Ref to main text anchor\\n}
       *normal_command@ref C1 things_before_setfilename.texi:l16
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
   *normal_command@float C3 things_before_setfilename.texi:l19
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
    *normal_command@end C1 things_before_setfilename.texi:l21
    |text_arg:{float}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:float}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *paragraph C3
    {normal_text:Ref to float\\n}
    *normal_command@ref C1 things_before_setfilename.texi:l24
     *argument C3
     |node_content:A{1|1}
     |normalized_target:{float-anchor}
      {ignorable_delimiter:{}
      {normal_text:float anchor}
      {ignorable_delimiter:}}
    {normal_text:.\\n}
   {empty_line:\\n}
   *normal_command@float C6 things_before_setfilename.texi:l26
   |float_number:{1}
   |float_type:{Text}
   |global_command_number:{2}
   |target_identifier:{ta}
    *arguments_line C2
     *argument C2
      {ignorable_leading_space: }
      {normal_text:Text}
     *argument C4
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {normal_text:ta}
      {ignorable_leading_space:\\n}
    *paragraph C1
     {normal_text:In float\\n}
    {empty_line:\\n}
    *normal_command@caption C1 things_before_setfilename.texi:l29
     *argument C3
      {ignorable_delimiter:{}
      *paragraph C1
       {normal_text:ta caption}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
    *normal_command@end C1 things_before_setfilename.texi:l30
    |text_arg:{float}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:float}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@contents C1 things_before_setfilename.texi:l32
   |global_command_number:{1}
    *argument C1
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@menu C3 things_before_setfilename.texi:l34
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *menu_entry C4 things_before_setfilename.texi:l35
     {normal_text:* }
     *menu_entry_node C1
     |node_content:A{0|0}
     |normalized_target:{An-anchor}
      {normal_text:An anchor}
     {normal_text:::                }
     *menu_entry_description C1
      *preformatted C1
       {normal_text:menu entry pointing to the anchor.\\n}
    *normal_command@end C1 things_before_setfilename.texi:l36
    |text_arg:{menu}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:menu}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *index_entry_command@cindex C1 things_before_setfilename.texi:l38
   |index_entry:I{cp,1}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:index entry}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@printindex C1 things_before_setfilename.texi:l40
   |global_command_number:{1}
   |misc_args:A{cp}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:cp}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@listoffloats C1 things_before_setfilename.texi:l42
   |float_type:{Text}
   |global_command_number:{1}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:Text}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *preamble C2
   *normal_command@setfilename C1 things_before_setfilename.texi:l44
   |text_arg:{things_before_setfilename.info}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:things_before_setfilename.info}
     {ignorable_leading_space: \\n}
   {empty_line:\\n}
 *normal_command@node C1 things_before_setfilename.texi:l46 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C2 things_before_setfilename.texi:l47 {top section}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:top section}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 things_before_setfilename.texi:l49 {chap}
 |node_number:{2}
 |target_identifier:{chap}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chap}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C6 things_before_setfilename.texi:l50 {Chapter}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Chapter}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:Ref to anchor\\n}
   *normal_command@ref C1 things_before_setfilename.texi:l53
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
   *normal_command@ref C1 things_before_setfilename.texi:l56
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{Anchor-in-footnote}
     {ignorable_delimiter:{}
     {normal_text:Anchor in footnote}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
';


$result_texis{'things_before_setfilename'} = '\\input texinfo

@anchor{An anchor}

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

@float Text, ta
In float

@caption{ta caption}
@end float

@contents

@menu
* An anchor::                menu entry pointing to the anchor.
@end menu

@cindex index entry

@printindex cp

@listoffloats Text

@setfilename things_before_setfilename.info 

@node Top
@top top section

@node chap
@chapter Chapter

Ref to anchor
@ref{An anchor}

Ref to footnote anchor
@ref{Anchor in footnote}

';


$result_texts{'things_before_setfilename'} = '
top section
***********

1 Chapter
*********

Ref to anchor
An anchor

Ref to footnote anchor
Anchor in footnote

';

$result_errors{'things_before_setfilename'} = '* W things_before_setfilename.texi:l38|entry for index `cp\' outside of any node
 warning: entry for index `cp\' outside of any node

* W things_before_setfilename.texi:l40|printindex before document beginning: @printindex cp
 warning: printindex before document beginning: @printindex cp

';

$result_floats{'things_before_setfilename'} = ': 1
 F1: {float-anchor}
Text: 1
 F1: {ta}
  C: ta caption
';

$result_nodes_list{'things_before_setfilename'} = '1|Top
 associated_section: top section
 associated_title_command: top section
 node_directions:
  next->chap
2|chap
 associated_section: 1 Chapter
 associated_title_command: 1 Chapter
 node_directions:
  prev->Top
  up->Top
';

$result_sections_list{'things_before_setfilename'} = '1|top section
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->Chapter
 section_children:
  1|Chapter
2|Chapter
 associated_anchor_command: chap
 associated_node: chap
 section_directions:
  up->top section
 toplevel_directions:
  prev->top section
  up->top section
';

$result_sectioning_root{'things_before_setfilename'} = 'level: -1
list:
 1|top section
';

$result_headings_list{'things_before_setfilename'} = '';

$result_indices_sort_strings{'things_before_setfilename'} = 'cp:
 index entry
';


$result_converted{'plaintext'}->{'things_before_setfilename'} = 'top section
***********

1 Chapter
*********

Ref to anchor An anchor

   Ref to footnote anchor Anchor in footnote

';

$result_converted_sort_strings{'plaintext'}->{'things_before_setfilename'} = 'cp:
 index entry
';


$result_converted{'html'}->{'things_before_setfilename'} = '<!DOCTYPE html>
<html>
<!-- Created by texinfo, https://www.gnu.org/software/texinfo/ -->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>top section</title>

<meta name="description" content="top section">
<meta name="keywords" content="top section">
<meta name="resource-type" content="document">
<meta name="distribution" content="global">
<meta name="viewport" content="width=device-width,initial-scale=1">

<link href="#Top" rel="start" title="Top">
<link href="#Top" rel="index" title="Top">
<link href="#SEC_Contents" rel="contents" title="Table of Contents">
<style type="text/css">
a.copiable-link {visibility: hidden; text-decoration: none; line-height: 0em}
span:hover a.copiable-link {visibility: visible}
ul.toc-numbered-mark {list-style: none}
</style>


</head>

<body>

<div class="top-level-extent" id="Top">
<p class="nav-panel">
<span class="nav-button"><span class="nav-label">Next: </span><span class="nav-link"><a href="#chap" accesskey="n" rel="next">Chapter</a></span></span><span class="nav-button"> &nbsp; </span><span class="nav-button">[<a href="#SEC_Contents" title="Table of contents" rel="contents">Contents</a>]</span><span class="nav-button">[<a href="#Top" title="Index" rel="index">Index</a>]</span></p>
<h1 class="top" id="top-section"><span>top section<a class="copiable-link" href="#top-section"> &para;</a></span></h1>

<div class="region-contents" id="SEC_Contents">
<h2 class="contents-heading">Table of Contents</h2>

<div class="contents">

<ul class="toc-numbered-mark">
  <li><a id="toc-Chapter" href="#chap">1 Chapter</a></li>
</ul>
</div>
</div>
<hr>
<div class="chapter-level-extent" id="chap">
<p class="nav-panel">
<span class="nav-button"><span class="nav-label">Previous: </span><span class="nav-link"><a href="#Top" accesskey="p" rel="prev">top section</a></span></span>, <span class="nav-button"><span class="nav-label">Up: </span><span class="nav-link"><a href="#Top" accesskey="u" rel="up">top section</a></span></span><span class="nav-button"> &nbsp; </span><span class="nav-button">[<a href="#SEC_Contents" title="Table of contents" rel="contents">Contents</a>]</span><span class="nav-button">[<a href="#Top" title="Index" rel="index">Index</a>]</span></p>
<h2 class="chapter" id="Chapter"><span>1 Chapter<a class="copiable-link" href="#Chapter"> &para;</a></span></h2>

<p>Ref to anchor
<a class="ref" href="#An-anchor">An anchor</a>
</p>
<p>Ref to footnote anchor
<a class="ref" href="#Anchor-in-footnote">Anchor in footnote</a>
</p>
</div>
</div>



</body>
</html>
';

$result_converted_sort_strings{'html'}->{'things_before_setfilename'} = 'cp:
 index entry
';


$result_converted{'xml'}->{'things_before_setfilename'} = '<preamblebeforebeginning>\\input texinfo

<anchor identifier="An-anchor">An anchor</anchor>

<para>Ref to the anchor:
<ref label="An-anchor"><xrefnodename>An anchor</xrefnodename></ref>
</para>
<para>Ref to the anchor in footnote:
<ref label="Anchor-in-footnote"><xrefnodename>Anchor in footnote</xrefnodename></ref>.
</para>
<para><footnote><para>In footnote.
</para>
<anchor identifier="Anchor-in-footnote">Anchor in footnote</anchor>

<para>Ref to main text anchor
<ref label="An-anchor"><xrefnodename>An anchor</xrefnodename></ref>
</para></footnote>
</para>
<float identifier="float-anchor" type="" number="1" endspaces=" "><floattype> </floattype><floatname> float anchor</floatname>
<para>In float
</para></float>

<para>Ref to float
<ref label="float-anchor"><xrefnodename>float anchor</xrefnodename></ref>.
</para>
<float identifier="ta" type="Text" number="1" endspaces=" "><floattype> Text</floattype><floatname> ta</floatname>
<para>In float
</para>
<caption><para>ta caption</para></caption>
</float>

<contents></contents>

<menu endspaces=" ">
<menuentry>* <menunode>An anchor</menunode>::                <menudescription><pre xml:space="preserve">menu entry pointing to the anchor.
</pre></menudescription></menuentry></menu>

<cindex index="cp"> <indexterm index="cp" number="1">index entry</indexterm></cindex>

<printindex value="cp" line=" cp"></printindex>

<listoffloats type="Text"> Text</listoffloats>

</preamblebeforebeginning><setfilename file="things_before_setfilename.info"> things_before_setfilename.info </setfilename>

<node identifier="Top"><nodename> Top</nodename><nodenext automatic="on"> chap</nodenext></node>
<top><sectiontitle> top section</sectiontitle>

</top>
<node identifier="chap"><nodename> chap</nodename><nodeprev automatic="on"> Top</nodeprev><nodeup automatic="on"> Top</nodeup></node>
<chapter><sectiontitle> Chapter</sectiontitle>

<para>Ref to anchor
<ref label="An-anchor"><xrefnodename>An anchor</xrefnodename></ref>
</para>
<para>Ref to footnote anchor
<ref label="Anchor-in-footnote"><xrefnodename>Anchor in footnote</xrefnodename></ref>
</para>
</chapter>
';


$result_converted{'docbook'}->{'things_before_setfilename'} = '<chapter label="1" id="chap">
<title>Chapter</title>

<para>Ref to anchor
<link linkend="An-anchor">An anchor</link>
</para>
<para>Ref to footnote anchor
<link linkend="Anchor-in-footnote">Anchor in footnote</link>
</para>
</chapter>
';


$result_converted{'latex_text'}->{'things_before_setfilename'} = '
\\begin{document}
\\tableofcontents\\newpage
\\label{anchor:Top}%
\\Texinfochapter{{Chapter}}
\\label{anchor:chap}%

Ref to anchor
\\hyperref[anchor:An-anchor]{[An anchor], page~\\pageref*{anchor:An-anchor}}

Ref to footnote anchor
\\hyperref[anchor:Anchor-in-footnote]{[Anchor in footnote], page~\\pageref*{anchor:Anchor-in-footnote}}

';


$result_converted{'info'}->{'things_before_setfilename'} = Encode::encode('utf-8', 'This is things_before_setfilename.info, produced from
things_before_setfilename.texi.


File: things_before_setfilename.info,  Node: Top,  Next: chap,  Up: (dir)

top section
***********

* Menu:

* chap::


File: things_before_setfilename.info,  Node: chap,  Prev: Top,  Up: Top

1 Chapter
*********

Ref to anchor *note An anchor::

   Ref to footnote anchor *note Anchor in footnote::


Tag Table:
Node: Top87
Node: chap208

End Tag Table


Local Variables:
coding: utf-8
End:
');

$result_converted_sort_strings{'info'}->{'things_before_setfilename'} = 'cp:
 index entry
';

1;
