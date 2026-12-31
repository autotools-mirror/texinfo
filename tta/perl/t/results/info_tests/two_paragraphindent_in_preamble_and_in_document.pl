use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'two_paragraphindent_in_preamble_and_in_document'} = '*document_root C5
 *before_node_section C3
  *preamble C6
   *normal_command@copying C5 l1
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *paragraph C1
     {normal_text:In copying.\\n}
    {empty_line:\\n}
    *paragraph C1
     {normal_text:Copying second para.\\n}
    *normal_command@end C1 l5
    |text_arg:{copying}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:copying}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@paragraphindent C1 l7
   |global_command_number:{1}
   |misc_args:A{1}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:1}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@paragraphindent C1 l9
   |global_command_number:{2}
   |misc_args:A{6}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:6}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:After two paragraphindent.\\n}
  {empty_line:\\n}
 *normal_command@node C1 l13 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C10 l14 {test @@paragraphindent in preamble effect in preamble}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C5
    {ignorable_leading_space: }
    {normal_text:test }
    *normal_command@@
    {normal_text:paragraphindent in preamble effect in preamble}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:First para.\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:Second para.\\n}
  {empty_line:\\n}
  *normal_command@paragraphindent C1 l20
  |global_command_number:{3}
  |misc_args:A{3}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:3}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:Third para after third paragraphindent.\\n}
  {empty_line:\\n}
 *normal_command@bye C1
  *argument C1
   {ignorable_leading_space:\\n}
 *after_end C1
  {raw:\\n}
';


$result_texis{'two_paragraphindent_in_preamble_and_in_document'} = '@copying
In copying.

Copying second para.
@end copying

@paragraphindent 1

@paragraphindent 6

After two paragraphindent.

@node Top
@top test @@paragraphindent in preamble effect in preamble

First para.

Second para.

@paragraphindent 3

Third para after third paragraphindent.

@bye

';


$result_texts{'two_paragraphindent_in_preamble_and_in_document'} = '


After two paragraphindent.

test @paragraphindent in preamble effect in preamble
****************************************************

First para.

Second para.


Third para after third paragraphindent.

';

$result_errors{'two_paragraphindent_in_preamble_and_in_document'} = '';

$result_nodes_list{'two_paragraphindent_in_preamble_and_in_document'} = '1|Top
 associated_section: test @@paragraphindent in preamble effect in preamble
 associated_title_command: test @@paragraphindent in preamble effect in preamble
';

$result_sections_list{'two_paragraphindent_in_preamble_and_in_document'} = '1|test @@paragraphindent in preamble effect in preamble
 associated_anchor_command: Top
 associated_node: Top
';

$result_sectioning_root{'two_paragraphindent_in_preamble_and_in_document'} = 'level: -1
list:
 1|test @@paragraphindent in preamble effect in preamble
';

$result_headings_list{'two_paragraphindent_in_preamble_and_in_document'} = '';


$result_converted{'info'}->{'two_paragraphindent_in_preamble_and_in_document'} = Encode::encode('utf-8', 'This is , produced from .

In copying.

      Copying second para.

      After two paragraphindent.


File: ,  Node: Top,  Up: (dir)

test @paragraphindent in preamble effect in preamble
****************************************************

First para.

      Second para.

   Third para after third paragraphindent.


Tag Table:
Node: Top102

End Tag Table


Local Variables:
coding: utf-8
End:
');

1;
