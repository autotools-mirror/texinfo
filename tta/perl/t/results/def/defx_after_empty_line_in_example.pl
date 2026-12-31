use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'defx_after_empty_line_in_example'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@example C3 l1
   *arguments_line C1
    *line_arg C1
     {ignorable_leading_space:\\n}
   *normal_command@deffn C4 l2
    *arguments_line C1 l2
    |def_command:{deffn}
    |index_entry:I{fn,1}
    |original_def_cmdname:{deffn}
     *line_arg C9
      {ignorable_leading_space: }
      *def_category C1
       *def_line_arg C1
        {normal_text:fset}
      {spaces: }
      *def_name C1
       *def_line_arg C1
        *normal_command@var C1 l2
         *brace_arg C3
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
      {ignorable_space_after:\\n}
    *inter_def_item C1
     *preformatted C4
      {empty_line:\\n}
      *normal_command@c C1
       *line_following_arg C3
        {ignorable_leading_space: }
        {raw:c}
        {ignorable_space_after:\\n}
      *normal_command@comment C1
       *line_following_arg C3
        {ignorable_leading_space: }
        {raw:comment}
        {ignorable_space_after:\\n}
      {empty_line:\\n}
    *normal_command@deffnx C1 l7
    |def_command:{deffn}
    |index_entry:I{fn,2}
    |original_def_cmdname:{deffnx}
     *line_arg C7
      {ignorable_leading_space: }
      *def_category C1
       *bracketed_arg C1 l7
        {normal_text:truc}
      {spaces: }
      *def_name C1
       *def_line_arg C1
        {normal_text:bidulr}
      {spaces: }
      *def_arg C1
       *def_line_arg C1
        {normal_text:machin...}
      {ignorable_space_after:\\n}
    *normal_command@end C1 l8
    |text_arg:{deffn}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:deffn}
      {ignorable_space_after:\\n}
   *normal_command@end C1 l9
   |text_arg:{example}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_space_after:\\n}
';


$result_texis{'defx_after_empty_line_in_example'} = '@example
@deffn fset @var{i} a g

@c c
@comment comment

@deffnx {truc} bidulr machin...
@end deffn
@end example
';


$result_texts{'defx_after_empty_line_in_example'} = 'fset: i a g


truc: bidulr machin...
';

$result_errors{'defx_after_empty_line_in_example'} = '* W l2|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l7|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

';

$result_nodes_list{'defx_after_empty_line_in_example'} = '';

$result_sections_list{'defx_after_empty_line_in_example'} = '';

$result_sectioning_root{'defx_after_empty_line_in_example'} = '';

$result_headings_list{'defx_after_empty_line_in_example'} = '';

$result_indices_sort_strings{'defx_after_empty_line_in_example'} = 'fn:
 bidulr
 i
';


$result_converted{'plaintext'}->{'defx_after_empty_line_in_example'} = '      -- fset: I a g


      -- truc: bidulr machin...
';

$result_converted_sort_strings{'plaintext'}->{'defx_after_empty_line_in_example'} = 'fn:
 bidulr
 i
';

1;
