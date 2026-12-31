use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'def_in_style_command'} = '*document_root C1
 *before_node_section C3
  *preamble
  *paragraph C1
   *normal_command@code C1 l1
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:\\n}
  *normal_command@defun C3 l2
   *arguments_line C1 l2
   |def_command:{defun}
   |index_entry:I{fn,1}
   |original_def_cmdname:{defun}
    *argument C7
     (a){ignorable_leading_space: }
     *def_category C1
     |added_for_definition:{1}
      *def_line_arg C1
       {normal_text:Function}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:name}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:args...}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:text\\n}
   *normal_command@end C1 l4
   |text_arg:{defun}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defun}
     {ignorable_leading_space:\\n}
';


$result_texis{'def_in_style_command'} = '@code{
@defun name args...
text
@end defun
';


$result_texts{'def_in_style_command'} = '
Function: name args...
text
';

$result_errors{'def_in_style_command'} = '* E l1|@code missing closing brace
 @code missing closing brace

* W l2|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* E l5|misplaced }
 misplaced }

';

$result_nodes_list{'def_in_style_command'} = '';

$result_sections_list{'def_in_style_command'} = '';

$result_sectioning_root{'def_in_style_command'} = '';

$result_headings_list{'def_in_style_command'} = '';

$result_indices_sort_strings{'def_in_style_command'} = 'fn:
 name
';

1;
