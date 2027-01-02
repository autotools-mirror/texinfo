use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'nested_multitable'} = '*document_root C1
 *before_node_section C3
  *before_beginning C1
   {empty_line:\\n}
  *preamble
  *normal_command@multitable C3 l2
  |max_columns:{2}
   *arguments_line C3
    *argument C6 l2
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:truc AAAA }
     *normal_command@ 
     {normal_text: machin}
     {ignorable_delimiter:}}
    *argument C4 l2
    |bracketed_prototype:{1}
     {ignorable_space:    }
     {ignorable_delimiter:{}
     {normal_text:bidule}
     {ignorable_delimiter:}}
    *argument C1
     {ignorable_space:\\n}
   *multitable_body C2
    *row C2
    |row_number:{1}
     *normal_command@item C3 l3
     |cell_number:{1}
      {ignorable_space:\\n}
      *normal_command@multitable C3 l4
      |max_columns:{2}
       *arguments_line C3
        *argument C4 l4
        |bracketed_prototype:{1}
         {ignorable_space: }
         {ignorable_delimiter:{}
         {normal_text:AAAA}
         {ignorable_delimiter:}}
        *argument C4 l4
        |bracketed_prototype:{1}
         {ignorable_space: }
         {ignorable_delimiter:{}
         {normal_text:machin}
         {ignorable_delimiter:}}
        *argument C1
         {ignorable_space:\\n}
       *multitable_body C1
        *row C2
        |row_number:{1}
         *normal_command@item C2 l5
         |cell_number:{1}
          {ignorable_space: }
          *paragraph C1
           {normal_text:AAAA }
         *normal_command@tab C2 l5
         |cell_number:{2}
          {ignorable_space: }
          *paragraph C1
           {normal_text:machin\\n}
       *normal_command@end C1 l6
       |text_arg:{multitable}
        *argument C3
         {ignorable_space: }
         {normal_text:multitable}
         {ignorable_space:\\n}
      {spaces_before_paragraph: }
     *normal_command@tab C2 l7
     |cell_number:{2}
      {ignorable_space: }
      *paragraph C1
       {normal_text:bidule\\n}
    *row C2
    |row_number:{2}
     *normal_command@item C2 l8
     |cell_number:{1}
      {ignorable_space: }
      *paragraph C1
       {normal_text:other item }
     *normal_command@tab C2 l8
     |cell_number:{2}
      {ignorable_space: }
      *paragraph C1
       {normal_text:in tab\\n}
   *normal_command@end C1 l9
   |text_arg:{multitable}
    *argument C3
     {ignorable_space: }
     {normal_text:multitable}
     {ignorable_space:\\n}
';


$result_texis{'nested_multitable'} = '
@multitable {truc AAAA @  machin}    {bidule}
@item
@multitable {AAAA} {machin}
@item AAAA @tab machin
@end multitable
 @tab bidule
@item other item @tab in tab
@end multitable
';


$result_texts{'nested_multitable'} = 'AAAA machin
bidule
other item in tab
';

$result_errors{'nested_multitable'} = '';

$result_nodes_list{'nested_multitable'} = '';

$result_sections_list{'nested_multitable'} = '';

$result_sectioning_root{'nested_multitable'} = '';

$result_headings_list{'nested_multitable'} = '';


$result_converted{'plaintext'}->{'nested_multitable'} = 'AAAA   machin        bidule
other item           in tab
';

1;
