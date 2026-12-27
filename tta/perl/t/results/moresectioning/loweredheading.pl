use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'loweredheading'} = '*document_root C3
 *before_node_section C1
  *preamble C1
   *normal_command@lowersections C1
    *line_following_arg C1
     {ignorable_leading_space:\\n}
 *normal_command@section C2 l2 {Foo}
 |level_modifier:{-1}
 |section_heading_number:{1}
 |section_level:{3}
 |section_number:{1}
 |target_identifier:{Foo}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Foo}
    {ignorable_space_after:\\n}
  *normal_command@heading C1 l3
  |global_command_number:{1}
  |heading_number:{1}
  |level_modifier:{-1}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Bar}
    {ignorable_space_after:\\n}
 *normal_command@bye C1
  *line_following_arg C1
   {ignorable_leading_space:\\n}
';


$result_texis{'loweredheading'} = '@lowersections
@section Foo
@heading Bar
@bye
';


$result_texts{'loweredheading'} = '1 Foo
-----
Bar
---
';

$result_errors{'loweredheading'} = '';

$result_nodes_list{'loweredheading'} = '';

$result_sections_list{'loweredheading'} = '1|Foo
';

$result_sectioning_root{'loweredheading'} = 'level: 2
list:
 1|Foo
';

$result_headings_list{'loweredheading'} = '1|Bar
';

1;
