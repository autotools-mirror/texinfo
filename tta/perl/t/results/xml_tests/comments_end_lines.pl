use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'comments_end_lines'} = '*document_root C1
 *before_node_section C20
  *preamble
  *normal_command@itemize C3 l1
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l2
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C1
     {normal_text:itemize it\\n}
   *normal_command@end C1 l3
   |text_arg:{itemize}
    *argument C4
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_space_after:  }
     *normal_command@c C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:comment itemize}
       {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@enumerate C2 l5
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l6
   |text_arg:{enumerate}
    *argument C4
     {ignorable_leading_space: }
     {normal_text:enumerate}
     {ignorable_space_after: }
     *normal_command@c C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:comm}
       {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@table C3 l8
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@asis l8
     {ignorable_space_after:\\n}
   *table_entry C1
    *table_term C1
     *normal_command@item C1 l9
      *argument C3
       {ignorable_leading_space: }
       {normal_text:it}
       {ignorable_space_after:\\n}
   *normal_command@end C1 l10
   |text_arg:{table}
    *argument C4
     {ignorable_leading_space: }
     {normal_text:table}
     {ignorable_space_after: }
     *normal_command@c C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:table}
       {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@quotation C3 l12
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:Quot no arg\\n}
   *normal_command@end C1 l14
   |text_arg:{quotation}
    *argument C4
     {ignorable_leading_space: }
     {normal_text:quotation}
     {ignorable_space_after: }
     *normal_command@c C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:quot no arg}
       {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@group C3 l16
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:in gr\\n}
   *normal_command@end C1 l18
   |text_arg:{group}
    *argument C4
     {ignorable_leading_space: }
     {normal_text:group}
     {ignorable_space_after: }
     *normal_command@c C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:comm}
       {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@example C3 l20
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C1
    {normal_text:in ex\\n}
   *normal_command@end C1 l22
   |text_arg:{example}
    *argument C4
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_space_after: }
     *normal_command@c C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:comm}
       {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@multitable C3 l24
  |max_columns:{2}
   *arguments_line C1
    *argument C2
     {ignorable_leading_space: }
     *normal_command@columnfractions C1 l24
     |misc_args:A{0.4|0.6}
      *argument C3
       {ignorable_leading_space: }
       {normal_text:0.4 0.6}
       {ignorable_space_after:\\n}
   *multitable_body C1
    *row C2
    |row_number:{1}
     *normal_command@item C2 l25
     |cell_number:{1}
      {ignorable_leading_space: }
      *paragraph C1
       {normal_text:a }
     *normal_command@tab C2 l25
     |cell_number:{2}
      {ignorable_leading_space: }
      *paragraph C1
       {normal_text:b\\n}
   *normal_command@end C1 l26
   |text_arg:{multitable}
    *argument C4
     {ignorable_leading_space: }
     {normal_text:multitable}
     {ignorable_space_after: }
     *normal_command@c C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:comm}
       {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@float C3 l28
  |float_number:{1}
  |float_type:{f}
  |global_command_number:{1}
  |target_identifier:{g}
   *arguments_line C2
    *argument C2
     {ignorable_leading_space: }
     {normal_text:f}
    *argument C3
     {ignorable_delimiter:,}
     {normal_text:g}
     {ignorable_space_after:\\n}
   *paragraph C1
    {normal_text:In f\\n}
   *normal_command@end C1 l30
   |text_arg:{float}
    *argument C4
     {ignorable_leading_space: }
     {normal_text:float}
     {ignorable_space_after:  }
     *normal_command@c C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:comm}
       {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@flushright C3 l32
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:flushright\\n}
   *normal_command@end C1 l34
   |text_arg:{flushright}
    *argument C4
     {ignorable_leading_space: }
     {normal_text:flushright}
     {ignorable_space_after: }
     *normal_command@c C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:comm}
       {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@raggedright C3 l36
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:raggedright\\n}
   *normal_command@end C1 l38
   |text_arg:{raggedright}
    *argument C4
     {ignorable_leading_space: }
     {normal_text:raggedright}
     {ignorable_space_after: }
     *normal_command@c C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:comm}
       {ignorable_space_after:\\n}
';


$result_texis{'comments_end_lines'} = '@itemize
@item itemize it
@end itemize  @c comment itemize

@enumerate
@end enumerate @c comm

@table @asis
@item it
@end table @c table

@quotation
Quot no arg
@end quotation @c quot no arg

@group
in gr
@end group @c comm

@example
in ex
@end example @c comm

@multitable @columnfractions 0.4 0.6
@item a @tab b
@end multitable @c comm

@float f,g
In f
@end float  @c comm

@flushright
flushright
@end flushright @c comm

@raggedright
raggedright
@end raggedright @c comm
';


$result_texts{'comments_end_lines'} = 'itemize it


it

Quot no arg

in gr

in ex

a b

f, g
In f

flushright

raggedright
';

$result_errors{'comments_end_lines'} = '';

$result_floats{'comments_end_lines'} = 'f: 1
 F1: {g}
';

$result_nodes_list{'comments_end_lines'} = '';

$result_sections_list{'comments_end_lines'} = '';

$result_sectioning_root{'comments_end_lines'} = '';

$result_headings_list{'comments_end_lines'} = '';


$result_converted{'xml'}->{'comments_end_lines'} = '<itemize endspaces=" ">
<listitem><prepend>&bullet;</prepend> <para>itemize it
</para></listitem></itemize>  <!-- c comment itemize -->

<enumerate first="1" endspaces=" ">
</enumerate> <!-- c comm -->

<table commandarg="asis" endspaces=" ">
<tableentry><tableterm><item><itemformat command="asis"> it</itemformat></item>
</tableterm></tableentry></table> <!-- c table -->

<quotation endspaces=" ">
<para>Quot no arg
</para></quotation> <!-- c quot no arg -->

<group endspaces=" ">
<para>in gr
</para></group> <!-- c comm -->

<example endspaces=" ">
<pre xml:space="preserve">in ex
</pre></example> <!-- c comm -->

<multitable endspaces=" "><columnfractions line=" 0.4 0.6"><columnfraction value="0.4"></columnfraction><columnfraction value="0.6"></columnfraction></columnfractions>
<tbody><row><entry command="item"> <para>a </para></entry><entry command="tab"> <para>b
</para></entry></row></tbody></multitable> <!-- c comm -->

<float identifier="g" type="f" number="1" endspaces=" "><floattype> f</floattype><floatname>g</floatname>
<para>In f
</para></float>  <!-- c comm -->

<flushright endspaces=" ">
<para>flushright
</para></flushright> <!-- c comm -->

<raggedright endspaces=" ">
<para>raggedright
</para></raggedright> <!-- c comm -->
';

1;
