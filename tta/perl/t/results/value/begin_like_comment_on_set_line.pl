use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'begin_like_comment_on_set_line'} = '*document_root C1
 *before_node_section C2
  *preamble C3
   *normal_command@set C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:x@come with me}
     {ignorable_space_after:\\n}
   *normal_command@set C2
    *line_following_arg C2
     {ignorable_leading_space: }
     {raw:y}
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:some thing @commentary is it}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C3
   {normal_text:!}
   *normal_command@value C1
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:x}
     {ignorable_delimiter:}}
   {normal_text:! !some thing  is it!\\n}
   >SOURCEMARKS
   >value_expansion<start;1><p:3>{some thing @commentary is it}
    >*normal_command@value C1
     >*brace_arg C3
      >{ignorable_delimiter:{}
      >{normal_text:y}
      >{ignorable_delimiter:}}
   >value_expansion<end;1><p:20>
';


$result_texis{'begin_like_comment_on_set_line'} = '@set x@come with me
@set y some thing @commentary is it

!@value{x}! !some thing  is it!
';


$result_texts{'begin_like_comment_on_set_line'} = '
!x! !some thing  is it!
';

$result_errors{'begin_like_comment_on_set_line'} = '* E l1|bad name for @set
 bad name for @set

* W l4|undefined flag: x
 warning: undefined flag: x

* E l4|unknown command `commentary\'
 unknown command `commentary\'

';

$result_nodes_list{'begin_like_comment_on_set_line'} = '';

$result_sections_list{'begin_like_comment_on_set_line'} = '';

$result_sectioning_root{'begin_like_comment_on_set_line'} = '';

$result_headings_list{'begin_like_comment_on_set_line'} = '';

1;
