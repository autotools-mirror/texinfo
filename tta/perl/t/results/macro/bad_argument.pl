use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'bad_argument'} = '*document_root C1
 *before_node_section C1
  *preamble C7
   *normal_command@macro C3 l1
    *arguments_line C1
     *line_following_arg C1
      {raw:\\n}
    {raw:in macro\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@rmacro C3 l5
   |macro_name:{abar}
    *arguments_line C2
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:abar}
      {ignorable_space_after: }
     *line_following_arg C1
      {ignorable_delimiter:aaa\\n}
    {raw:in\\n}
    *normal_command@end C1 l7
    |text_arg:{rmacro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:rmacro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l9
   |macro_name:{aftername}
    *arguments_line C2
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:aftername}
      {ignorable_space_after: }
     *line_following_arg C5
      {ignorable_delimiter:{}
      {raw:ggg}
      {ignorable_delimiter:}}
      {ignorable_space_after: }
      {ignorable_delimiter:more  \\n}
    {raw:in macro\\n}
    *normal_command@end C1 l11
    |text_arg:{macro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l13
    *arguments_line C1
     *line_following_arg C1
      {raw: #badname\\n}
    {raw:in #\\n}
    *normal_command@end C1 l15
    |text_arg:{macro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
';


$result_texis{'bad_argument'} = '@macro
in macro
@end macro

@rmacro abar aaa
in
@end rmacro

@macro aftername {ggg} more  
in macro
@end macro

@macro #badname
in #
@end macro
';


$result_texts{'bad_argument'} = '


';

$result_errors{'bad_argument'} = '* E l1|@macro requires a name
 @macro requires a name

* E l5|bad syntax for @rmacro argument: aaa
 bad syntax for @rmacro argument: aaa

* E l9|bad syntax for @macro argument: more  
 bad syntax for @macro argument: more  

* E l13|@macro requires a name
 @macro requires a name

';

$result_nodes_list{'bad_argument'} = '';

$result_sections_list{'bad_argument'} = '';

$result_sectioning_root{'bad_argument'} = '';

$result_headings_list{'bad_argument'} = '';

1;
