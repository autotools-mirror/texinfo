use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'empty_line_in_command_in_math'} = '*document_root C1
 *before_node_section C2
  *preamble
  *paragraph C1
   *normal_command@math C1 l1
    *brace_arg C5
     {ignorable_delimiter:{}
     {normal_text:a }
     *normal_command@code C1 l1
      *brace_arg C5
       {ignorable_delimiter:{}
       {normal_text:in code\\n}
       {empty_line:\\n}
       {normal_text:after line}
       {ignorable_delimiter:}}
     {normal_text: b}
     {ignorable_delimiter:}}
';


$result_texis{'empty_line_in_command_in_math'} = '@math{a @code{in code

after line} b}';


$result_texts{'empty_line_in_command_in_math'} = 'a in code

after line b';

$result_errors{'empty_line_in_command_in_math'} = '';

$result_nodes_list{'empty_line_in_command_in_math'} = '';

$result_sections_list{'empty_line_in_command_in_math'} = '';

$result_sectioning_root{'empty_line_in_command_in_math'} = '';

$result_headings_list{'empty_line_in_command_in_math'} = '';

1;
