use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'at_commands_in_node'} = '*document_root C2
 *before_node_section C1
  *preamble
 *normal_command@node C1 l1 {A @sc{sc} node @"i @"{@dotless{i}} @`{@=E} @l{} @,{@\'C} @exclamdown{}}
 |node_number:{1}
 |target_identifier:{A-sc-node-_00ef-_00ef-_1e14-_0142-_1e08-_00a1}
  *arguments_line C1
   *line_arg C15
    {ignorable_leading_space: }
    {normal_text:A }
    *normal_command@sc C1 l1
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:sc}
      {ignorable_delimiter:}}
    {normal_text: node }
    *normal_command@" C1 l1
     *following_arg C1
      {normal_text:i}
    {normal_text: }
    *normal_command@" C1 l1
     *brace_arg C3
      {ignorable_delimiter:{}
      *normal_command@dotless C1 l1
       *brace_arg C3
        {ignorable_delimiter:{}
        {normal_text:i}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@` C1 l1
     *brace_arg C3
      {ignorable_delimiter:{}
      *normal_command@= C1 l1
       *following_arg C1
        {normal_text:E}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@l C1 l1
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@, C1 l1
     *brace_arg C3
      {ignorable_delimiter:{}
      *normal_command@\' C1 l1
       *following_arg C1
        {normal_text:C}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@exclamdown C1 l1
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
';


$result_texis{'at_commands_in_node'} = '@node A @sc{sc} node @"i @"{@dotless{i}} @`{@=E} @l{} @,{@\'C} @exclamdown{}';


$result_texts{'at_commands_in_node'} = '';

$result_errors{'at_commands_in_node'} = '';

$result_nodes_list{'at_commands_in_node'} = '1|A @sc{sc} node @"i @"{@dotless{i}} @`{@=E} @l{} @,{@\'C} @exclamdown{}
';

$result_sections_list{'at_commands_in_node'} = '';

$result_sectioning_root{'at_commands_in_node'} = '';

$result_headings_list{'at_commands_in_node'} = '';

1;
