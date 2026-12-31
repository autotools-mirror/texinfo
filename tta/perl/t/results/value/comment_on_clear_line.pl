use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'comment_on_clear_line'} = '*document_root C1
 *before_node_section C2
  *preamble C10
   *normal_command@set C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:x}
     {ignorable_space_after:\\n}
   *normal_command@set C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:y}
     {ignorable_space_after:\\n}
   *normal_command@set C2
    *line_following_arg C2
     {ignorable_leading_space: }
     {raw:z}
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:g}
     {ignorable_space_after:\\n}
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
   *normal_command@clear C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:x}
     *normal_command@c C1
      *line_following_arg C1
       {ignorable_leading_space:\\n}
   *normal_command@clear C1
    *line_following_arg C4
     {ignorable_leading_space: }
     {raw:y}
     {ignorable_space_after: }
     *normal_command@c C1
      *line_following_arg C1
       {ignorable_leading_space:\\n}
   *normal_command@clear C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:z g}
     *normal_command@c C1
      *line_following_arg C1
       {ignorable_leading_space:\\n}
   *normal_command@clear C1
    *line_following_arg C4
     {ignorable_leading_space: }
     {raw:t a vv}
     {ignorable_space_after: }
     *normal_command@comment C1
      *line_following_arg C2
       {raw:@ggg}
       {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C5
   {normal_text:!}
   *normal_command@value C1
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:x}
     {ignorable_delimiter:}}
   {normal_text:!, !}
   *normal_command@value C1
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:y}
     {ignorable_delimiter:}}
   {normal_text:!, !g!, !a vv!\\n}
   >SOURCEMARKS
   >value_expansion<start;1><p:4>{g}
    >*normal_command@value C1
     >*brace_arg C3
      >{ignorable_delimiter:{}
      >{normal_text:z}
      >{ignorable_delimiter:}}
   >value_expansion<end;1><p:5>
   >value_expansion<start;2><p:9>{a vv}
    >*normal_command@value C1
     >*brace_arg C3
      >{ignorable_delimiter:{}
      >{normal_text:t}
      >{ignorable_delimiter:}}
   >value_expansion<end;2><p:13>
';


$result_texis{'comment_on_clear_line'} = '@set x
@set y
@set z g
@set t a vv @comment@ggg

@clear x@c
@clear y @c
@clear z g@c
@clear t a vv @comment@ggg

!@value{x}!, !@value{y}!, !g!, !a vv!
';


$result_texts{'comment_on_clear_line'} = '

!x!, !y!, !g!, !a vv!
';

$result_errors{'comment_on_clear_line'} = '* E l8|bad name for @clear
 bad name for @clear

* E l9|bad name for @clear
 bad name for @clear

* W l11|undefined flag: x
 warning: undefined flag: x

* W l11|undefined flag: y
 warning: undefined flag: y

';

$result_nodes_list{'comment_on_clear_line'} = '';

$result_sections_list{'comment_on_clear_line'} = '';

$result_sectioning_root{'comment_on_clear_line'} = '';

$result_headings_list{'comment_on_clear_line'} = '';

1;
