use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'multitable_images'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@multitable C3 l1
  |max_columns:{2}
   *arguments_line C1
    *argument C5
     {ignorable_leading_space: }
     *bracketed_arg C1 l1
      {normal_text:aaaaaaaaaaaaaaaaaaaaaaa}
     {normal_text: }
     *bracketed_arg C1 l1
      {normal_text:bbbbbbbbbbbbbbbbbbb}
     {ignorable_leading_space:\\n}
   *multitable_body C2
    *row C2
    |row_number:{1}
     *normal_command@item C6 l2
     |cell_number:{1}
      {ignorable_leading_space:\\n}
      *normal_command@image C1 l3
      |input_encoding_name:{utf-8}
       *argument C3
        {ignorable_delimiter:{}
        {normal_text:figure}
        {ignorable_delimiter:}}
      {normal_text:\\n}
      {empty_line:\\n}
      *paragraph C5
       {normal_text:AA }
       *normal_command@image C1 l5
       |input_encoding_name:{utf-8}
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:figure}
         {ignorable_delimiter:}}
       {normal_text: BB }
       *normal_command@image C1 l5
       |input_encoding_name:{utf-8}
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:figure}
         {ignorable_delimiter:}}
       {normal_text: CC\\n}
      {empty_line:\\n}
     *normal_command@tab C8 l7
     |cell_number:{2}
      {ignorable_leading_space:\\n}
      *paragraph C1
       {normal_text:Col2\\n}
      {empty_line:\\n}
      *normal_command@image C1 l10
      |input_encoding_name:{utf-8}
       *argument C3
        {ignorable_delimiter:{}
        {normal_text:figure}
        {ignorable_delimiter:}}
      {normal_text:\\n}
      {empty_line:\\n}
      *paragraph C5
       {normal_text:2A }
       *normal_command@image C1 l12
       |input_encoding_name:{utf-8}
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:figure}
         {ignorable_delimiter:}}
       {normal_text: 2B }
       *normal_command@image C1 l12
       |input_encoding_name:{utf-8}
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:figure}
         {ignorable_delimiter:}}
       {normal_text: 2C\\n}
      {empty_line:\\n}
    *row C2
    |row_number:{2}
     *normal_command@item C8 l14
     |cell_number:{1}
      {ignorable_leading_space:\\n}
      *paragraph C1
       {normal_text:Quoted img\\n}
      {empty_line:\\n}
      *normal_command@image C5 l17
      |input_encoding_name:{utf-8}
       *argument C2
        {ignorable_delimiter:{}
        {normal_text:figure}
       *argument C2
        {ignorable_delimiter:,}
        {ignorable_leading_space: }
       *argument C2
        {ignorable_delimiter:,}
        {ignorable_leading_space: }
       *argument C2
        {ignorable_delimiter:,}
        {ignorable_leading_space: }
       *argument C3
        {ignorable_delimiter:,}
        {normal_text:txt}
        {ignorable_delimiter:}}
      {normal_text:\\n}
      {empty_line:\\n}
      *paragraph C5
       {normal_text:ZZ }
       *normal_command@image C5 l19
       |input_encoding_name:{utf-8}
        *argument C2
         {ignorable_delimiter:{}
         {normal_text:figure}
        *argument C2
         {ignorable_delimiter:,}
         {ignorable_leading_space: }
        *argument C2
         {ignorable_delimiter:,}
         {ignorable_leading_space: }
        *argument C2
         {ignorable_delimiter:,}
         {ignorable_leading_space: }
        *argument C3
         {ignorable_delimiter:,}
         {normal_text:txt}
         {ignorable_delimiter:}}
       {normal_text: YY }
       *normal_command@image C5 l19
       |input_encoding_name:{utf-8}
        *argument C2
         {ignorable_delimiter:{}
         {normal_text:figure}
        *argument C2
         {ignorable_delimiter:,}
         {ignorable_leading_space: }
        *argument C2
         {ignorable_delimiter:,}
         {ignorable_leading_space: }
        *argument C2
         {ignorable_delimiter:,}
         {ignorable_leading_space: }
        *argument C3
         {ignorable_delimiter:,}
         {normal_text:txt}
         {ignorable_delimiter:}}
       {normal_text: TT\\n}
      {empty_line:\\n}
     *normal_command@tab C7 l21
     |cell_number:{2}
      {ignorable_leading_space:\\n}
      *paragraph C1
       {normal_text:Col2 quoted\\n}
      {empty_line:\\n}
      *normal_command@image C5 l24
      |input_encoding_name:{utf-8}
       *argument C2
        {ignorable_delimiter:{}
        {normal_text:figure}
       *argument C2
        {ignorable_delimiter:,}
        {ignorable_leading_space: }
       *argument C2
        {ignorable_delimiter:,}
        {ignorable_leading_space: }
       *argument C2
        {ignorable_delimiter:,}
        {ignorable_leading_space: }
       *argument C3
        {ignorable_delimiter:,}
        {normal_text:txt}
        {ignorable_delimiter:}}
      {normal_text:\\n}
      {empty_line:\\n}
      *paragraph C5
       {normal_text:2Z }
       *normal_command@image C5 l26
       |input_encoding_name:{utf-8}
        *argument C2
         {ignorable_delimiter:{}
         {normal_text:figure}
        *argument C2
         {ignorable_delimiter:,}
         {ignorable_leading_space: }
        *argument C2
         {ignorable_delimiter:,}
         {ignorable_leading_space: }
        *argument C2
         {ignorable_delimiter:,}
         {ignorable_leading_space: }
        *argument C3
         {ignorable_delimiter:,}
         {normal_text:txt}
         {ignorable_delimiter:}}
       {normal_text: 2Y }
       *normal_command@image C5 l26
       |input_encoding_name:{utf-8}
        *argument C2
         {ignorable_delimiter:{}
         {normal_text:figure}
        *argument C2
         {ignorable_delimiter:,}
         {ignorable_leading_space: }
        *argument C2
         {ignorable_delimiter:,}
         {ignorable_leading_space: }
        *argument C2
         {ignorable_delimiter:,}
         {ignorable_leading_space: }
        *argument C3
         {ignorable_delimiter:,}
         {normal_text:txt}
         {ignorable_delimiter:}}
       {normal_text: 2T\\n}
   *normal_command@end C1 l27
   |text_arg:{multitable}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:multitable}
     {ignorable_leading_space:\\n}
