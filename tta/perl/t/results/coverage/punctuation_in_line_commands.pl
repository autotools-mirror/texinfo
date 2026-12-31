use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'punctuation_in_line_commands'} = '*document_root C3
 *before_node_section C2
  *before_beginning C1
   {empty_line:\\n}
  *preamble
 *normal_command@node C1 l2 {node! After punc}
 |node_isindex:{1}
 |node_number:{1}
 |target_identifier:{node_0021-After-punc}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:node! After punc}
    {ignorable_leading_space:\\n}
 *normal_command@top C25 l3 {top! After punc}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:top! After punc}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@table C3 l5
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@asis l5
     {ignorable_leading_space:\\n}
   *table_entry C1
    *table_term C1
     *normal_command@item C1 l6
      *argument C3
       {ignorable_leading_space: }
       {normal_text:item! After punc}
       {ignorable_leading_space:\\n}
   *normal_command@end C1 l7
   |text_arg:{table}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:table}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@quotation C4 l9
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {normal_text:quotation arg! After punc}
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:In quotation\\n}
   *normal_command@exdent C1 l11
    *argument C3
     {ignorable_leading_space: }
     {normal_text:exdent quotation! After punc}
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l12
   |text_arg:{quotation}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:quotation}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@float C5 l14
  |float_number:{1}
  |float_type:{float type! After punc}
  |global_command_number:{1}
  |target_identifier:{float-label_0021-After-punc}
   *arguments_line C2
    *argument C2
     {ignorable_leading_space: }
     {normal_text:float type! After punc}
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:float label! After punc}
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:In float\\n}
   *normal_command@shortcaption C1 l16
    *argument C3
     {ignorable_delimiter:{}
     *paragraph C1
      {normal_text:shortcaption! After punc}
     {ignorable_delimiter:}}
   {ignorable_leading_space:\\n}
   *normal_command@end C1 l17
   |text_arg:{float}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:float}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@float C5 l19
  |float_number:{2}
  |float_type:{float type! After punc}
  |global_command_number:{2}
  |target_identifier:{label-with-caption}
   *arguments_line C2
    *argument C2
     {ignorable_leading_space: }
     {normal_text:float type! After punc}
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:label with caption}
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:In float with caption.\\n}
   *normal_command@caption C1 l21
    *argument C3
     {ignorable_delimiter:{}
     *paragraph C1
      {normal_text:caption! After punc}
     {ignorable_delimiter:}}
   {ignorable_leading_space:\\n}
   *normal_command@end C1 l22
   |text_arg:{float}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:float}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@listoffloats C1 l24
  |float_type:{float type! After punc}
  |global_command_number:{1}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:float type! After punc}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *index_entry_command@cindex C1 l26
  |element_node:{node_0021-After-punc}
  |index_entry:I{cp,1}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:index! After punc}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@heading C1 l28
  |global_command_number:{1}
  |heading_number:{1}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:heading! After punc}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@titlefont C1 l30
  |global_command_number:{1}
   *argument C3
    {ignorable_delimiter:{}
    {normal_text:titlefont! After punc}
    {ignorable_delimiter:}}
  {normal_text:\\n}
  {empty_line:\\n}
  *normal_command@center C1 l32
   *argument C3
    {ignorable_leading_space: }
    {normal_text:center! After punc}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 l34
  |global_command_number:{1}
  |misc_args:A{cp}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:cp}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@contents C1 l36
  |global_command_number:{1}
   *argument C1
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
';


$result_texis{'punctuation_in_line_commands'} = '
@node node! After punc
@top top! After punc

@table @asis
@item item! After punc
@end table

@quotation quotation arg! After punc
In quotation
@exdent exdent quotation! After punc
@end quotation

@float float type! After punc, float label! After punc
In float
@shortcaption{shortcaption! After punc}
@end float

@float float type! After punc, label with caption
In float with caption.
@caption{caption! After punc}
@end float

@listoffloats float type! After punc

@cindex index! After punc

@heading heading! After punc

@titlefont{titlefont! After punc}

