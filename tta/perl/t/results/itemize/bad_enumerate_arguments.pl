use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'bad_enumerate_arguments'} = '*document_root C1
 *before_node_section C10
  *preamble
  *normal_command@enumerate C2 l1
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {normal_text:a b}
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l2
   |text_arg:{enumerate}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:enumerate}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@enumerate C2 l4
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {normal_text:!}
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l5
   |text_arg:{enumerate}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:enumerate}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@enumerate C2 l7
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@code C1 l7
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:a}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l8
   |text_arg:{enumerate}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:enumerate}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@enumerate C2 l10
   *arguments_line C1
    *argument C4
     {ignorable_leading_space: }
     {normal_text:a}
     *normal_command@@
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l11
   |text_arg:{enumerate}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:enumerate}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@enumerate C2 l13
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {normal_text:a0}
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l14
   |text_arg:{enumerate}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:enumerate}
     {ignorable_leading_space:\\n}
';


$result_texis{'bad_enumerate_arguments'} = '@enumerate a b
@end enumerate

@enumerate !
@end enumerate

@enumerate @code{a}
@end enumerate

@enumerate a@@
@end enumerate

@enumerate a0
@end enumerate
';


$result_texts{'bad_enumerate_arguments'} = '



';

$result_errors{'bad_enumerate_arguments'} = '* E l1|bad argument to @enumerate
 bad argument to @enumerate

* E l4|bad argument to @enumerate
 bad argument to @enumerate

* E l7|bad argument to @enumerate
 bad argument to @enumerate

* E l10|superfluous argument to @enumerate
 superfluous argument to @enumerate

* E l13|bad argument to @enumerate
 bad argument to @enumerate

';

$result_nodes_list{'bad_enumerate_arguments'} = '';

$result_sections_list{'bad_enumerate_arguments'} = '';

$result_sectioning_root{'bad_enumerate_arguments'} = '';

$result_headings_list{'bad_enumerate_arguments'} = '';

1;
