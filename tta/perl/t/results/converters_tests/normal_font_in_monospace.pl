use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'normal_font_in_monospace'} = '*document_root C1
 *before_node_section C4
  *preamble
  *normal_command@example C3 l1
   *arguments_line C1
    *line_arg C1
     {ignorable_leading_space:\\n}
   *preformatted C3
    {normal_text:in example }
    *normal_command@r C1 l2
     *brace_arg C4
      {ignorable_delimiter:{}
      {normal_text:in r---now }
      *normal_command@code C1 l2
       *brace_arg C3
        {ignorable_delimiter:{}
        {normal_text:in co---de}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text:\\n}
   *normal_command@end C1 l3
   |text_arg:{example}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@command C1 l5
    *brace_arg C4
     {ignorable_delimiter:{}
     {normal_text:in command---c }
     *normal_command@r C1 l5
      *brace_arg C4
       {ignorable_delimiter:{}
       {normal_text:in r---r }
       *normal_command@file C1 l5
        *brace_arg C3
         {ignorable_delimiter:{}
         {normal_text:in file---}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'normal_font_in_monospace'} = '@example
in example @r{in r---now @code{in co---de}}
@end example

@command{in command---c @r{in r---r @file{in file---}}}.
';


$result_texts{'normal_font_in_monospace'} = 'in example in r---now in co---de

in command---c in r---r in file---.
';

$result_errors{'normal_font_in_monospace'} = '';

$result_nodes_list{'normal_font_in_monospace'} = '';

$result_sections_list{'normal_font_in_monospace'} = '';

$result_sectioning_root{'normal_font_in_monospace'} = '';

$result_headings_list{'normal_font_in_monospace'} = '';


$result_converted{'plaintext'}->{'normal_font_in_monospace'} = '     in example in r--now ‘in co---de’

   ‘in command---c in r--r ‘in file---’’.
';


$result_converted{'html_text'}->{'normal_font_in_monospace'} = '<div class="example">
<pre class="example-preformatted">in example <span class="r">in r&mdash;now <code class="code">in co---de</code></span>
</pre></div>

<p><code class="command">in command---c <span class="r">in r&mdash;r <samp class="file">in file---</samp></span></code>.
</p>';


$result_converted{'xml'}->{'normal_font_in_monospace'} = '<example endspaces=" ">
<pre xml:space="preserve">in example <r>in r&textmdash;now <code>in co---de</code></r>
</pre></example>

<para><command>in command---c <r>in r&textmdash;r <file>in file---</file></r></command>.
</para>';


$result_converted{'docbook'}->{'normal_font_in_monospace'} = '<screen>in example in r&#8212;now <literal>in co---de</literal>
</screen>
<para><command>in command---c in r&#8212;r <filename>in file---</filename></command>.
</para>';


$result_converted{'latex_text'}->{'normal_font_in_monospace'} = '\\begin{document}
\\begin{Texinfoindented}
\\begin{Texinfopreformatted}%
\\ttfamily in example \\textnormal{in r---now \\texttt{in co{-}{-}{-}de}}
\\end{Texinfopreformatted}
\\end{Texinfoindented}

\\texttt{in command{-}{-}{-}c \\textnormal{in r---r \\texttt{in file{-}{-}{-}}}}.
';

1;
