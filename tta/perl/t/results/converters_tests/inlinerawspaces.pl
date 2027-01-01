use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'inlinerawspaces'} = '*document_root C1
 *before_node_section C2
  *preamble
  *paragraph C5
   {normal_text:A }
   *normal_command@inlineraw C2 l1
   |inline_index:{1}
    *argument C4
     {ignorable_delimiter:{}
     {ignorable_space: }
     {normal_text:plaintext}
     {ignorable_space: }
    *argument C6
     {ignorable_delimiter:,}
     {ignorable_space: }
     {normal_text:plaintext `` }
     *normal_command@lbracechar C1 l1
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     {ignorable_delimiter:}}
   {normal_text: a.  Now html\\n}
   *normal_command@inlineraw C2 l2
   |inline_index:{1}
    *argument C5
     {ignorable_space: }
     {ignorable_delimiter:{}
     {ignorable_space: }
     {normal_text:html}
     {ignorable_space: }
    *argument C6
     {ignorable_delimiter:,}
     {ignorable_space: }
     {normal_text:in <i>}
     *normal_command@acronym C1 l2
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:HTML}
       {ignorable_delimiter:}}
     {normal_text:</i>}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'inlinerawspaces'} = 'A @inlineraw{ plaintext , plaintext `` @lbracechar{} } a.  Now html
@inlineraw { html , in <i>@acronym{HTML}</i>}.
';


$result_texts{'inlinerawspaces'} = 'A plaintext `` {  a.  Now html
in <i>HTML</i>.
';

$result_errors{'inlinerawspaces'} = '';

$result_nodes_list{'inlinerawspaces'} = '';

$result_sections_list{'inlinerawspaces'} = '';

$result_sectioning_root{'inlinerawspaces'} = '';

$result_headings_list{'inlinerawspaces'} = '';


$result_converted{'plaintext'}->{'inlinerawspaces'} = 'A plaintext `` { a.  Now html .
';


$result_converted{'html_text'}->{'inlinerawspaces'} = '<p>A  a.  Now html
in <i><abbr class="acronym">HTML</abbr></i>.
</p>';


$result_converted{'xml'}->{'inlinerawspaces'} = '<para>A <inlineraw><inlinerawformat> plaintext </inlinerawformat><inlinerawcontent> plaintext &textldquo; &lbracechar; </inlinerawcontent></inlineraw> a.  Now html
<inlineraw><inlinerawformat>  html </inlinerawformat><inlinerawcontent> in &lt;i&gt;<acronym><acronymword>HTML</acronymword></acronym>&lt;/i&gt;</inlinerawcontent></inlineraw>.
</para>';


$result_converted{'docbook'}->{'inlinerawspaces'} = '<para>A  a.  Now html
.
</para>';


$result_converted{'latex_text'}->{'inlinerawspaces'} = '\\begin{document}
A  a.  Now html
.
';

1;
