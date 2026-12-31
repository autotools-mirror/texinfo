use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'add_lower_case_redirection_file_names'} = '*document_root C7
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
 *normal_command@top C2 l2 {top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l4 {Chap}
 |node_number:{2}
 |target_identifier:{Chap}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Chap}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C5 l5 {The chapt}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:The chapt}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@anchor C1 l7
  |target_identifier:{Up-and-Down}
   *argument C3
    {ignorable_delimiter:{}
    {normal_text:Up and Down}
    {ignorable_delimiter:}}
  {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l9 {section}
 |node_number:{3}
 |target_identifier:{section}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:section}
    {ignorable_leading_space:\\n}
 *normal_command@section C6 l10 {Sect}
 |section_heading_number:{1.1}
 |section_level:{2}
 |section_number:{3}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Sect}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@anchor C1 l12
  |target_identifier:{lowerc}
   *argument C3
    {ignorable_delimiter:{}
    {normal_text:lowerc}
    {ignorable_delimiter:}}
  {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C8
   *normal_command@xref C1 l14
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{Up-and-Down}
     {ignorable_delimiter:{}
     {normal_text:Up and Down}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@xref C1 l15
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{Chap}
     {ignorable_delimiter:{}
     {normal_text:Chap}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@xref C1 l16
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{section}
     {ignorable_delimiter:{}
     {normal_text:section}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@xref C1 l17
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{lowerc}
     {ignorable_delimiter:{}
     {normal_text:lowerc}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'add_lower_case_redirection_file_names'} = '@node Top
@top top

@node Chap
@chapter The chapt

@anchor{Up and Down}

@node section
@section Sect

@anchor{lowerc}

@xref{Up and Down}.
@xref{Chap}.
@xref{section}.
@xref{lowerc}.
';


$result_texts{'add_lower_case_redirection_file_names'} = 'top
***

1 The chapt
***********


1.1 Sect
========


Up and Down.
Chap.
section.
lowerc.
';

$result_errors{'add_lower_case_redirection_file_names'} = '';

$result_nodes_list{'add_lower_case_redirection_file_names'} = '1|Top
 associated_section: top
 associated_title_command: top
 node_directions:
  next->Chap
2|Chap
 associated_section: 1 The chapt
 associated_title_command: 1 The chapt
 node_directions:
  prev->Top
  up->Top
3|section
 associated_section: 1.1 Sect
 associated_title_command: 1.1 Sect
 node_directions:
  up->Chap
';

$result_sections_list{'add_lower_case_redirection_file_names'} = '1|top
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->The chapt
 section_children:
  1|The chapt
2|The chapt
 associated_anchor_command: Chap
 associated_node: Chap
 section_directions:
  up->top
 toplevel_directions:
  prev->top
  up->top
 section_children:
  1|Sect
3|Sect
 associated_anchor_command: section
 associated_node: section
 section_directions:
  up->The chapt
';

$result_sectioning_root{'add_lower_case_redirection_file_names'} = 'level: -1
list:
 1|top
';

$result_headings_list{'add_lower_case_redirection_file_names'} = '';

$result_converted_errors{'file_html'}->{'add_lower_case_redirection_file_names'} = '* W l4|@node `Chap\' file chap.html for redirection exists
 warning: @node `Chap\' file chap.html for redirection exists

* WC l4|conflict with @node `Chap\' file
 warning: conflict with @node `Chap\' file

';

1;
