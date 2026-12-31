use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'block_commands'} = '*document_root C1
 *before_node_section C7
  *before_beginning C1
   {empty_line:\\n}
  *preamble
  *normal_command@group C3 l2
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:in group\\n}
   *normal_command@end C1 l4
   |text_arg:{group}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:group}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@quotation C3 l6
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {normal_text:warning}
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:in quotation\\n}
   *normal_command@end C1 l8
   |text_arg:{quotation}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:quotation}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@float C7 l10
  |float_number:{1}
  |float_type:{a float}
  |global_command_number:{1}
  |target_identifier:{b-float}
   *arguments_line C2
    *argument C2
     {ignorable_leading_space: }
     {normal_text:a float}
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:b float}
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:In float\\n}
   {empty_line:\\n}
   {empty_line:\\n}
   *normal_command@caption C1 l14
    *argument C5
     {ignorable_delimiter:{}
     *paragraph C1
      {normal_text:in caption\\n}
     {empty_line:\\n}
     *paragraph C1
      {normal_text:in caption}
     {ignorable_delimiter:}}
   {ignorable_leading_space:\\n}
   *normal_command@end C1 l17
   |text_arg:{float}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:float}
     {ignorable_leading_space:\\n}
';


$result_texis{'block_commands'} = '
@group
in group
@end group

@quotation warning
in quotation
@end quotation

@float a float, b float
In float


@caption{in caption

in caption}
@end float
';


$result_texts{'block_commands'} = 'in group

warning
in quotation

a float, b float
In float


';

$result_errors{'block_commands'} = '';

$result_floats{'block_commands'} = 'a float: 1
 F1: {b-float}
  C: in caption
   
   in caption
';

$result_nodes_list{'block_commands'} = '';

$result_sections_list{'block_commands'} = '';

$result_sectioning_root{'block_commands'} = '';

$result_headings_list{'block_commands'} = '';


$result_converted{'plaintext'}->{'block_commands'} = 'in group

     warning: in quotation

In float

a float 1: in caption

in caption
';


$result_converted{'html_text'}->{'block_commands'} = '<div class="group"><p>in group
</p></div>
<blockquote class="quotation">
<p><b class="b">warning:</b> in quotation
</p></blockquote>

<div class="float" id="b-float">
<p>In float
</p>

<div class="caption"><p><strong class="strong">a float 1: </strong>in caption
</p>
<p>in caption</p></div></div>';


$result_converted{'xml'}->{'block_commands'} = '<preamblebeforebeginning>
</preamblebeforebeginning><group endspaces=" ">
<para>in group
</para></group>

<quotation endspaces=" "><quotationtype> warning</quotationtype>
<para>in quotation
</para></quotation>

<float identifier="b-float" type="a float" number="1" endspaces=" "><floattype> a float</floattype><floatname> b float</floatname>
<para>In float
</para>

<caption><para>in caption
</para>
<para>in caption</para></caption>
</float>
';


$result_converted{'latex_text'}->{'block_commands'} = '\\begin{document}
in group

\\begin{quote}
\\textbf{warning:} in quotation
\\end{quote}

\\begin{TexinfoFloatafloat}
In float


\\caption{in caption

in caption}
\\label{anchor:b-float}%
\\end{TexinfoFloatafloat}
';


$result_converted{'docbook'}->{'block_commands'} = '<para>in group
</para>
<warning><para>in quotation
</para></warning>
<anchor id="b-float"/>
<para>In float
</para>

';

1;
