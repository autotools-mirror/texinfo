use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'commands_in_flushright'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@flushright C26 l1
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@group C3 l3
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *paragraph C1
     {normal_text:in group\\n}
    *normal_command@end C1 l5
    |text_arg:{group}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:group}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@quotation C3 l7
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {normal_text:type}
      {ignorable_leading_space:\\n}
    *paragraph C1
     {normal_text:in quotation\\n}
    *normal_command@end C1 l9
    |text_arg:{quotation}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:quotation}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@enumerate C4 l11
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *normal_command@item C3 l12
    |item_number:{1}
     {ignorable_leading_space: }
     *paragraph C1
      {normal_text:item\\n}
     {empty_line:\\n}
    *normal_command@item C2 l14
    |item_number:{2}
     {ignorable_leading_space: }
     *paragraph C1
      {normal_text:other item\\n}
    *normal_command@end C1 l15
    |text_arg:{enumerate}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:enumerate}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@table C3 l17
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      *normal_command@emph l17
      {ignorable_leading_space:\\n}
    *table_entry C2
     *table_term C2
      *normal_command@item C1 l18
       *argument C3
        {ignorable_leading_space: }
        {normal_text:table item}
        {ignorable_leading_space:\\n}
      *normal_command@itemx C1 l19
       *argument C3
        {ignorable_leading_space: }
        {normal_text:table itemx}
        {ignorable_leading_space:\\n}
     *table_definition C3
      *paragraph C1
       {normal_text:Table text\\n}
      {empty_line:\\n}
      *paragraph C1
       {normal_text:Text.\\n}
    *normal_command@end C1 l23
    |text_arg:{table}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:table}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@multitable C3 l25
   |max_columns:{2}
    *arguments_line C1
     *argument C2
      {ignorable_leading_space: }
      *normal_command@columnfractions C1 l25
      |misc_args:A{0.5|0.5}
       *argument C3
        {ignorable_leading_space: }
        {normal_text:0.5 0.5}
        {ignorable_leading_space:\\n}
    *multitable_body C2
     *row C2
     |row_number:{1}
      *normal_command@item C2 l26
      |cell_number:{1}
       {ignorable_leading_space: }
       *paragraph C1
        {normal_text:col1 }
      *normal_command@tab C2 l26
      |cell_number:{2}
       {ignorable_leading_space: }
       *paragraph C1
        {normal_text:col2\\n}
     *row C2
     |row_number:{2}
      *normal_command@item C4 l27
      |cell_number:{1}
       {ignorable_leading_space: }
       *paragraph C1
        {normal_text:text\\n}
       {empty_line:\\n}
       *paragraph C1
        {normal_text:in multitable\\n}
      *normal_command@tab C3 l30
      |cell_number:{2}
       {ignorable_leading_space: \\n}
       {empty_line:\\n}
       *paragraph C1
        {normal_text:text col2\\n}
    *normal_command@end C1 l33
    |text_arg:{multitable}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:multitable}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@float C7 l35
   |float_number:{1}
   |float_type:{label}
   |global_command_number:{1}
   |target_identifier:{type}
    *arguments_line C2
     *argument C2
      {ignorable_leading_space: }
      {normal_text:label}
     *argument C4
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {normal_text:type}
      {ignorable_leading_space:\\n}
    {empty_line:\\n}
    *paragraph C1
     {normal_text:in float\\n}
    {empty_line:\\n}
    *normal_command@caption C1 l39
     *argument C3
      {ignorable_delimiter:{}
      *paragraph C1
       {normal_text:in caption}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
    *normal_command@end C1 l40
    |text_arg:{float}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:float}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *paragraph C1
    {normal_text:Sp:\\n}
   *normal_command@sp C1 l43
   |misc_args:A{2}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:2}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@smallexample C3 l45
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *preformatted C1
     {normal_text:in example\\n}
    *normal_command@end C1 l47
    |text_arg:{smallexample}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:smallexample}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@format C3 l49
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *preformatted C1
     {normal_text:in format\\n}
    *normal_command@end C1 l51
    |text_arg:{format}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:format}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@flushleft C3 l53
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *paragraph C1
     {normal_text:in flushleft\\n}
    *normal_command@end C1 l55
    |text_arg:{flushleft}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:flushleft}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@center C1 l57
    *argument C3
     {ignorable_leading_space: }
     {normal_text:in center}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@end C1 l59
   |text_arg:{flushright}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:flushright}
     {ignorable_leading_space:\\n}
';


$result_texis{'commands_in_flushright'} = '@flushright

@group
in group
@end group

@quotation type
in quotation
@end quotation

@enumerate
@item item

@item other item
@end enumerate

@table @emph
@item table item
@itemx table itemx
Table text

Text.
@end table

@multitable @columnfractions 0.5 0.5
@item col1 @tab col2
@item text

in multitable
@tab 

text col2
@end multitable

@float label, type

in float

@caption{in caption}
@end float

Sp:
@sp 2

@smallexample
in example
@end smallexample

@format
in format
@end format

@flushleft
in flushleft
@end flushleft

@center in center

@end flushright
';


$result_texts{'commands_in_flushright'} = '
in group

type
in quotation

1. item

2. other item

table item
table itemx
Table text

Text.

col1 col2
text

in multitable

text col2

label, type

in float


Sp:



in example

in format

in flushleft

in center

';

$result_errors{'commands_in_flushright'} = '';

$result_floats{'commands_in_flushright'} = 'label: 1
 F1: {type}
  C: in caption
';

$result_nodes_list{'commands_in_flushright'} = '';

$result_sections_list{'commands_in_flushright'} = '';

$result_sectioning_root{'commands_in_flushright'} = '';

$result_headings_list{'commands_in_flushright'} = '';


$result_converted{'plaintext'}->{'commands_in_flushright'} = '                                                               in group

     type:                                                            in quotation

  1.                                                                    item

  2.                                                              other item

_table item_
_table itemx_
                                                             Table text

                                                                  Text.

                             col1                                 col2
                             text                            text col2

                    in multitable

in float

label 1: in caption

                                                                    Sp:


     in example

in format

in flushleft

                               in center

';


$result_converted{'html_text'}->{'commands_in_flushright'} = '<div class="flushright">
<div class="group"><p class="flushright-paragraph">in group
</p></div>
<blockquote class="quotation">
<p class="flushright-paragraph"><b class="b">type:</b> in quotation
</p></blockquote>

<ol class="enumerate">
<li> item

</li><li> other item
</li></ol>

<dl class="table">
<dt><em class="emph">table item</em></dt>
<dt><em class="emph">table itemx</em></dt>
<dd><p class="flushright-paragraph">Table text
</p>
<p class="flushright-paragraph">Text.
</p></dd>
</dl>

<table class="multitable">
<tbody><tr><td width="50%">col1</td><td width="50%">col2</td></tr>
<tr><td width="50%">text

<p class="flushright-paragraph">in multitable
</p></td><td width="50%">text col2</td></tr>
</tbody>
</table>

<div class="float" id="type">

<p>in float
</p>
<div class="caption"><p><strong class="strong">label 1: </strong>in caption</p></div></div>
<p class="flushright-paragraph">Sp:
</p><br>
<br>

<div class="example smallexample">
<pre class="example-preformatted">in example
</pre></div>

<div class="format">
<pre class="format-preformatted">in format
</pre></div>

<div class="flushleft"><p class="flushleft-paragraph">in flushleft
</p></div>
<div class="center">in center
</div>
</div>';

1;
