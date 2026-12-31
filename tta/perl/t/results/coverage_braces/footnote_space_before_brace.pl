use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'footnote_space_before_brace'} = '*document_root C1
 *before_node_section C2
  *preamble
  *paragraph C3
   {normal_text:Some}
   *normal_command@footnote C2 l1
   |global_command_number:{1}
    {space_after_cmd_before_arg:  }
    *brace_arg C3
     {ignorable_delimiter:{}
     *paragraph C1
      {normal_text:Within}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'footnote_space_before_brace'} = 'Some@footnote  {Within}.
';


$result_texts{'footnote_space_before_brace'} = 'Some.
';

$result_errors{'footnote_space_before_brace'} = '';

$result_nodes_list{'footnote_space_before_brace'} = '';

$result_sections_list{'footnote_space_before_brace'} = '';

$result_sectioning_root{'footnote_space_before_brace'} = '';

$result_headings_list{'footnote_space_before_brace'} = '';


$result_converted{'plaintext'}->{'footnote_space_before_brace'} = 'Some(1).

   ---------- Footnotes ----------

   (1) Within

';


$result_converted{'html_text'}->{'footnote_space_before_brace'} = '<p>Some<a class="footnote" id="DOCF1" href="#FOOT1"><sup>1</sup></a>.
</p><div class="footnotes-segment">
<hr>
<h4 class="footnotes-heading">Footnotes</h4>

<h5 class="footnote-body-heading"><a id="FOOT1" href="#DOCF1">(1)</a></h5>
<p>Within</p>
</div>
';


$result_converted{'latex_text'}->{'footnote_space_before_brace'} = '\\begin{document}
Some\\footnote{Within}.
';


$result_converted{'docbook'}->{'footnote_space_before_brace'} = '<para>Some<footnote><para>Within</para></footnote>.
</para>';

1;
