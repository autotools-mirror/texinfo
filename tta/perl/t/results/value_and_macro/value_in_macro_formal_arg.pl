use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'value_in_macro_formal_arg'} = '*document_root C1
 *before_node_section C2
  *preamble C4
   *normal_command@set C2
    *line_following_arg C2
     {ignorable_leading_space: }
     {raw:argument}
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:arg}
     {ignorable_space_after: \\n}
   {empty_line:\\n}
   *normal_command@macro C3 l3
   |macro_name:{testvalue}
    *arguments_line C3
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:testvalue}
      {ignorable_space_after: }
     *line_following_arg C4
      {ignorable_delimiter:{}
      {ignorable_leading_space: }
      {raw:arg}
      {ignorable_space_after: }
     *line_following_arg C6
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:the@value{argument}
      {ignorable_delimiter:}}
      {ignorable_space_after: }
      {ignorable_delimiter:}\\n}
    {raw:result: @emph{\\arg\\} the \\the\\ thearg \\thearg\\ with value \\the@value{argument}\\\\n}
    *normal_command@end C1 l5
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:macro_arg1\\n}
';


$result_texis{'value_in_macro_formal_arg'} = '@set argument arg 

@macro testvalue { arg , the@value{argument} }
result: @emph{\\arg\\} the \\the\\ thearg \\thearg\\ with value \\the@value{argument}\\
@end macro

macro_arg1
';


$result_texts{'value_in_macro_formal_arg'} = '

macro_arg1
';

$result_errors{'value_in_macro_formal_arg'} = '* E l3|bad or empty @macro formal argument: the@value{argument
 bad or empty @macro formal argument: the@value{argument

* E l3|bad syntax for @macro argument: }
 bad syntax for @macro argument: }

* E l7|unknown command `testvalue\'
 unknown command `testvalue\'

* E l7|misplaced {
 misplaced {

* E l7|misplaced }
 misplaced }

';

$result_nodes_list{'value_in_macro_formal_arg'} = '';

$result_sections_list{'value_in_macro_formal_arg'} = '';

$result_sectioning_root{'value_in_macro_formal_arg'} = '';

$result_headings_list{'value_in_macro_formal_arg'} = '';

1;
