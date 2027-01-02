use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'def_defx_mismatch'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@defun C4 l1
   *arguments_line C1 l1
   |def_command:{defun}
   |index_entry:I{fn,1}
   |original_def_cmdname:{defun}
    *argument C11
     (a){ignorable_space: }
     *def_category C1
     |added_for_definition:{1}
      *def_line_arg C1
       {normal_text:Function}
     {spaces: }
     *def_name C1
      *bracketed_arg C3 l1
       {ignorable_delimiter:{}
       {normal_text:my def}
       {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:args}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l1
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:arg}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@dots C1 l1
        *argument C2
         {ignorable_delimiter:{}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@deffnx C1 l2
   |def_command:{deffn}
   |index_entry:I{fn,2}
   |not_after_command:{1}
   |original_def_cmdname:{deffnx}
    *argument C13
     {ignorable_space: }
     *def_category C1
      *bracketed_arg C3 l2
       {ignorable_delimiter:{}
       {normal_text:type}
       {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *bracketed_arg C3 l2
       {ignorable_delimiter:{}
       {normal_text:name}
       {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:and}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:now}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:the}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:args}
     {ignorable_space:\\n}
   *def_item C3
    {empty_line:\\n}
    *paragraph C1
     {normal_text:In defun.\\n}
    {empty_line:\\n}
   *normal_command@end C1 l6
   |text_arg:{defun}
    *argument C3
     {ignorable_space: }
     {normal_text:defun}
     {ignorable_space:\\n}
';


$result_texis{'def_defx_mismatch'} = '@defun {my def} args @var{arg} @dots{}
@deffnx {type} {name} and now the args

In defun.

@end defun
';


$result_texts{'def_defx_mismatch'} = 'Function: my def args arg ...
type: name and now the args

In defun.

';

$result_errors{'def_defx_mismatch'} = '* W l1|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* E l2|must be after `@deffn\' to use `@deffnx\'
 must be after `@deffn\' to use `@deffnx\'

* W l2|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

';

$result_nodes_list{'def_defx_mismatch'} = '';

$result_sections_list{'def_defx_mismatch'} = '';

$result_sectioning_root{'def_defx_mismatch'} = '';

$result_headings_list{'def_defx_mismatch'} = '';

$result_indices_sort_strings{'def_defx_mismatch'} = 'fn:
 my def
 name
';

1;
