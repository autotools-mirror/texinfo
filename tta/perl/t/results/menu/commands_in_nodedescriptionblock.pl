use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'commands_in_nodedescriptionblock'} = '*document_root C7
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
 *normal_command@top C6 l2 {test commands in nodedescriptionblock}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:test commands in nodedescriptionblock}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@menu C4 l4
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l5
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{node1}
     {normal_text:node1}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l6
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{node2}
     {normal_text:node2}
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
  {empty_line:\\n}
  *paragraph C4
   *normal_command@ref C1 l9
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{in-nodescription}
     {ignorable_delimiter:{}
     {normal_text:in nodescription}
     {ignorable_delimiter:}}
   {normal_text:, }
   *normal_command@ref C1 l9
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{f1}
     {ignorable_delimiter:{}
     {normal_text:f1}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
 *normal_command@node C1 l11 {node1}
 |node_number:{2}
 |target_identifier:{node1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:node1}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C4 l12 {chap1}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chap1}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@nodedescriptionblock C10 l14
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *normal_command@anchor C1 l15
   |target_identifier:{in-nodescription}
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:in nodescription}
     {ignorable_delimiter:}}
   {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *paragraph C8
    *normal_command@ref C1 l17
     *argument C3
     |node_content:A{1|1}
     |normalized_target:{node2}
      {ignorable_delimiter:{}
      {normal_text:node2}
      {ignorable_delimiter:}}
    {normal_text:. Footnote}
    *normal_command@footnote C1 l17
    |global_command_number:{1}
     *argument C3
      {ignorable_delimiter:{}
      *paragraph C1
       {normal_text:in footnote}
      {ignorable_delimiter:}}
    {normal_text:. Some text to see\\n}
    {normal_text:where the max column could be. }
    *normal_command@w C1 l18
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:in w}
      {ignorable_delimiter:}}
    {normal_text:.\\n}
    *index_entry_command@cindex C1 l19
    |element_node:{node1}
    |index_entry:I{cp,1}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:in nodedescriptionblock}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@float C6 l21
   |float_number:{1.1}
   |float_type:{tfloat}
   |global_command_number:{1}
   |target_identifier:{f1}
    *arguments_line C2
     *argument C2
      {ignorable_leading_space: }
      {normal_text:tfloat}
     *argument C4
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {normal_text:f1}
      {ignorable_leading_space:\\n}
    *normal_command@image C1 l22
    |input_encoding_name:{utf-8}
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:float_image}
      {ignorable_delimiter:}}
    {normal_text:\\n}
    *normal_command@caption C1 l23
     *argument C3
      {ignorable_delimiter:{}
      *paragraph C1
       {normal_text:Cap1}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
    *normal_command@end C1 l24
    |text_arg:{float}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:float}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   {empty_line:\\n}
   *normal_command@end C1 l27
   |text_arg:{nodedescriptionblock}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:nodedescriptionblock}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l29 {node2}
 |node_isindex:{1}
 |node_number:{3}
 |target_identifier:{node2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:node2}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C11 l30 {chap2}
 |section_heading_number:{2}
 |section_level:{1}
 |section_number:{3}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chap2}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C4
   *normal_command@ref C1 l32
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{in-nodescription}
     {ignorable_delimiter:{}
     {normal_text:in nodescription}
     {ignorable_delimiter:}}
   {normal_text:, }
   *normal_command@ref C1 l32
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{f1}
     {ignorable_delimiter:{}
     {normal_text:f1}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *normal_command@c C1
   *argument C3
    {ignorable_leading_space: }
    {raw:node1 again to test two nodescription expansions}
    {ignorable_leading_space:\\n}
  *normal_command@menu C3 l35
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l36
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{node1}
     {normal_text:node1}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 l37
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 l39
  |global_command_number:{1}
  |misc_args:A{cp}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:cp}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@listoffloats C1 l41
  |float_type:{tfloat}
  |global_command_number:{1}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:tfloat}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
';


$result_texis{'commands_in_nodedescriptionblock'} = '@node Top
@top test commands in nodedescriptionblock

@menu
* node1::
* node2::
@end menu

@ref{in nodescription}, @ref{f1}.

@node node1
@chapter chap1

@nodedescriptionblock
@anchor{in nodescription}

@ref{node2}. Footnote@footnote{in footnote}. Some text to see
where the max column could be. @w{in w}.
@cindex in nodedescriptionblock

