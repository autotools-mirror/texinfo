use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'empty_end'} = '*document_root C1
 *before_node_section C1
  *preamble C1
   *normal_command@macro C3 l1
   |macro_name:{foo}
    *arguments_line C3
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:foo}
      {ignorable_space_after: }
     *line_following_arg C2
      {ignorable_delimiter:{}
      {raw:aaa}
     *line_following_arg C4
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:in foo\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *line_arg C2
      {ignorable_leading_space: }
      {normal_text:macro}
';


$result_texis{'empty_end'} = '@macro foo {aaa, }
in foo
@end macro';


$result_texts{'empty_end'} = '';

$result_errors{'empty_end'} = '* E l1|bad or empty @macro formal argument: 
 bad or empty @macro formal argument: 

';

$result_nodes_list{'empty_end'} = '';

$result_sections_list{'empty_end'} = '';

$result_sectioning_root{'empty_end'} = '';

$result_headings_list{'empty_end'} = '';

1;
