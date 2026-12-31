use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'anchor_in_empty_center'} = '*document_root C2
 *before_node_section C1
  *preamble
 *normal_command@node C7 l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@center C1 l3
   *line_arg C4
    {ignorable_leading_space: }
    *normal_command@asis C1 l3
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    *normal_command@anchor C1 l3
    |target_identifier:{toto}
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:toto}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:a\\n}
  {empty_line:\\n}
  *normal_command@center C1 l7
   *line_arg C5
    {ignorable_leading_space: }
    *normal_command@asis C1 l7
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    *normal_command@anchor C1 l7
    |target_identifier:{titi}
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:titi}
      {ignorable_delimiter:}}
    *normal_command@w C1 l7
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
';


$result_texis{'anchor_in_empty_center'} = '@node Top

@center @asis{}@anchor{toto}

a

@center @asis{}@anchor{titi}@w{}
';


$result_texts{'anchor_in_empty_center'} = '


a


';

$result_errors{'anchor_in_empty_center'} = '';

$result_nodes_list{'anchor_in_empty_center'} = '1|Top
';

$result_sections_list{'anchor_in_empty_center'} = '';

$result_sectioning_root{'anchor_in_empty_center'} = '';

$result_headings_list{'anchor_in_empty_center'} = '';


$result_converted{'info'}->{'anchor_in_empty_center'} = Encode::encode('utf-8', 'This is , produced from .


File: ,  Node: Top,  Up: (dir)

   a


Tag Table:
Node: Top27
Ref: toto61
Ref: titi67

End Tag Table


Local Variables:
coding: utf-8
End:
');

1;
