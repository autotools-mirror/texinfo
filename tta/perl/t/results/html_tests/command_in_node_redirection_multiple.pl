use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'command_in_node_redirection_multiple'} = '*document_root C3
 *before_node_section C1
  *preamble
 *normal_command@node C1 l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C13 l2 {t @r{in r}}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C4
    {ignorable_leading_space: }
    {normal_text:t }
    *normal_command@r C1 l2
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:in r}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@anchor C1 l4
  |target_identifier:{yyyy}
   *argument C3
    {ignorable_delimiter:{}
    {normal_text:yyyy}
    {ignorable_delimiter:}}
  {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@anchor C1 l6
  |target_identifier:{gg}
   *argument C3
    {ignorable_delimiter:{}
    *normal_command@sansserif C1 l6
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:gg}
      {ignorable_delimiter:}}
    {ignorable_delimiter:}}
  {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@anchor C1 l8
  |target_identifier:{ancher}
   *argument C3
    {ignorable_delimiter:{}
    *normal_command@r C1 l8
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:ancher}
      {ignorable_delimiter:}}
    {ignorable_delimiter:}}
  {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@anchor C1 l10
  |target_identifier:{ll-jj}
   *argument C5
    {ignorable_delimiter:{}
    *normal_command@sansserif C1 l10
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:ll}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@r C1 l10
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:jj}
      {ignorable_delimiter:}}
    {ignorable_delimiter:}}
  {ignorable_leading_space:\\n}
';


$result_texis{'command_in_node_redirection_multiple'} = '@node Top
@top t @r{in r}

@anchor{yyyy}

@anchor{@sansserif{gg}}

@anchor{@r{ancher}}

@anchor{@sansserif{ll} @r{jj}}
';


$result_texts{'command_in_node_redirection_multiple'} = 't in r
******




';

$result_errors{'command_in_node_redirection_multiple'} = '';

$result_nodes_list{'command_in_node_redirection_multiple'} = '1|Top
 associated_section: t @r{in r}
 associated_title_command: t @r{in r}
';

$result_sections_list{'command_in_node_redirection_multiple'} = '1|t @r{in r}
 associated_anchor_command: Top
 associated_node: Top
';

$result_sectioning_root{'command_in_node_redirection_multiple'} = 'level: -1
list:
 1|t @r{in r}
';

$result_headings_list{'command_in_node_redirection_multiple'} = '';

1;