';


$result_texis{'multitable_images'} = '@multitable {aaaaaaaaaaaaaaaaaaaaaaa} {bbbbbbbbbbbbbbbbbbb}
@item
@image{figure}

AA @image{figure} BB @image{figure} CC

@tab
Col2

@image{figure}

2A @image{figure} 2B @image{figure} 2C

@item
Quoted img

@image{figure, , , ,txt}

ZZ @image{figure, , , ,txt} YY @image{figure, , , ,txt} TT

@tab
Col2 quoted

@image{figure, , , ,txt}

2Z @image{figure, , , ,txt} 2Y @image{figure, , , ,txt} 2T
@end multitable
';


$result_texts{'multitable_images'} = 'figure

AA figure BB figure CC

Col2

figure

2A figure 2B figure 2C

Quoted img

figure

ZZ figure YY figure TT

Col2 quoted

figure

2Z figure 2Y figure 2T
';

$result_errors{'multitable_images'} = '';

$result_nodes_list{'multitable_images'} = '';

$result_sections_list{'multitable_images'} = '';

$result_sectioning_root{'multitable_images'} = '';

$result_headings_list{'multitable_images'} = '';


$result_converted{'info'}->{'multitable_images'} = Encode::encode('utf-8', 'This is , produced from .

  1  A  B                 Col2
  2  C  D                 
  3  E  F                   1  A  B  
                            2  C  D
AA   1  A  B                3  E  F
  2  C  D                 
  3  E  F BB   1  A  B    2A   1  A  B  
  2  C  D                   2  C  D
  3  E  F CC                3  E  F 2B   1  A  B  
                            2  C  D
                            3  E  F 2C
                          
Quoted img                Col2 quoted
                          
 [image src="figure.txt" text="  1  A  B  
  2  C  D
  3  E  F" ]                        [image src="figure.txt" text="  1  A  B  
  2  C  D
  3  E  F" ]
                          
ZZ  [image src="figure.txt" text="  1  A  B  
  2  C  D
  3  E  F" ] YY  [image src="figure.txt" text="  1  A  B  
  2  C  D
  3  E  F" ] TT          2Z  [image src="figure.txt" text="  1  A  B  
  2  C  D
  3  E  F" ] 2Y  [image src="figure.txt" text="  1  A  B  
  2  C  D
  3  E  F" ] 2T


Tag Table:

End Tag Table


Local Variables:
coding: utf-8
End:
');

$result_converted_errors{'info'}->{'multitable_images'} = '* W |document without nodes
 warning: document without nodes

';

1;