@center center! After punc

@printindex cp

@contents

';


$result_texts{'punctuation_in_line_commands'} = 'top! After punc
***************

item! After punc

quotation arg! After punc
In quotation
exdent quotation! After punc

float type! After punc, float label! After punc
In float

float type! After punc, label with caption
In float with caption.



heading! After punc
===================

titlefont! After punc

center! After punc



';

$result_errors{'punctuation_in_line_commands'} = '';

$result_floats{'punctuation_in_line_commands'} = 'float type! After punc: 2
 F1: {float-label_0021-After-punc}
  S: shortcaption! After punc
 F2: {label-with-caption}
  C: caption! After punc
';

$result_nodes_list{'punctuation_in_line_commands'} = '1|node! After punc
 associated_section: top! After punc
 associated_title_command: top! After punc
';

$result_sections_list{'punctuation_in_line_commands'} = '1|top! After punc
 associated_anchor_command: node! After punc
 associated_node: node! After punc
';

$result_sectioning_root{'punctuation_in_line_commands'} = 'level: -1
list:
 1|top! After punc
';

$result_headings_list{'punctuation_in_line_commands'} = '1|heading! After punc
';

$result_indices_sort_strings{'punctuation_in_line_commands'} = 'cp:
 index! After punc
';


$result_converted{'plaintext'}->{'punctuation_in_line_commands'} = 'top! After punc
***************

item! After punc

     quotation arg! After punc: In quotation
exdent quotation!  After punc

In float

float type! After punc 1: shortcaption!  After punc

In float with caption.

float type! After punc 2: caption!  After punc

* Menu:

* float type! After punc 1: float label! After punc.
                                         shortcaption!  After punc
* float type! After punc 2: label with caption.
                                         caption!  After punc

heading! After punc
===================

titlefont! After punc
*********************

                          center! After punc

* Menu:

* index! After punc:                     node! After punc.     (line 23)

top! After punc

';

$result_converted_sort_strings{'plaintext'}->{'punctuation_in_line_commands'} = 'cp:
 index! After punc
';


$result_converted{'html_text'}->{'punctuation_in_line_commands'} = '<div class="top-level-extent" id="node_0021-After-punc">
<h1 class="top" id="top_0021-After-punc"><span>top! After punc<a class="copiable-link" href="#top_0021-After-punc"> &para;</a></span></h1>

<dl class="table">
<dt>item! After punc</dt>
</dl>

<blockquote class="quotation">
<p><b class="b">quotation arg! After punc:</b> In quotation
</p><p class="exdent">exdent quotation! After punc
</p></blockquote>

<div class="float" id="float-label_0021-After-punc">
<p>In float
</p><div class="shortcaption"><p><strong class="strong">float type! After punc 1: </strong>shortcaption! After punc</p></div></div>
<div class="float" id="label-with-caption">
<p>In float with caption.
</p><div class="caption"><p><strong class="strong">float type! After punc 2: </strong>caption! After punc</p></div></div>
<dl class="listoffloats">
<dt><a href="#float-label_0021-After-punc">float type! After punc 1</a></dt><dd class="shortcaption-in-listoffloats"><p>shortcaption! After punc</p></dd>
<dt><a href="#label-with-caption">float type! After punc 2</a></dt><dd class="caption-in-listoffloats"><p>caption! After punc</p></dd>
</dl>

<a class="index-entry-id" id="index-index_0021-After-punc"></a>

<h3 class="heading" id="heading_0021-After-punc"><span>heading! After punc<a class="copiable-link" href="#heading_0021-After-punc"> &para;</a></span></h3>

<h1 class="titlefont">titlefont! After punc</h1>

<div class="center">center! After punc
</div>
<div class="printindex cp-printindex">
<table class="index-entries-printindex cp-entries-printindex">
<tr><td colspan="2"><hr></td></tr>
<tr><th class="index-letter-header-printindex cp-letter-header-printindex" colspan="2" id="node_0021-After-punc_cp_letter-I">I</th></tr>
<tr><td class="printindex-index-entry"><a href="#index-index_0021-After-punc">index! After punc</a></td><td class="printindex-index-section"><a href="#node_0021-After-punc">node! After punc</a></td></tr>
<tr><td colspan="2"><hr></td></tr>
</table>
</div>