@float tfloat, f1
@image{float_image}
@caption{Cap1}
@end float


@end nodedescriptionblock

@node node2
@chapter chap2

@ref{in nodescription}, @ref{f1}.

@c node1 again to test two nodescription expansions
@menu
* node1::
@end menu

@printindex cp

@listoffloats tfloat

';


$result_texts{'commands_in_nodedescriptionblock'} = 'test commands in nodedescriptionblock
*************************************

* node1::
* node2::

in nodescription, f1.

1 chap1
*******


2 chap2
*******

in nodescription, f1.

* node1::



';

$result_errors{'commands_in_nodedescriptionblock'} = '';

$result_floats{'commands_in_nodedescriptionblock'} = 'tfloat: 1
 F1.1: {f1}
  C: Cap1
';

$result_nodes_list{'commands_in_nodedescriptionblock'} = '1|Top
 associated_section: test commands in nodedescriptionblock
 associated_title_command: test commands in nodedescriptionblock
 menus:
  node1
  node2
 node_directions:
  next->node1
2|node1
 associated_section: 1 chap1
 associated_title_command: 1 chap1
 node_long_descriptions:
  @nodedescriptionblock l14
 node_directions:
  next->node2
  prev->Top
  up->Top
3|node2
 associated_section: 2 chap2
 associated_title_command: 2 chap2
 menus:
  node1
 node_directions:
  prev->node1
  up->Top
';

$result_sections_list{'commands_in_nodedescriptionblock'} = '1|test commands in nodedescriptionblock
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->chap1
 section_children:
  1|chap1
  2|chap2
2|chap1
 associated_anchor_command: node1
 associated_node: node1
 section_directions:
  next->chap2
  up->test commands in nodedescriptionblock
 toplevel_directions:
  next->chap2
  prev->test commands in nodedescriptionblock
  up->test commands in nodedescriptionblock
3|chap2
 associated_anchor_command: node2
 associated_node: node2
 section_directions:
  prev->chap1
  up->test commands in nodedescriptionblock
 toplevel_directions:
  prev->chap1
  up->test commands in nodedescriptionblock
';

$result_sectioning_root{'commands_in_nodedescriptionblock'} = 'level: -1
list:
 1|test commands in nodedescriptionblock
';

$result_headings_list{'commands_in_nodedescriptionblock'} = '';

$result_indices_sort_strings{'commands_in_nodedescriptionblock'} = 'cp:
 in nodedescriptionblock
';


$result_converted{'plaintext'}->{'commands_in_nodedescriptionblock'} = 'test commands in nodedescriptionblock
*************************************

* Menu:

* node1::
               node2.  Footnote(1).  Some text to see where the max column could be.
               in w.

[float_image]

               tfloat 1.1: Cap1


* node2::

in nodescription, tfloat 1.1: f1.

   ---------- Footnotes ----------

   (1) in footnote

1 chap1
*******

2 chap2
*******

in nodescription, tfloat 1.1: f1.

* Menu:

* node1::
               node2.  Footnote(1).  Some text to see where the max column could be.
               in w.

[float_image]

               tfloat 1.1: Cap1


* Menu:

* in nodedescriptionblock:               node2.                (line 34)

* Menu:

* tfloat 1.1: f1.                        Cap1

   ---------- Footnotes ----------

   (1) in footnote

';

$result_converted_sort_strings{'plaintext'}->{'commands_in_nodedescriptionblock'} = 'cp:
 in nodedescriptionblock
';

