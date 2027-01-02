use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'fullwidth_in_prototype'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@multitable C3 l1
  |max_columns:{3}
   *arguments_line C4
    *argument C4 l1
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:éééé éééé éééé éééé}
     {ignorable_delimiter:}}
    *argument C4 l1
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:xxxx xxxx xxxx xxxx}
     {ignorable_delimiter:}}
    *argument C4 l1
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:人人 人人 人人 人人}
     {ignorable_delimiter:}}
    *argument C1
     {ignorable_space:\\n}
   *multitable_body C1
    *row C3
    |row_number:{1}
     *normal_command@item C2 l2
     |cell_number:{1}
      {ignorable_space:\\n}
      *paragraph C6
       {normal_text:aaa aà aaa aa aaa aa\\n}
       {normal_text:aaa aà aaa aa aaa aa\\n}
       {normal_text:aaa aà aaa aa aaa aa\\n}
       {normal_text:aaa aà aaa aa aaa aa\\n}
       {normal_text:aaa aà aaa aa aaa aa\\n}
       {normal_text:aaa aà aaa aa aaa aa\\n}
     *normal_command@tab C2 l9
     |cell_number:{2}
      {ignorable_space:\\n}
      *paragraph C6
       {normal_text:aaa aà aaa aa aaa aa\\n}
       {normal_text:aaa aà aaa aa aaa aa\\n}
       {normal_text:aaa aà aaa aa aaa aa\\n}
       {normal_text:aaa aà aaa aa aaa aa\\n}
       {normal_text:aaa aà aaa aa aaa aa\\n}
       {normal_text:aaa aà aaa aa aaa aa\\n}
     *normal_command@tab C2 l16
     |cell_number:{3}
      {ignorable_space:\\n}
      *paragraph C6
       {normal_text:aaa aà aaa aa aaa aa\\n}
       {normal_text:aaa aà aaa aa aaa aa\\n}
       {normal_text:aaa aà aaa aa aaa aa\\n}
       {normal_text:aaa aà aaa aa aaa aa\\n}
       {normal_text:aaa aà aaa aa aaa aa\\n}
       {normal_text:aaa aà aaa aa aaa aa\\n}
   *normal_command@end C1 l23
   |text_arg:{multitable}
    *argument C3
     {ignorable_space: }
     {normal_text:multitable}
     {ignorable_space:\\n}
';


$result_texis{'fullwidth_in_prototype'} = '@multitable {éééé éééé éééé éééé} {xxxx xxxx xxxx xxxx} {人人 人人 人人 人人}
@item
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
@tab
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
@tab
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
@end multitable
';


$result_texts{'fullwidth_in_prototype'} = 'aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
';

$result_errors{'fullwidth_in_prototype'} = '';

$result_nodes_list{'fullwidth_in_prototype'} = '';

$result_sections_list{'fullwidth_in_prototype'} = '';

$result_sectioning_root{'fullwidth_in_prototype'} = '';

$result_headings_list{'fullwidth_in_prototype'} = '';


$result_converted{'plaintext'}->{'fullwidth_in_prototype'} = 'aaa aà aaa aa aaa     aaa aà aaa aa aaa     aaa aà aaa aa aaa
aa aaa aà aaa aa      aa aaa aà aaa aa      aa aaa aà aaa aa
aaa aa aaa aà aaa     aaa aa aaa aà aaa     aaa aa aaa aà aaa
aa aaa aa aaa aà      aa aaa aa aaa aà      aa aaa aa aaa aà
aaa aa aaa aa aaa     aaa aa aaa aa aaa     aaa aa aaa aa aaa
aà aaa aa aaa aa      aà aaa aa aaa aa      aà aaa aa aaa aa
aaa aà aaa aa aaa     aaa aà aaa aa aaa     aaa aà aaa aa aaa
aa                    aa                    aa
';


$result_converted{'html_text'}->{'fullwidth_in_prototype'} = '<table class="multitable">
<tbody><tr><td>aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa</td><td>aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa</td><td>aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa</td></tr>
</tbody>
</table>
';


$result_converted{'xml'}->{'fullwidth_in_prototype'} = '<multitable endspaces=" "><columnprototypes><columnprototype bracketed="on"> éééé éééé éééé éééé</columnprototype><columnprototype bracketed="on"> xxxx xxxx xxxx xxxx</columnprototype><columnprototype bracketed="on"> 人人 人人 人人 人人</columnprototype>
</columnprototypes>
<tbody><row><entry command="item">
<para>aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
</para></entry><entry command="tab">
<para>aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
</para></entry><entry command="tab">
<para>aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
aaa aà aaa aa aaa aa
</para></entry></row></tbody></multitable>
';

1;
