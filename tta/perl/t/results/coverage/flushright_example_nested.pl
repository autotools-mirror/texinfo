use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'flushright_example_nested'} = '*document_root C1
 *before_node_section C4
  *preamble
  *normal_command@example C3 l1
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *normal_command@flushright C3 l2
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *preformatted C2
     {normal_text:in   --- flushright\\n}
     {empty_line:\\n}
    *normal_command@end C1 l5
    |text_arg:{flushright}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:flushright}
      {ignorable_leading_space:\\n}
   *normal_command@end C1 l6
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@flushright C3 l8
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *normal_command@example C3 l9
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *preformatted C3
     {normal_text:in   --- example\\n}
     {empty_line:\\n}
     {normal_text:flush then example\\n}
    *normal_command@end C1 l13
    |text_arg:{example}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:example}
      {ignorable_leading_space:\\n}
   *normal_command@end C1 l14
   |text_arg:{flushright}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:flushright}
     {ignorable_leading_space:\\n}
';


$result_texis{'flushright_example_nested'} = '@example
@flushright
in   --- flushright

@end flushright
@end example

@flushright
@example
in   --- example

flush then example
@end example
@end flushright
';


$result_texts{'flushright_example_nested'} = 'in   --- flushright


in   --- example

flush then example
';

$result_errors{'flushright_example_nested'} = '';

$result_nodes_list{'flushright_example_nested'} = '';

$result_sections_list{'flushright_example_nested'} = '';

$result_sectioning_root{'flushright_example_nested'} = '';

$result_headings_list{'flushright_example_nested'} = '';


$result_converted{'plaintext'}->{'flushright_example_nested'} = '                                                    in   --- flushright

     in   --- example

     flush then example
';


$result_converted{'html_text'}->{'flushright_example_nested'} = '<div class="example">
<div class="flushright"><pre class="example-preformatted">in   --- flushright

</pre></div></div>

<div class="flushright"><div class="example">
<pre class="example-preformatted">in   --- example

flush then example
</pre></div>
</div>';


$result_converted{'xml'}->{'flushright_example_nested'} = '<example endspaces=" ">
<flushright endspaces=" ">
<pre xml:space="preserve">in   --- flushright

</pre></flushright>
</example>

<flushright endspaces=" ">
<example endspaces=" ">
<pre xml:space="preserve">in   --- example

flush then example
</pre></example>
</flushright>
';


$result_converted{'latex_text'}->{'flushright_example_nested'} = '\\begin{document}
\\begin{Texinfoindented}
\\begin{flushright}
\\begin{Texinfopreformatted}%
\\begin{Texinfopreformatted}%
\\ttfamily in   {-}{-}{-} flushright

\\end{Texinfopreformatted}
\\end{Texinfopreformatted}
\\end{flushright}
\\end{Texinfoindented}

\\begin{flushright}
\\begin{Texinfopreformatted}%
\\begin{Texinfoindented}
\\begin{Texinfopreformatted}%
\\ttfamily in   {-}{-}{-} example

flush then example
\\end{Texinfopreformatted}
\\end{Texinfoindented}
\\end{Texinfopreformatted}
\\end{flushright}
';


$result_converted{'docbook'}->{'flushright_example_nested'} = '<screen>in   --- flushright

</screen>
<screen>in   --- example

flush then example
</screen>';

1;