</div>
';


$result_converted{'xml'}->{'punctuation_in_line_commands'} = '<preamblebeforebeginning>
</preamblebeforebeginning><node identifier="node_0021-After-punc"><nodename> node! After punc</nodename></node>
<top><sectiontitle> top! After punc</sectiontitle>

<table commandarg="asis" endspaces=" ">
<tableentry><tableterm><item><itemformat command="asis"> item! After punc</itemformat></item>
</tableterm></tableentry></table>

<quotation endspaces=" "><quotationtype> quotation arg! After punc</quotationtype>
<para>In quotation
</para><exdent> exdent quotation! After punc</exdent>
</quotation>

<float identifier="float-label_0021-After-punc" type="float type! After punc" number="1" endspaces=" "><floattype> float type! After punc</floattype><floatname> float label! After punc</floatname>
<para>In float
</para><shortcaption><para>shortcaption! After punc</para></shortcaption>
</float>

<float identifier="label-with-caption" type="float type! After punc" number="2" endspaces=" "><floattype> float type! After punc</floattype><floatname> label with caption</floatname>
<para>In float with caption.
</para><caption><para>caption! After punc</para></caption>
</float>

<listoffloats type="float type! After punc"> float type! After punc</listoffloats>

<cindex index="cp"> <indexterm index="cp" number="1">index! After punc</indexterm></cindex>

<heading> heading! After punc</heading>

<titlefont>titlefont! After punc</titlefont>

<center> center! After punc</center>

<printindex value="cp" line=" cp"></printindex>

<contents></contents>

</top>
';


$result_converted{'latex_text'}->{'punctuation_in_line_commands'} = '\\begin{document}
\\tableofcontents\\newpage
\\part*{{top! After punc}}
\\label{anchor:node_0021-After-punc}%

\\begin{description}
\\item[{\\parbox[b]{\\linewidth}{%
item! After punc}}]
\\end{description}

\\begin{quote}
\\textbf{quotation arg! After punc:} In quotation
\\leavevmode{}\\\\
\\hbox{\\kern -\\leftmargin}%
exdent quotation! After punc
\\\\
\\end{quote}

\\begin{TexinfoFloatfloattypeAfterpunc}
In float
\\caption{shortcaption! After punc}
\\label{anchor:float-label_0021-After-punc}%
\\end{TexinfoFloatfloattypeAfterpunc}

\\begin{TexinfoFloatfloattypeAfterpunc}
In float with caption.
\\caption{caption! After punc}
\\label{anchor:label-with-caption}%
\\end{TexinfoFloatfloattypeAfterpunc}

\\listof{TexinfoFloatfloattypeAfterpunc}{}

\\index[cp]{index"! After punc@index"! After punc}%

\\section*{{heading! After punc}}

{\\huge \\bfseries titlefont! After punc}

\\begin{center}
center! After punc
\\end{center}

\\printindex[cp]


';


$result_converted{'docbook'}->{'punctuation_in_line_commands'} = '<chapter label="" id="node_0021-After-punc">
<title>top! After punc</title>

<variablelist><varlistentry><term>item! After punc
</term></varlistentry></variablelist>
<blockquote><para><emphasis role="bold">quotation arg! After punc:</emphasis> In quotation
</para><simpara role="exdent">exdent quotation! After punc</simpara>
</blockquote>
<anchor id="float-label_0021-After-punc"/>
<para>In float
</para>
<anchor id="label-with-caption"/>
<para>In float with caption.
</para>

<indexterm role="cp"><primary>index! After punc</primary></indexterm>

<bridgehead renderas="sect1">heading! After punc</bridgehead>

titlefont! After punc

<simpara role="center">center! After punc</simpara>

<index role="cp"></index>


</chapter>
';

1;
