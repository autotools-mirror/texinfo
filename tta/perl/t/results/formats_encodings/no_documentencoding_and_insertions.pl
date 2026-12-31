use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'no_documentencoding_and_insertions'} = '*document_root C1
 *before_node_section C5
  *before_beginning C1
   {empty_line:\\n}
  *preamble
  *paragraph C5
   {normal_text:-- --- \'\' `` ` \' }
   *normal_command@code C1 l2
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:in code}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@~ C1 l2
    *following_arg C1
     {normal_text:e}
   {normal_text:.\\n}
  {empty_line:\\n}
  *normal_command@example C3 l4
   *arguments_line C1
    *line_arg C1
     {ignorable_leading_space:\\n}
   *preformatted C5
    {normal_text:-- --- \'\' `` ` \' }
    *normal_command@code C1 l5
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:in code}
      {ignorable_delimiter:}}
    {normal_text:. }
    *normal_command@~ C1 l5
     *following_arg C1
      {normal_text:e}
    {normal_text:.\\n}
   *normal_command@end C1 l6
   |text_arg:{example}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_space_after:\\n}
';


$result_texis{'no_documentencoding_and_insertions'} = '
-- --- \'\' `` ` \' @code{in code}. @~e.

@example
-- --- \'\' `` ` \' @code{in code}. @~e.
@end example
';


$result_texts{'no_documentencoding_and_insertions'} = '- -- " " ` \' in code. e~.

-- --- \'\' `` ` \' in code. e~.
';

$result_errors{'no_documentencoding_and_insertions'} = '';

$result_nodes_list{'no_documentencoding_and_insertions'} = '';

$result_sections_list{'no_documentencoding_and_insertions'} = '';

$result_sectioning_root{'no_documentencoding_and_insertions'} = '';

$result_headings_list{'no_documentencoding_and_insertions'} = '';


$result_converted{'plaintext'}->{'no_documentencoding_and_insertions'} = '- -- " " \' \' ‘in code’.  ẽ.

     -- --- \'\' `` ` \' in code. ẽ.
';


$result_converted{'html_text'}->{'no_documentencoding_and_insertions'} = '<p>&ndash; &mdash; &rdquo; &ldquo; &lsquo; &rsquo; <code class="code">in code</code>. &#7869;.
</p>
<div class="example">
<pre class="example-preformatted">-- --- \'\' `` ` \' <code class="code">in code</code>. &#7869;.
</pre></div>
';


$result_converted{'xml'}->{'no_documentencoding_and_insertions'} = '<preamblebeforebeginning>
</preamblebeforebeginning><para>&textndash; &textmdash; &textrdquo; &textldquo; &textlsquo; &textrsquo; <code>in code</code>. <accent type="tilde" bracketed="off">e</accent>.
</para>
<example endspaces=" ">
<pre xml:space="preserve">-- --- \'\' `` ` \' <code>in code</code>. <accent type="tilde" bracketed="off">e</accent>.
</pre></example>
';


$result_converted{'docbook'}->{'no_documentencoding_and_insertions'} = '<para>&#8211; &#8212; &#8221; &#8220; &#8216; &#8217; <literal>in code</literal>. &#7869;.
</para>
<screen>-- --- \'\' `` ` \' <literal>in code</literal>. &#7869;.
</screen>';

1;
