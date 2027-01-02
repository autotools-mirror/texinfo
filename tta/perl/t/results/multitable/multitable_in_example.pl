use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'multitable_in_example'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@example C3 l1
   *arguments_line C1
    *argument C1
     {ignorable_space:\\n}
   *normal_command@multitable C3 l2
   |max_columns:{2}
    *arguments_line C3
     *argument C4 l2
     |bracketed_prototype:{1}
      {ignorable_space: }
      {ignorable_delimiter:{}
      {normal_text:AAA}
      {ignorable_delimiter:}}
     *argument C4 l2
     |bracketed_prototype:{1}
      {ignorable_space:  }
      {ignorable_delimiter:{}
      {normal_text:BBB}
      {ignorable_delimiter:}}
     *argument C1
      {ignorable_space:\\n}
    *multitable_body C2
     *row C2
     |row_number:{1}
      *normal_command@item C1 l3
      |cell_number:{1}
       *preformatted C2
        {ignorable_space: }
        {normal_text:truc }
      *normal_command@tab C1 l3
      |cell_number:{2}
       *preformatted C2
        {ignorable_space: }
        {normal_text:bidule example\\n}
     *row C2
     |row_number:{2}
      *normal_command@item C1 l4
      |cell_number:{1}
       *preformatted C5
        {ignorable_space: }
        {normal_text:begin item example\\n}
        {empty_line:\\n}
        {normal_text:new paragraph in item. example\\n}
        {empty_line:\\n}
      *normal_command@tab C1 l8
      |cell_number:{2}
       *preformatted C4
        {ignorable_space: }
        {normal_text:begin tab example\\n}
        {empty_line:\\n}
        {normal_text:new paragraph in tab. example\\n}
    *normal_command@end C1 l11
    |text_arg:{multitable}
     *argument C3
      {ignorable_space: }
      {normal_text:multitable}
      {ignorable_space:\\n}
   *normal_command@end C1 l12
   |text_arg:{example}
    *argument C2
     {ignorable_space: }
     {normal_text:example}
';


$result_texis{'multitable_in_example'} = '@example
@multitable {AAA}  {BBB}
@item truc @tab bidule example
@item begin item example

new paragraph in item. example

@tab begin tab example

new paragraph in tab. example
@end multitable
@end example';


$result_texts{'multitable_in_example'} = 'truc bidule example
begin item example

new paragraph in item. example

begin tab example

new paragraph in tab. example
';

$result_errors{'multitable_in_example'} = '';

$result_nodes_list{'multitable_in_example'} = '';

$result_sections_list{'multitable_in_example'} = '';

$result_sectioning_root{'multitable_in_example'} = '';

$result_headings_list{'multitable_in_example'} = '';


$result_converted{'plaintext'}->{'multitable_in_example'} = '     truc  bidule example
     begin item examplebegin tab example
           
     new paragraph in item. examplenew paragraph in tab. example

';


$result_converted{'html_text'}->{'multitable_in_example'} = '<div class="example">
<table class="multitable">
<tbody><tr><td><pre class="example-preformatted">truc</pre></td><td><pre class="example-preformatted">bidule example</pre></td></tr>
<tr><td><pre class="example-preformatted">begin item example

new paragraph in item. example</pre></td><td><pre class="example-preformatted">begin tab example

new paragraph in tab. example</pre></td></tr>
</tbody>
</table>
</div>
';


$result_converted{'xml'}->{'multitable_in_example'} = '<example endspaces=" ">
<multitable endspaces=" "><columnprototypes><columnprototype bracketed="on"> AAA</columnprototype><columnprototype bracketed="on">  BBB</columnprototype>
</columnprototypes>
<tbody><row><entry command="item"><pre xml:space="preserve"> truc </pre></entry><entry command="tab"><pre xml:space="preserve"> bidule example
</pre></entry></row><row><entry command="item"><pre xml:space="preserve"> begin item example

new paragraph in item. example

</pre></entry><entry command="tab"><pre xml:space="preserve"> begin tab example

new paragraph in tab. example
</pre></entry></row></tbody></multitable>
</example>';

1;