$result_converted_errors{'plaintext'}->{'commands_in_nodedescriptionblock'} = '* W l22|could not find @image file `float_image.txt\' nor alternate text
 warning: could not find @image file `float_image.txt\' nor alternate text

';


$result_converted{'html'}->{'commands_in_nodedescriptionblock'} = '<!DOCTYPE html>
<html>
<!-- Created by texinfo, https://www.gnu.org/software/texinfo/ -->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>test commands in nodedescriptionblock</title>

<meta name="description" content="test commands in nodedescriptionblock">
<meta name="keywords" content="test commands in nodedescriptionblock">
<meta name="resource-type" content="document">
<meta name="distribution" content="global">
<meta name="viewport" content="width=device-width,initial-scale=1">

<link href="#Top" rel="start" title="Top">
<link href="#node2" rel="index" title="node2">
<style type="text/css">
a.copiable-link {visibility: hidden; text-decoration: none; line-height: 0em}
a.summary-letter-printindex {text-decoration: none}
span:hover a.copiable-link {visibility: visible}
td.menu-entry-description {vertical-align: top; padding-left: 1em}
td.menu-entry-destination {vertical-align: top}
td.printindex-index-entry {vertical-align: top; padding-left: 1.5em}
td.printindex-index-section {vertical-align: top; padding-left: 1em}
th.index-letter-header-printindex {text-align: left}
</style>


</head>

<body>
<div class="top-level-extent" id="Top">
<p class="nav-panel">
<span class="nav-button"><span class="nav-label">Next: </span><span class="nav-link"><a href="#node1" accesskey="n" rel="next">chap1</a></span></span><span class="nav-button"> &nbsp; </span><span class="nav-button">[<a href="#node2" title="Index" rel="index">Index</a>]</span></p>
<h1 class="top" id="test-commands-in-nodedescriptionblock"><span>test commands in nodedescriptionblock<a class="copiable-link" href="#test-commands-in-nodedescriptionblock"> &para;</a></span></h1>

<table class="menu">
<tr><td class="menu-entry-destination">&bull; <a href="#node1" accesskey="1">node1</a>:</td><td class="menu-entry-description"><a class="anchor" id="in-nodescription"></a>
<a class="ref" href="#node2">chap2</a>. Footnote<a class="footnote" id="DOCF1" href="#FOOT1"><sup>1</sup></a>. Some text to see
where the max column could be. in&nbsp;w<!-- /@w -->.
<a class="index-entry-id" id="index-in-nodedescriptionblock"></a>

<div class="float" id="f1">
<img class="image" src="float_image.jpg" alt="float_image">
<div class="caption"><p><strong class="strong">tfloat 1.1: </strong>Cap1</p></div></div>

</td></tr>
<tr><td class="menu-entry-destination">&bull; <a href="#node2" rel="index" accesskey="2">node2</a>:</td><td class="menu-entry-description">
</td></tr>
</table>

<p><a class="ref" href="#in-nodescription">in nodescription</a>, <a class="ref" href="#f1">tfloat 1.1</a>.
</p>
<hr>
<div class="chapter-level-extent" id="node1">
<p class="nav-panel">
<span class="nav-button"><span class="nav-label">Next: </span><span class="nav-link"><a href="#node2" accesskey="n" rel="next">chap2</a></span></span>, <span class="nav-button"><span class="nav-label">Previous: </span><span class="nav-link"><a href="#Top" accesskey="p" rel="prev">test commands in nodedescriptionblock</a></span></span>, <span class="nav-button"><span class="nav-label">Up: </span><span class="nav-link"><a href="#Top" accesskey="u" rel="up">test commands in nodedescriptionblock</a></span></span><span class="nav-button"> &nbsp; </span><span class="nav-button">[<a href="#node2" title="Index" rel="index">Index</a>]</span></p>
<h2 class="chapter" id="chap1"><span>1 chap1<a class="copiable-link" href="#chap1"> &para;</a></span></h2>


<hr>
</div>
<div class="chapter-level-extent" id="node2">
<p class="nav-panel">
<span class="nav-button"><span class="nav-label">Previous: </span><span class="nav-link"><a href="#node1" accesskey="p" rel="prev">chap1</a></span></span>, <span class="nav-button"><span class="nav-label">Up: </span><span class="nav-link"><a href="#Top" accesskey="u" rel="up">test commands in nodedescriptionblock</a></span></span><span class="nav-button"> &nbsp; </span><span class="nav-button">[<a href="#node2" title="Index" rel="index">Index</a>]</span></p>
<h2 class="chapter" id="chap2"><span>2 chap2<a class="copiable-link" href="#chap2"> &para;</a></span></h2>

<p><a class="ref" href="#in-nodescription">in nodescription</a>, <a class="ref" href="#f1">tfloat 1.1</a>.
</p>
<table class="menu">
<tr><td class="menu-entry-destination">&bull; <a href="#node1" accesskey="1">node1</a>:</td><td class="menu-entry-description">
<a class="ref" href="#node2">chap2</a>. Footnote<a class="footnote" id="t_fnode-description-2_DOCF1_2" href="#t_fnode-description-2_FOOT1_2"><sup>2</sup></a>. Some text to see
where the max column could be. in&nbsp;w<!-- /@w -->.

<div class="float" id="f1">
<img class="image" src="float_image.jpg" alt="float_image">
<div class="caption"><p><strong class="strong">tfloat 1.1: </strong>Cap1</p></div></div>

</td></tr>
</table>

<div class="printindex cp-printindex">
<table class="index-entries-printindex cp-entries-printindex">
<tr><td colspan="2"><hr></td></tr>
<tr><th class="index-letter-header-printindex cp-letter-header-printindex" colspan="2" id="node2_cp_letter-I">I</th></tr>
<tr><td class="printindex-index-entry"><a href="#index-in-nodedescriptionblock">in nodedescriptionblock</a></td><td class="printindex-index-section"><a href="#node1">node1</a></td></tr>
<tr><td colspan="2"><hr></td></tr>
</table>
</div>

<dl class="listoffloats">
<dt><a href="#f1">tfloat 1.1</a></dt><dd class="caption-in-listoffloats"><p>Cap1</p></dd>
</dl>

</div>
</div>
<div class="footnotes-segment">
<hr>
<h4 class="footnotes-heading">Footnotes</h4>

<h5 class="footnote-body-heading"><a id="FOOT1" href="#DOCF1">(1)</a></h5>
<p>in footnote</p>
<h5 class="footnote-body-heading"><a id="t_fnode-description-2_FOOT1_2" href="#t_fnode-description-2_DOCF1_2">(2)</a></h5>
<p>in footnote</p>
</div>



</body>
</html>
';

$result_converted_sort_strings{'html'}->{'commands_in_nodedescriptionblock'} = 'cp:
 in nodedescriptionblock
';

$result_converted_errors{'html'}->{'commands_in_nodedescriptionblock'} = '* W l22|@image file `float_image\' (for HTML) not found, using `float_image.jpg\'
 warning: @image file `float_image\' (for HTML) not found, using `float_image.jpg\'

