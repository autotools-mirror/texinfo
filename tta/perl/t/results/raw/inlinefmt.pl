use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'inlinefmt'} = '*document_root C1
 *before_node_section C2
  *preamble
  *paragraph C5
   {normal_text:A }
   *normal_command@inlinefmt C2 l1
   |inline_index:{1}
    *brace_arg C2
     {ignorable_delimiter:{}
     {normal_text:plaintext}
    *brace_arg C6
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:plaintext `` }
     *normal_command@lbracechar C1 l1
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     {ignorable_delimiter:}}
   {normal_text: a.  Now html\\n}
   *normal_command@inlinefmt C2 l2
   |inline_index:{1}
    *brace_arg C2
     {ignorable_delimiter:{}
     {normal_text:html}
    *brace_arg C6
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:in <i>}
     *normal_command@acronym C1 l2
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:HTML}
       {ignorable_delimiter:}}
     {normal_text:</i>}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'inlinefmt'} = 'A @inlinefmt{plaintext, plaintext `` @lbracechar{} } a.  Now html
@inlinefmt{html, in <i>@acronym{HTML}</i>}.
';


$result_texts{'inlinefmt'} = 'A plaintext " {  a.  Now html
in <i>HTML</i>.
';

$result_errors{'inlinefmt'} = '';

$result_nodes_list{'inlinefmt'} = '';

$result_sections_list{'inlinefmt'} = '';

$result_sectioning_root{'inlinefmt'} = '';

$result_headings_list{'inlinefmt'} = '';


$result_converted{'plaintext'}->{'inlinefmt'} = 'A plaintext " { a.  Now html .
';


$result_converted{'xml'}->{'inlinefmt'} = '<para>A <inlinefmt><inlinefmtformat>plaintext</inlinefmtformat><inlinefmtcontent> plaintext &textldquo; &lbracechar; </inlinefmtcontent></inlinefmt> a.  Now html
<inlinefmt><inlinefmtformat>html</inlinefmtformat><inlinefmtcontent> in &lt;i&gt;<acronym><acronymword>HTML</acronymword></acronym>&lt;/i&gt;</inlinefmtcontent></inlinefmt>.
</para>';

1;
