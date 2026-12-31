use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'bad_beginning'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@menu C3 l1
   *arguments_line C1
    *line_arg C1
     {ignorable_leading_space:\\n}
   *menu_comment C1
    *preformatted C6
     {normal_text:*   \\n}
     {normal_text:*\\n}
     {normal_text:*something::\\n}
     {normal_text:*}
     *normal_command@code C1 l5
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:in code}
       {ignorable_delimiter:}}
     {normal_text:::\\n}
   *normal_command@end C1 l6
   |text_arg:{menu}
    *line_arg C2
     {ignorable_leading_space: }
     {normal_text:menu}
';


$result_texis{'bad_beginning'} = '@menu
*   
*
*something::
*@code{in code}::
@end menu';


$result_texts{'bad_beginning'} = '*   
*
*something::
*in code::
';

$result_errors{'bad_beginning'} = '';

$result_nodes_list{'bad_beginning'} = '';

$result_sections_list{'bad_beginning'} = '';

$result_sectioning_root{'bad_beginning'} = '';

$result_headings_list{'bad_beginning'} = '';

1;
