use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'value_node_directions'} = '*document_root C7
 *before_node_section C1
  *preamble C2
   *normal_command@set C2
    *line_following_arg C2
     {ignorable_leading_space: }
     {raw:a--foo}
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:bar}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
 *normal_command@node C1 l3 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C4
   *line_arg C2
    {ignorable_leading_space: }
    {normal_text:Top}
   *line_arg C3
   |node_content:A{2|2}
   |normalized_target:{bar}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;1><p:1>{bar}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:a--foo}
       >{ignorable_delimiter:}}
    {normal_text:bar}
    >SOURCEMARKS
    >value_expansion<end;1><p:3>
   *line_arg C5
   |manual_content:A{3|3}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:(}
    {normal_text:dir}
    {normal_text:)}
   *line_arg C6
   |manual_content:A{3|3}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:(}
    {normal_text:dir}
    {normal_text:)}
    {ignorable_space_after:\\n}
 *normal_command@top C3 l4 {Var bar}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Var bar}
    >SOURCEMARKS
    >value_expansion<start;2><p:4>{bar}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:a--foo}
       >{ignorable_delimiter:}}
    >value_expansion<end;2><p:7>
    {ignorable_space_after:\\n}
  *paragraph C1
   {normal_text:bar\\n}
   >SOURCEMARKS
   >value_expansion<start;3>{bar}
    >*normal_command@value C1
     >*brace_arg C3
      >{ignorable_delimiter:{}
      >{normal_text:a--foo}
      >{ignorable_delimiter:}}
   >value_expansion<end;3><p:3>
  {empty_line:\\n}
 *normal_command@node C1 l7 {bar}
 |node_number:{2}
 |target_identifier:{bar}
  *arguments_line C4
   *line_arg C2
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;4><p:1>{bar}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:a--foo}
       >{ignorable_delimiter:}}
    {normal_text:bar}
    >SOURCEMARKS
    >value_expansion<end;4><p:3>
   *line_arg C3
   |node_content:A{2|2}
   |normalized_target:{BarFoo}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:BarFoo}
   *line_arg C3
   |node_content:A{2|2}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:Top}
   *line_arg C6
   |manual_content:A{3|3}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:(}
    {normal_text:dir}
    {normal_text:)}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 l8 {BarFoo}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:BarFoo}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l10 {BarFoo}
 |node_number:{3}
 |target_identifier:{BarFoo}
  *arguments_line C4
   *line_arg C2
    {ignorable_leading_space: }
    {normal_text:BarFoo}
   *line_arg C2
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
   *line_arg C3
   |node_content:A{2|2}
   |normalized_target:{bar}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;5><p:1>{bar}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:a--foo}
       >{ignorable_delimiter:}}
    {normal_text:bar}
    >SOURCEMARKS
    >value_expansion<end;5><p:3>
   *line_arg C6
   |manual_content:A{3|3}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:(}
    {normal_text:dir}
    {normal_text:)}
    {ignorable_space_after:\\n}
 *normal_command@chapter C1 l11 {bar}
 |section_heading_number:{2}
 |section_level:{1}
 |section_number:{3}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:bar}
    {ignorable_space_after:\\n}
';


$result_texis{'value_node_directions'} = '@set a--foo bar

@node Top, bar, (dir), (dir)
@top Var bar
bar

@node bar, BarFoo, Top, (dir)
@chapter BarFoo

@node BarFoo, , bar, (dir)
@chapter bar
';


$result_texts{'value_node_directions'} = '
Var bar
*******
bar

1 BarFoo
********

2 bar
*****
';

$result_errors{'value_node_directions'} = '* W l7|node `bar\' not in menu
 warning: node `bar\' not in menu

* W l10|node `BarFoo\' not in menu
 warning: node `BarFoo\' not in menu

';

$result_nodes_list{'value_node_directions'} = '1|Top
 associated_section: Var bar
 associated_title_command: Var bar
 node_directions:
  next->bar
  prev->(dir)
  up->(dir)
2|bar
 associated_section: 1 BarFoo
 associated_title_command: 1 BarFoo
 node_directions:
  next->BarFoo
  prev->Top
  up->(dir)
3|BarFoo
 associated_section: 2 bar
 associated_title_command: 2 bar
 node_directions:
  prev->bar
  up->(dir)
';

$result_sections_list{'value_node_directions'} = '1|Var bar
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->BarFoo
 section_children:
  1|BarFoo
  2|bar
2|BarFoo
 associated_anchor_command: bar
 associated_node: bar
 section_directions:
  next->bar
  up->Var bar
 toplevel_directions:
  next->bar
  prev->Var bar
  up->Var bar
3|bar
 associated_anchor_command: BarFoo
 associated_node: BarFoo
 section_directions:
  prev->BarFoo
  up->Var bar
 toplevel_directions:
  prev->BarFoo
  up->Var bar
';

$result_sectioning_root{'value_node_directions'} = 'level: -1
list:
 1|Var bar
';

$result_headings_list{'value_node_directions'} = '';

1;
