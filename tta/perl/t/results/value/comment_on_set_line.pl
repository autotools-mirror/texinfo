use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'comment_on_set_line'} = '*document_root C1
 *before_node_section C2
  *preamble C5
   *normal_command@set C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:x}
     *normal_command@c C1
      *line_following_arg C1
       {ignorable_leading_space:\\n}
   *normal_command@set C1
    *line_following_arg C4
     {ignorable_leading_space: }
     {raw:y}
     {ignorable_space_after: }
     *normal_command@c C1
      *line_following_arg C1
       {ignorable_leading_space:\\n}
   *normal_command@set C2
    *line_following_arg C2
     {ignorable_leading_space: }
     {raw:z}
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:g}
     *normal_command@c C1
      *line_following_arg C1
       {ignorable_leading_space:\\n}
   *normal_command@set C2
    *line_following_arg C2
     {ignorable_leading_space: }
     {raw:t}
    *line_following_arg C4
     {ignorable_leading_space: }
     {raw:a vv}
     {ignorable_space_after: }
     *normal_command@comment C1
      *line_following_arg C2
       {raw:@ggg}
       {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:!!, !!, !g!, !a vv!\\n}
   >SOURCEMARKS
   >value_expansion<start;1><p:1>{}
    >*normal_command@value C1
     >*brace_arg C3
      >{ignorable_delimiter:{}
      >{normal_text:x}
      >{ignorable_delimiter:}}
   >value_expansion<end;1><p:1>
   >value_expansion<start;2><p:5>{}
    >*normal_command@value C1
     >*brace_arg C3
      >{ignorable_delimiter:{}
      >{normal_text:y}
      >{ignorable_delimiter:}}
   >value_expansion<end;2><p:5>
   >value_expansion<start;3><p:9>{g}
    >*normal_command@value C1
     >*brace_arg C3
      >{ignorable_delimiter:{}
      >{normal_text:z}
      >{ignorable_delimiter:}}
   >value_expansion<end;3><p:10>
   >value_expansion<start;4><p:14>{a vv}
    >*normal_command@value C1
     >*brace_arg C3
      >{ignorable_delimiter:{}
      >{normal_text:t}
      >{ignorable_delimiter:}}
   >value_expansion<end;4><p:18>
';


$result_texis{'comment_on_set_line'} = '@set x@c
@set y @c
@set z g@c
@set t a vv @comment@ggg

!!, !!, !g!, !a vv!
';


$result_texts{'comment_on_set_line'} = '
!!, !!, !g!, !a vv!
';

$result_errors{'comment_on_set_line'} = '';

$result_nodes_list{'comment_on_set_line'} = '';

$result_sections_list{'comment_on_set_line'} = '';

$result_sectioning_root{'comment_on_set_line'} = '';

$result_headings_list{'comment_on_set_line'} = '';

1;
