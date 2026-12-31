use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'verb_delimiter_not_ascii'} = '*document_root C5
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
 *normal_command@top C2 l2 {top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l4 {chap}
 |node_number:{2}
 |target_identifier:{chap}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chap}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C2 l5 {Chapter}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Chapter}
    {ignorable_leading_space:\\n}
  *paragraph C2
   *normal_command@verb C1 l6
    *argument C5
     {ignorable_delimiter:{}
     {ignorable_delimiter:ê}
     {raw: some text }
     {ignorable_delimiter:ê}
     {ignorable_delimiter:}}
   {normal_text:\\n}
';


$result_texis{'verb_delimiter_not_ascii'} = '@node Top
@top top

@node chap
@chapter Chapter
@verb{ê some text ê}
';


$result_texts{'verb_delimiter_not_ascii'} = 'top
***

1 Chapter
*********
 some text 
';

$result_errors{'verb_delimiter_not_ascii'} = '';

$result_nodes_list{'verb_delimiter_not_ascii'} = '1|Top
 associated_section: top
 associated_title_command: top
 node_directions:
  next->chap
2|chap
 associated_section: 1 Chapter
 associated_title_command: 1 Chapter
 node_directions:
  prev->Top
  up->Top
';

$result_sections_list{'verb_delimiter_not_ascii'} = '1|top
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
  up->top
 toplevel_directions:
  prev->top
  up->top
';

$result_sectioning_root{'verb_delimiter_not_ascii'} = 'level: -1
list:
 1|top
';

$result_headings_list{'verb_delimiter_not_ascii'} = '';


$result_converted{'plaintext'}->{'verb_delimiter_not_ascii'} = 'top
***

1 Chapter
*********

 some text 
';


$result_converted{'html_text'}->{'verb_delimiter_not_ascii'} = '<div class="top-level-extent" id="Top">
<h1 class="top" id="top"><span>top<a class="copiable-link" href="#top"> &para;</a></span></h1>

<ul class="mini-toc">
<li><a href="#chap">Chapter</a></li>
</ul>
<hr>
<div class="chapter-level-extent" id="chap">
<h2 class="chapter" id="Chapter"><span>1 Chapter<a class="copiable-link" href="#Chapter"> &para;</a></span></h2>
<p><code class="verb">&nbsp;some&nbsp;text&nbsp;</code>
</p></div>
</div>
';


$result_converted{'xml'}->{'verb_delimiter_not_ascii'} = '<node identifier="Top"><nodename> Top</nodename><nodenext automatic="on"> chap</nodenext></node>
<top><sectiontitle> top</sectiontitle>

</top>
<node identifier="chap"><nodename> chap</nodename><nodeprev automatic="on"> Top</nodeprev><nodeup automatic="on"> Top</nodeup></node>
<chapter><sectiontitle> Chapter</sectiontitle>
<para><verb delimiter="ê"> some text </verb>
</para></chapter>
';


$result_converted{'docbook'}->{'verb_delimiter_not_ascii'} = '<chapter label="1" id="chap">
<title>Chapter</title>
<para><literal> some text </literal>
</para></chapter>
';


$result_converted{'latex_text'}->{'verb_delimiter_not_ascii'} = '\\begin{document}
\\label{anchor:Top}%
\\Texinfochapter{{Chapter}}
\\label{anchor:chap}%
\\verbê some text ê
';

1;
