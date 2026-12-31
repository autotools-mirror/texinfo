use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'things_before_setfilename_no_element'} = '*document_root C1
 *before_node_section C6
  *before_beginning C27
   {raw:\\input texinfo\\n}
   {empty_line:\\n}
   *normal_command@anchor C1 things_before_setfilename_no_element.texi:l3
   |target_identifier:{An-anchor}
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:An anchor}
     {ignorable_delimiter:}}
   {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *paragraph C3
    {normal_text:Ref to the anchor:\\n}
    *normal_command@ref C1 things_before_setfilename_no_element.texi:l6
     *brace_arg C3
     |node_content:A{1|1}
     |normalized_target:{An-anchor}
      {ignorable_delimiter:{}
      {normal_text:An anchor}
      {ignorable_delimiter:}}
    {normal_text:\\n}
   {empty_line:\\n}
   *paragraph C3
    {normal_text:Ref to the anchor in footnote:\\n}
    *normal_command@ref C1 things_before_setfilename_no_element.texi:l9
     *brace_arg C3
     |node_content:A{1|1}
     |normalized_target:{Anchor-in-footnote}
      {ignorable_delimiter:{}
      {normal_text:Anchor in footnote}
      {ignorable_delimiter:}}
    {normal_text:.\\n}
   {empty_line:\\n}
   *paragraph C2
    *normal_command@footnote C1 things_before_setfilename_no_element.texi:l11
    |global_command_number:{1}
     *brace_arg C8
      {ignorable_delimiter:{}
      *paragraph C1
       {normal_text:In footnote.\\n}
      {empty_line:\\n}
      *normal_command@anchor C1 things_before_setfilename_no_element.texi:l13
      |target_identifier:{Anchor-in-footnote}
       *brace_arg C3
        {ignorable_delimiter:{}
        {normal_text:Anchor in footnote}
        {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
      {empty_line:\\n}
      *paragraph C3
       {normal_text:Ref to main text anchor\\n}
       *normal_command@ref C1 things_before_setfilename_no_element.texi:l16
        *brace_arg C3
        |node_content:A{1|1}
        |normalized_target:{An-anchor}
         {ignorable_delimiter:{}
         {normal_text:An anchor}
         {ignorable_delimiter:}}
       {normal_text:\\n}
      {ignorable_delimiter:}}
    {normal_text:\\n}
   {empty_line:\\n}
   *normal_command@float C3 things_before_setfilename_no_element.texi:l19
   |float_number:{1}
   |float_type:{}
   |global_command_number:{1}
   |target_identifier:{float-anchor}
    *arguments_line C2
     *line_arg C1
      {ignorable_leading_space: }
     *line_arg C4
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {normal_text:float anchor}
      {ignorable_space_after:\\n}
    *paragraph C1
     {normal_text:In float\\n}
    *normal_command@end C1 things_before_setfilename_no_element.texi:l21
    |text_arg:{float}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:float}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *paragraph C3
    {normal_text:Ref to float\\n}
    *normal_command@ref C1 things_before_setfilename_no_element.texi:l24
     *brace_arg C3
     |node_content:A{1|1}
     |normalized_target:{float-anchor}
      {ignorable_delimiter:{}
      {normal_text:float anchor}
      {ignorable_delimiter:}}
    {normal_text:.\\n}
   {empty_line:\\n}
   *normal_command@float C6 things_before_setfilename_no_element.texi:l26
   |float_number:{1}
   |float_type:{Text}
   |global_command_number:{2}
   |target_identifier:{ta}
    *arguments_line C2
     *line_arg C2
      {ignorable_leading_space: }
      {normal_text:Text}
     *line_arg C4
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {normal_text:ta}
      {ignorable_space_after:\\n}
    *paragraph C1
     {normal_text:In float\\n}
    {empty_line:\\n}
    *normal_command@caption C1 things_before_setfilename_no_element.texi:l29
     *brace_arg C3
      {ignorable_delimiter:{}
      *paragraph C1
       {normal_text:ta caption}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
    *normal_command@end C1 things_before_setfilename_no_element.texi:l30
    |text_arg:{float}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:float}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@contents C1 things_before_setfilename_no_element.texi:l32
   |global_command_number:{1}
    *line_following_arg C1
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@menu C3 things_before_setfilename_no_element.texi:l34
    *arguments_line C1
     *line_arg C1
      {ignorable_leading_space:\\n}
    *menu_entry C4 things_before_setfilename_no_element.texi:l35
     {normal_text:* }
     *menu_entry_node C1
     |node_content:A{0|0}
     |normalized_target:{An-anchor}
      {normal_text:An anchor}
     {normal_text:::                }
     *menu_entry_description C1
      *preformatted C1
       {normal_text:menu entry pointing to the anchor.\\n}
    *normal_command@end C1 things_before_setfilename_no_element.texi:l36
    |text_arg:{menu}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:menu}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *index_entry_command@cindex C1 things_before_setfilename_no_element.texi:l38
   |index_entry:I{cp,1}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:index entry}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@printindex C1 things_before_setfilename_no_element.texi:l40
   |global_command_number:{1}
   |misc_args:A{cp}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:cp}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@listoffloats C1 things_before_setfilename_no_element.texi:l42
   |float_type:{Text}
   |global_command_number:{1}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:Text}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
  *preamble C2
   *normal_command@setfilename C1 things_before_setfilename_no_element.texi:l44
   |text_arg:{things_before_setfilename_no_element.info}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:things_before_setfilename_no_element.info}
     {ignorable_space_after: \\n}
   {empty_line:\\n}
  *paragraph C3
   {normal_text:Ref to anchor\\n}
   *normal_command@ref C1 things_before_setfilename_no_element.texi:l47
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{An-anchor}
     {ignorable_delimiter:{}
     {normal_text:An anchor}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:Ref to footnote anchor\\n}
   *normal_command@ref C1 things_before_setfilename_no_element.texi:l50
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{Anchor-in-footnote}
     {ignorable_delimiter:{}
     {normal_text:Anchor in footnote}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
';


$result_texis{'things_before_setfilename_no_element'} = '\\input texinfo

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

@setfilename things_before_setfilename_no_element.info 

Ref to anchor
@ref{An anchor}

Ref to footnote anchor
@ref{Anchor in footnote}

';


$result_texts{'things_before_setfilename_no_element'} = '
Ref to anchor
An anchor

Ref to footnote anchor
Anchor in footnote

';

$result_errors{'things_before_setfilename_no_element'} = '* W things_before_setfilename_no_element.texi:l38|entry for index `cp\' outside of any node
 warning: entry for index `cp\' outside of any node

* W things_before_setfilename_no_element.texi:l40|printindex before document beginning: @printindex cp
 warning: printindex before document beginning: @printindex cp

';

$result_floats{'things_before_setfilename_no_element'} = ': 1
 F1: {float-anchor}
Text: 1
 F1: {ta}
  C: ta caption
';

$result_nodes_list{'things_before_setfilename_no_element'} = '';

$result_sections_list{'things_before_setfilename_no_element'} = '';

$result_sectioning_root{'things_before_setfilename_no_element'} = '';

$result_headings_list{'things_before_setfilename_no_element'} = '';

$result_indices_sort_strings{'things_before_setfilename_no_element'} = 'cp:
 index entry
';


$result_converted{'plaintext'}->{'things_before_setfilename_no_element'} = 'Ref to anchor An anchor

   Ref to footnote anchor Anchor in footnote

';

$result_converted_sort_strings{'plaintext'}->{'things_before_setfilename_no_element'} = 'cp:
 index entry
';


$result_converted{'html'}->{'things_before_setfilename_no_element'} = '<!DOCTYPE html>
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



</head>

<body>

<p>Ref to anchor
<a class="ref" href="#An-anchor">An anchor</a>
</p>
<p>Ref to footnote anchor
<a class="ref" href="#Anchor-in-footnote">Anchor in footnote</a>
</p>



</body>
</html>
';

$result_converted_sort_strings{'html'}->{'things_before_setfilename_no_element'} = 'cp:
 index entry
';

$result_converted_errors{'html'}->{'things_before_setfilename_no_element'} = '* W things_before_setfilename_no_element.texi|must specify a title with a title command or @top
 warning: must specify a title with a title command or @top

';


$result_converted{'xml'}->{'things_before_setfilename_no_element'} = '<preamblebeforebeginning>\\input texinfo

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

</preamblebeforebeginning><setfilename file="things_before_setfilename_no_element.info"> things_before_setfilename_no_element.info </setfilename>

<para>Ref to anchor
<ref label="An-anchor"><xrefnodename>An anchor</xrefnodename></ref>
</para>
<para>Ref to footnote anchor
<ref label="Anchor-in-footnote"><xrefnodename>Anchor in footnote</xrefnodename></ref>
</para>
';


$result_converted{'docbook'}->{'things_before_setfilename_no_element'} = '
<para>Ref to anchor
<link linkend="An-anchor">An anchor</link>
</para>
<para>Ref to footnote anchor
<link linkend="Anchor-in-footnote">Anchor in footnote</link>
</para>
';


$result_converted{'latex_text'}->{'things_before_setfilename_no_element'} = '
\\begin{document}
Ref to anchor
\\hyperref[anchor:An-anchor]{[An anchor], page~\\pageref*{anchor:An-anchor}}

Ref to footnote anchor
\\hyperref[anchor:Anchor-in-footnote]{[Anchor in footnote], page~\\pageref*{anchor:Anchor-in-footnote}}

';


$result_converted{'info'}->{'things_before_setfilename_no_element'} = Encode::encode('utf-8', 'This is things_before_setfilename_no_element.info, produced from
things_before_setfilename_no_element.texi.

Ref to anchor *note An anchor::

   Ref to footnote anchor *note Anchor in footnote::


Tag Table:

End Tag Table


Local Variables:
coding: utf-8
End:
');

$result_converted_sort_strings{'info'}->{'things_before_setfilename_no_element'} = 'cp:
 index entry
';

$result_converted_errors{'info'}->{'things_before_setfilename_no_element'} = '* W things_before_setfilename_no_element.texi|document without nodes
 warning: document without nodes

';

1;
