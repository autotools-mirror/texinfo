use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'bad_line'} = '*document_root C1
 *before_node_section C2
  *before_beginning C1
   {empty_line:\\n}
  *preamble C3
   *normal_command@alias C1 l2
    *argument C3
     {ignorable_leading_space: }
     {normal_text:garbage-on-line =cmd garbage}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@alias C1 l4
    *argument C4
     {ignorable_leading_space: }
     {normal_text:garbage-on-line =cmd }
     *normal_command@code C1 l4
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:in code}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
';


$result_texis{'bad_line'} = '
@alias garbage-on-line =cmd garbage

@alias garbage-on-line =cmd @code{in code}
';


$result_texts{'bad_line'} = '
';

$result_errors{'bad_line'} = '* E l2|bad argument to @alias
 bad argument to @alias

* W l4|@code should not appear in @alias
 warning: @code should not appear in @alias

* E l4|superfluous argument to @alias
 superfluous argument to @alias

* E l4|bad argument to @alias
 bad argument to @alias

';

$result_nodes_list{'bad_line'} = '';

$result_sections_list{'bad_line'} = '';

$result_sectioning_root{'bad_line'} = '';

$result_headings_list{'bad_line'} = '';

1;
