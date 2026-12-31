use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'languages_scripts_variants'} = '*document_root C4
 *before_node_section C1
  *preamble C3
   *normal_command@documentlanguage C1 l1
   |global_command_number:{1}
   |text_arg:{az}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:az}
     {ignorable_leading_space:\\n}
   *normal_command@documentscript C1 l2
   |global_command_number:{1}
   |text_arg:{Latn}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:Latn}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
 *normal_command@node C1 l4 {top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_leading_space:\\n}
 *normal_command@top C3 l5 {top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:node chap\\n}
 *normal_command@chapter C32 l8 {chap}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
 |target_identifier:{chap}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chap}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentlanguage C1 l10
  |global_command_number:{2}
  |text_arg:{sr}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:sr}
    {ignorable_leading_space:\\n}
  *normal_command@documentscript C1 l11
  |global_command_number:{2}
  |text_arg:{Latn}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Latn}
    {ignorable_leading_space:\\n}
  *normal_command@documentlanguagevariant C1 l12
  |global_command_number:{1}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:ekavsk}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentscript C1 l14
  |global_command_number:{3}
  |text_arg:{}
   *argument C1
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentlanguagevariant C1 l16
  |global_command_number:{2}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:ijekavsk}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentlanguagevariant C2 l18
  |global_command_number:{3}
   *argument C1
    {ignorable_leading_space: }
   *argument C2
    {ignorable_delimiter:,}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentscript C1 l20
  |global_command_number:{4}
  |text_arg:{Cyrl}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Cyrl}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentlanguage C1 l22
  |global_command_number:{3}
  |text_arg:{fr}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:fr}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentlanguage C1 l24
  |global_command_number:{4}
  |text_arg:{az}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:az}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentlanguage C1 l26
  |global_command_number:{5}
  |text_arg:{az}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:az}
    {ignorable_leading_space:\\n}
  *normal_command@documentscript C1 l27
  |global_command_number:{5}
  |text_arg:{Cyrl}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Cyrl}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentscript C1 l29
  |global_command_number:{6}
  |text_arg:{Arab}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Arab}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentscript C1 l31
  |global_command_number:{7}
  |text_arg:{Cyrl}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Cyrl}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentlanguage C1 l33
  |global_command_number:{6}
  |text_arg:{fr_FR}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:fr_FR}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentlanguage C1 l35
  |global_command_number:{7}
  |text_arg:{oc}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:oc}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentlanguagevariant C1 l37
  |global_command_number:{4}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:aranes}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentlanguagevariant C1 l39
  |global_command_number:{5}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:auvern}
    {ignorable_leading_space:\\n}
';


$result_texis{'languages_scripts_variants'} = '@documentlanguage az
@documentscript Latn

@node top
@top top

node chap
@chapter chap

@documentlanguage sr
@documentscript Latn
@documentlanguagevariant ekavsk

@documentscript

@documentlanguagevariant ijekavsk

@documentlanguagevariant ,

@documentscript Cyrl

@documentlanguage fr

@documentlanguage az

@documentlanguage az
@documentscript Cyrl

@documentscript Arab

@documentscript Cyrl

@documentlanguage fr_FR

@documentlanguage oc

@documentlanguagevariant aranes

@documentlanguagevariant auvern
';


$result_texts{'languages_scripts_variants'} = '
top
***

node chap
1 chap
******














';

$result_errors{'languages_scripts_variants'} = '';

$result_nodes_list{'languages_scripts_variants'} = '1|top
 associated_section: top
 associated_title_command: top
';

$result_sections_list{'languages_scripts_variants'} = '1|top
 associated_anchor_command: top
 associated_node: top
 toplevel_directions:
  next->chap
 section_children:
  1|chap
2|chap
 section_directions:
  up->top
 toplevel_directions:
  prev->top
  up->top
';

$result_sectioning_root{'languages_scripts_variants'} = 'level: -1
list:
 1|top
';

$result_headings_list{'languages_scripts_variants'} = '';

1;
