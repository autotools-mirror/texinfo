use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'defx_after_preformatted_with_text'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@example C3 l1
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *normal_command@deffn C4 l2
    *arguments_line C1 l2
    |def_command:{deffn}
    |index_entry:I{fn,1}
    |original_def_cmdname:{deffn}
     *argument C9
      {ignorable_leading_space: }
      *def_category C1
       *def_line_arg C1
        {normal_text:fset}
      {spaces: }
      *def_name C1
       *def_line_arg C1
        *normal_command@var C1 l2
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
      {ignorable_leading_space:\\n}
    *inter_def_item C1
     *preformatted C2
      {normal_text:Text in preformatted.\\n}
      {empty_line:\\n}
    *normal_command@deffnx C1 l5
    |def_command:{deffn}
    |index_entry:I{fn,2}
    |not_after_command:{1}
    |original_def_cmdname:{deffnx}
     *argument C7
      {ignorable_leading_space: }
      *def_category C1
       *bracketed_arg C1 l5
        {normal_text:truc}
      {spaces: }
      *def_name C1
       *def_line_arg C1
        {normal_text:bidulr}
      {spaces: }
      *def_arg C1
       *def_line_arg C1
        {normal_text:machin...}
      {ignorable_leading_space:\\n}
    *normal_command@end C1 l6
    |text_arg:{deffn}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:deffn}
      {ignorable_leading_space:\\n}
   *normal_command@end C1 l7
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
';


$result_texis{'defx_after_preformatted_with_text'} = '@example
@deffn fset @var{i} a g
Text in preformatted.

@deffnx {truc} bidulr machin...
@end deffn
@end example
';


$result_texts{'defx_after_preformatted_with_text'} = 'fset: i a g
Text in preformatted.

truc: bidulr machin...
';

$result_errors{'defx_after_preformatted_with_text'} = '* W l2|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* E l5|must be after `@deffn\' to use `@deffnx\'
 must be after `@deffn\' to use `@deffnx\'

* W l5|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

';

$result_nodes_list{'defx_after_preformatted_with_text'} = '';

$result_sections_list{'defx_after_preformatted_with_text'} = '';

$result_sectioning_root{'defx_after_preformatted_with_text'} = '';

$result_headings_list{'defx_after_preformatted_with_text'} = '';

$result_indices_sort_strings{'defx_after_preformatted_with_text'} = 'fn:
 bidulr
 i
';

1;
