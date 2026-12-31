use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'reference_for_formatting_customizations'} = '*document_root C5
 *before_node_section C1
  *preamble
 *normal_command@node C1 formatting_customizations_input.texi:l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C2 formatting_customizations_input.texi:l2 {top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 formatting_customizations_input.texi:l4 {chapt}
 |node_number:{2}
 |target_identifier:{chapt}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chapt}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C4 formatting_customizations_input.texi:l5 {Chap}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Chap}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C8
   *normal_command@AA C1 formatting_customizations_input.texi:l7
    *argument C2
     {ignorable_delimiter:{}
     {ignorable_delimiter:}}
   {normal_text: }
   *normal_command@equiv C1 formatting_customizations_input.texi:l7
    *argument C2
     {ignorable_delimiter:{}
     {ignorable_delimiter:}}
   {normal_text: }
   *normal_command@@
   {normal_text: }
   *normal_command@copyright C1 formatting_customizations_input.texi:l7
    *argument C2
     {ignorable_delimiter:{}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
';


$result_texis{'reference_for_formatting_customizations'} = '@node Top
@top top

@node chapt
@chapter Chap

@AA{} @equiv{} @@ @copyright{}

';


$result_texts{'reference_for_formatting_customizations'} = 'top
***

1 Chap
******

AA == @ (C)

';

$result_errors{'reference_for_formatting_customizations'} = '';

$result_nodes_list{'reference_for_formatting_customizations'} = '1|Top
 associated_section: top
 associated_title_command: top
 node_directions:
  next->chapt
2|chapt
 associated_section: 1 Chap
 associated_title_command: 1 Chap
 node_directions:
  prev->Top
  up->Top
';

$result_sections_list{'reference_for_formatting_customizations'} = '1|top
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->Chap
 section_children:
  1|Chap
2|Chap
 associated_anchor_command: chapt
 associated_node: chapt
 section_directions:
  up->top
 toplevel_directions:
  prev->top
  up->top
';

$result_sectioning_root{'reference_for_formatting_customizations'} = 'level: -1
list:
 1|top
';

$result_headings_list{'reference_for_formatting_customizations'} = '';


$result_converted{'plaintext'}->{'reference_for_formatting_customizations'} = 'top
***

1 Chap
******

Å ≡ @ ©

';


$result_converted{'html_text'}->{'reference_for_formatting_customizations'} = '<div class="top-level-extent" id="Top">
<h1 class="top" id="top"><span>top<a class="copiable-link" href="#top"> &para;</a></span></h1>

<ul class="mini-toc">
<li><a href="#chapt">Chap</a></li>
</ul>
<hr>
<div class="chapter-level-extent" id="chapt">
<h2 class="chapter" id="Chap"><span>1 Chap<a class="copiable-link" href="#Chap"> &para;</a></span></h2>

<p>&Aring; &equiv; @ &copy;
</p>
</div>
</div>
';


$result_converted{'xml'}->{'reference_for_formatting_customizations'} = '<node identifier="Top"><nodename> Top</nodename><nodenext automatic="on"> chapt</nodenext></node>
<top><sectiontitle> top</sectiontitle>

</top>
<node identifier="chapt"><nodename> chapt</nodename><nodeprev automatic="on"> Top</nodeprev><nodeup automatic="on"> Top</nodeup></node>
<chapter><sectiontitle> Chap</sectiontitle>

<para>&Aring; &equiv; &arobase; &copyright;
</para>
</chapter>
';


$result_converted{'docbook'}->{'reference_for_formatting_customizations'} = '<chapter label="1" id="chapt">
<title>Chap</title>

<para>&#197; &#8801; @ &#169;
</para>
</chapter>
';


$result_converted{'latex_text'}->{'reference_for_formatting_customizations'} = '\\begin{document}
\\label{anchor:Top}%
\\Texinfochapter{{Chap}}
\\label{anchor:chapt}%

\\AA{} $\\equiv{}$ @ \\copyright{}

';

1;
