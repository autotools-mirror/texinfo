use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'insertcopying'} = '*document_root C1
 *before_node_section C4
  *preamble C2
   *normal_command@copying C5 l1
    *arguments_line C1
     *line_arg C1
      {ignorable_leading_space:\\n}
    *paragraph C1
     {normal_text:License.\\n}
    {empty_line:\\n}
    *normal_command@quotation C3 l4
     *arguments_line C1
      *line_arg C1
       {ignorable_leading_space: \\n}
     *paragraph C1
      {normal_text:You are not allowed.\\n}
     *normal_command@end C1 l6
     |text_arg:{quotation}
      *line_arg C3
       {ignorable_leading_space: }
       {normal_text:quotation}
       {ignorable_space_after:\\n}
    *normal_command@end C1 l7
    |text_arg:{copying}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:copying}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:License:\\n}
  {empty_line:\\n}
  *normal_command@insertcopying C1 l11
  |global_command_number:{1}
   *line_following_arg C1
    {ignorable_leading_space:\\n}
';


$result_texis{'insertcopying'} = '@copying
License.

@quotation 
You are not allowed.
@end quotation
@end copying

License:

@insertcopying
';


$result_texts{'insertcopying'} = '
License:

';

$result_errors{'insertcopying'} = '';

$result_nodes_list{'insertcopying'} = '';

$result_sections_list{'insertcopying'} = '';

$result_sectioning_root{'insertcopying'} = '';

$result_headings_list{'insertcopying'} = '';


$result_converted{'plaintext'}->{'insertcopying'} = 'License:

   License.

     You are not allowed.
';


$result_converted{'html_text'}->{'insertcopying'} = '
<p>License:
</p>
<p>License.
</p>
<blockquote class="quotation">
<p>You are not allowed.
</p></blockquote>
';


$result_converted{'xml'}->{'insertcopying'} = '<copying endspaces=" ">
<para>License.
</para>
<quotation endspaces=" "> 
<para>You are not allowed.
</para></quotation>
</copying>

<para>License:
</para>
<insertcopying></insertcopying>
';


$result_converted{'latex_text'}->{'insertcopying'} = '
\\begin{document}
License:

License.

\\begin{quote}
You are not allowed.
\\end{quote}
';


$result_converted{'docbook_doc'}->{'insertcopying'} = '<?xml version="1.0"?>
<!DOCTYPE book PUBLIC "-//OASIS//DTD DocBook XML V4.5//EN" "http://www.oasis-open.org/docbook/xml/4.5/docbookx.dtd" [
  <!ENTITY tex "TeX">
  <!ENTITY latex "LaTeX">
]>
<book>
<bookinfo><legalnotice><para>License.
</para>
<blockquote><para>You are not allowed.
</para></blockquote></legalnotice></bookinfo>

<para>License:
</para>
<para>License.
</para>
<blockquote><para>You are not allowed.
</para></blockquote></book>
';

1;
