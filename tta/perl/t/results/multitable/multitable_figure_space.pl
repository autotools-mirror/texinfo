use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'multitable_figure_space'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@multitable C3 l1
  |max_columns:{2}
   *arguments_line C3
    *argument C4 l1
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:999999999}
     {ignorable_delimiter:}}
    *argument C4 l1
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx}
     {ignorable_delimiter:}}
    *argument C1
     {ignorable_space:\\n}
   *multitable_body C3
    *row C2
    |row_number:{1}
     *normal_command@item C2 l2
     |cell_number:{1}
      {ignorable_space: }
      *paragraph C1
       {normal_text:   55 }
     *normal_command@tab C2 l2
     |cell_number:{2}
      {ignorable_space: }
      *paragraph C1
       {normal_text:explanation\\n}
    *row C2
    |row_number:{2}
     *normal_command@item C2 l3
     |cell_number:{1}
      {ignorable_space: }
      *paragraph C1
       {normal_text:  535 }
     *normal_command@tab C2 l3
     |cell_number:{2}
      {ignorable_space: }
      *paragraph C1
       {normal_text:explanation\\n}
    *row C2
    |row_number:{3}
     *normal_command@item C2 l4
     |cell_number:{1}
      {ignorable_space: }
      *paragraph C1
       {normal_text:49303 }
     *normal_command@tab C2 l4
     |cell_number:{2}
      {ignorable_space: }
      *paragraph C1
       {normal_text:explanation\\n}
   *normal_command@end C1 l5
   |text_arg:{multitable}
    *argument C3
     {ignorable_space: }
     {normal_text:multitable}
     {ignorable_space:\\n}
';


$result_texis{'multitable_figure_space'} = '@multitable {999999999} {xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx}
@item    55 @tab explanation
@item   535 @tab explanation
@item 49303 @tab explanation
@end multitable
';


$result_texts{'multitable_figure_space'} = '   55 explanation
  535 explanation
49303 explanation
';

$result_errors{'multitable_figure_space'} = '';

$result_nodes_list{'multitable_figure_space'} = '';

$result_sections_list{'multitable_figure_space'} = '';

$result_sectioning_root{'multitable_figure_space'} = '';

$result_headings_list{'multitable_figure_space'} = '';


$result_converted{'plaintext'}->{'multitable_figure_space'} = '   55       explanation
  535       explanation
49303       explanation
';


$result_converted{'html_text'}->{'multitable_figure_space'} = '<table class="multitable">
<tbody><tr><td>   55</td><td>explanation</td></tr>
<tr><td>  535</td><td>explanation</td></tr>
<tr><td>49303</td><td>explanation</td></tr>
</tbody>
</table>
';


$result_converted{'xml'}->{'multitable_figure_space'} = '<multitable endspaces=" "><columnprototypes><columnprototype bracketed="on"> 999999999</columnprototype><columnprototype bracketed="on"> xxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxxx</columnprototype>
</columnprototypes>
<tbody><row><entry command="item"> <para>   55 </para></entry><entry command="tab"> <para>explanation
</para></entry></row><row><entry command="item"> <para>  535 </para></entry><entry command="tab"> <para>explanation
</para></entry></row><row><entry command="item"> <para>49303 </para></entry><entry command="tab"> <para>explanation
</para></entry></row></tbody></multitable>
';

1;
