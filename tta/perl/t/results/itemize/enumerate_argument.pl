use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'enumerate_argument'} = '*document_root C1
 *before_node_section C8
  *preamble
  *normal_command@enumerate C2 l1
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {normal_text:1}
     {ignorable_space_after:\\n}
   *normal_command@end C1 l2
   |text_arg:{enumerate}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:enumerate}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@enumerate C2 l4
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {normal_text:A}
     *normal_command@c C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:comment}
       {ignorable_space_after:\\n}
   *normal_command@end C1 l5
   |text_arg:{enumerate}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:enumerate}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@enumerate C2 l7
   *arguments_line C1
    *argument C4
     {ignorable_leading_space: }
     {normal_text:z}
     {ignorable_space_after: }
     *normal_command@c C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:comment}
       {ignorable_space_after:\\n}
   *normal_command@end C1 l8
   |text_arg:{enumerate}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:enumerate}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@enumerate C2 l10
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {normal_text:0}
     {ignorable_space_after:\\n}
   *normal_command@end C1 l11
   |text_arg:{enumerate}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:enumerate}
     {ignorable_space_after:\\n}
';


$result_texis{'enumerate_argument'} = '@enumerate 1
@end enumerate

@enumerate A@c comment
@end enumerate

@enumerate z @c comment
@end enumerate

@enumerate 0
@end enumerate
';


$result_texts{'enumerate_argument'} = '


';

$result_errors{'enumerate_argument'} = '';

$result_nodes_list{'enumerate_argument'} = '';

$result_sections_list{'enumerate_argument'} = '';

$result_sectioning_root{'enumerate_argument'} = '';

$result_headings_list{'enumerate_argument'} = '';


$result_converted{'plaintext'}->{'enumerate_argument'} = '';


$result_converted{'html_text'}->{'enumerate_argument'} = '


';


$result_converted{'xml'}->{'enumerate_argument'} = '<enumerate first="1" endspaces=" "><enumeratefirst> 1</enumeratefirst>
</enumerate>

<enumerate first="A" endspaces=" "><enumeratefirst> A</enumeratefirst><!-- c comment -->
</enumerate>

<enumerate first="z" endspaces=" "><enumeratefirst> z </enumeratefirst><!-- c comment -->
</enumerate>

<enumerate first="0" endspaces=" "><enumeratefirst> 0</enumeratefirst>
</enumerate>
';

1;
