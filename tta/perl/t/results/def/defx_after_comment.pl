use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'defx_after_comment'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@deffn C4 l1
   *arguments_line C1 l1
   |def_command:{deffn}
   |index_entry:I{fn,1}
   |original_def_cmdname:{deffn}
    *argument C9
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:fset}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@var C1 l1
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:i}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:g}
     {ignorable_space:\\n}
   *inter_def_item C1
    *normal_command@c C1
     *argument C3
      {ignorable_space: }
      {raw:comment}
      {ignorable_space:\\n}
   *normal_command@deffnx C1 l3
   |def_command:{deffn}
   |index_entry:I{fn,2}
   |original_def_cmdname:{deffnx}
    *argument C7
     {ignorable_space: }
     *def_category C1
      *bracketed_arg C3 l3
       {ignorable_delimiter:{}
       {normal_text:truc}
       {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:bidulr}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:machin...}
     {ignorable_space:\\n}
   *normal_command@end C1 l4
   |text_arg:{deffn}
    *argument C2
     {ignorable_space: }
     {normal_text:deffn}
';


$result_texis{'defx_after_comment'} = '@deffn fset @var{i} a g
@c comment
@deffnx {truc} bidulr machin...
@end deffn';


$result_texts{'defx_after_comment'} = 'fset: i a g
truc: bidulr machin...
';

$result_errors{'defx_after_comment'} = '* W l1|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l3|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

';

$result_nodes_list{'defx_after_comment'} = '';

$result_sections_list{'defx_after_comment'} = '';

$result_sectioning_root{'defx_after_comment'} = '';

$result_headings_list{'defx_after_comment'} = '';

$result_indices_sort_strings{'defx_after_comment'} = 'fn:
 bidulr
 i
';


$result_converted{'plaintext'}->{'defx_after_comment'} = ' -- fset: I a g
 -- truc: bidulr machin...
';

$result_converted_sort_strings{'plaintext'}->{'defx_after_comment'} = 'fn:
 bidulr
 i
';

1;
