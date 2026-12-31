use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'itemize_line_commands_with_brace'} = '*document_root C1
 *before_node_section C4
  *preamble
  *normal_command@itemize C3 l1
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@bullet C1 l1
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l2
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C1
     {normal_text:bullet\\n}
   *normal_command@end C1 l3
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l5
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@minus C1 l5
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l6
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C1
     {normal_text:minus\\n}
   *normal_command@end C1 l7
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
';


$result_texis{'itemize_line_commands_with_brace'} = '@itemize @bullet{}
@item bullet
@end itemize

@itemize @minus{}
@item minus
@end itemize
';


$result_texts{'itemize_line_commands_with_brace'} = 'bullet

minus
';

$result_errors{'itemize_line_commands_with_brace'} = '';

$result_nodes_list{'itemize_line_commands_with_brace'} = '';

$result_sections_list{'itemize_line_commands_with_brace'} = '';

$result_sectioning_root{'itemize_line_commands_with_brace'} = '';

$result_headings_list{'itemize_line_commands_with_brace'} = '';


$result_converted{'plaintext'}->{'itemize_line_commands_with_brace'} = '   • bullet

   − minus
';


$result_converted{'html_text'}->{'itemize_line_commands_with_brace'} = '<ul class="itemize mark-bullet">
<li>bullet
</li></ul>

<ul class="itemize mark-minus">
<li>minus
</li></ul>
';


$result_converted{'xml'}->{'itemize_line_commands_with_brace'} = '<itemize commandarg="bullet" endspaces=" "><itemprepend> &bullet;</itemprepend>
<listitem><prepend>&bullet;</prepend> <para>bullet
</para></listitem></itemize>

<itemize commandarg="minus" endspaces=" "><itemprepend> &minus;</itemprepend>
<listitem><prepend>&minus;</prepend> <para>minus
</para></listitem></itemize>
';

1;
