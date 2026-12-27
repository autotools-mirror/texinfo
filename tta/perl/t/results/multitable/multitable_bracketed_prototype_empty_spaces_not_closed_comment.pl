use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'multitable_bracketed_prototype_empty_spaces_not_closed_comment'} = '*document_root C1
 *before_node_section C3
  *before_beginning C1
   {empty_line:\\n}
  *preamble
  *normal_command@multitable C2 l2
  |max_columns:{1}
   *arguments_line C1
    *line_arg C2
     {ignorable_leading_space: }
     *bracketed_arg C2 l2
      {ignorable_leading_space: }
      *normal_command@comment C1
       *line_following_arg C3
        {ignorable_leading_space: }
        {raw:comment}
        {ignorable_space_after:\\n}
   *normal_command@end C1 l3
   |text_arg:{multitable}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:multitable}
     {ignorable_space_after:\\n}
';


$result_texis{'multitable_bracketed_prototype_empty_spaces_not_closed_comment'} = '
@multitable { @comment comment
}@end multitable
';


$result_texts{'multitable_bracketed_prototype_empty_spaces_not_closed_comment'} = '';

$result_errors{'multitable_bracketed_prototype_empty_spaces_not_closed_comment'} = '* E l2|misplaced {
 misplaced {

';

$result_nodes_list{'multitable_bracketed_prototype_empty_spaces_not_closed_comment'} = '';

$result_sections_list{'multitable_bracketed_prototype_empty_spaces_not_closed_comment'} = '';

$result_sectioning_root{'multitable_bracketed_prototype_empty_spaces_not_closed_comment'} = '';

$result_headings_list{'multitable_bracketed_prototype_empty_spaces_not_closed_comment'} = '';

1;