* W l22|@image file `float_image\' (for HTML) not found, using `float_image.jpg\'
 warning: @image file `float_image\' (for HTML) not found, using `float_image.jpg\'

';


$result_converted{'xml'}->{'commands_in_nodedescriptionblock'} = '<node identifier="Top"><nodename> Top</nodename><nodenext automatic="on"> node1</nodenext></node>
<top><sectiontitle> test commands in nodedescriptionblock</sectiontitle>

<menu endspaces=" ">
<menuentry>* <menunode>node1</menunode>::<menudescription><pre xml:space="preserve">
</pre></menudescription></menuentry><menuentry>* <menunode>node2</menunode>::<menudescription><pre xml:space="preserve">
</pre></menudescription></menuentry></menu>

<para><ref label="in-nodescription"><xrefnodename>in nodescription</xrefnodename></ref>, <ref label="f1"><xrefnodename>f1</xrefnodename></ref>.
</para>
</top>
<node identifier="node1"><nodename> node1</nodename><nodenext automatic="on"> node2</nodenext><nodeprev automatic="on"> Top</nodeprev><nodeup automatic="on"> Top</nodeup></node>
<chapter><sectiontitle> chap1</sectiontitle>

<nodedescriptionblock endspaces=" ">
<anchor identifier="in-nodescription">in nodescription</anchor>

<para><ref label="node2"><xrefnodename>node2</xrefnodename></ref>. Footnote<footnote><para>in footnote</para></footnote>. Some text to see
where the max column could be. <w>in w</w>.
<cindex index="cp"> <indexterm index="cp" number="1">in nodedescriptionblock</indexterm></cindex>
</para>
<float identifier="f1" type="tfloat" number="1.1" endspaces=" "><floattype> tfloat</floattype><floatname> f1</floatname>
<image><imagefile>float_image</imagefile></image>
<caption><para>Cap1</para></caption>
</float>


</nodedescriptionblock>

</chapter>
<node identifier="node2"><nodename> node2</nodename><nodeprev automatic="on"> node1</nodeprev><nodeup automatic="on"> Top</nodeup></node>
<chapter><sectiontitle> chap2</sectiontitle>

<para><ref label="in-nodescription"><xrefnodename>in nodescription</xrefnodename></ref>, <ref label="f1"><xrefnodename>f1</xrefnodename></ref>.
</para>
<!-- c node1 again to test two nodescription expansions -->
<menu endspaces=" ">
<menuentry>* <menunode>node1</menunode>::<menudescription><pre xml:space="preserve">
</pre></menudescription></menuentry></menu>

<printindex value="cp" line=" cp"></printindex>

<listoffloats type="tfloat"> tfloat</listoffloats>

</chapter>
';

1;
