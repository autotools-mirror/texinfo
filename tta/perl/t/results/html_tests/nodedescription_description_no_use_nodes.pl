use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'nodedescription_description_no_use_nodes'} = '*document_root C9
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
 *normal_command@top C2 l2 {test of descriptions with nodedescription*}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:test of descriptions with nodedescription*}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l4 {toto}
 |node_number:{2}
 |target_identifier:{toto}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:toto}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C6 l5 {Toto}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Toto}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@nodedescription C1 l7
   *argument C10
    {ignorable_leading_space: }
    {normal_text:toto is there:: and the }
    *normal_command@emph C1 l7
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:is a description}
      {ignorable_delimiter:}}
    *normal_command@w C1 l7
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:slightly long}
      {ignorable_delimiter:}}
    {normal_text: and }
    *normal_command@verb C1 l7
     *argument C5
      {ignorable_delimiter:{}
      {ignorable_delimiter::}
      {raw:vv somewhat}
      {ignorable_delimiter::}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@ringaccent C2 l7
     {space_after_cmd_before_arg: }
     *argument C1
      {normal_text:a}
    {normal_text:nexpected}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@nodedescriptionblock C3 l9
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:Block along line node description for toto\\n}
   *normal_command@end C1 l11
   |text_arg:{nodedescriptionblock}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:nodedescriptionblock}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l13 {titi}
 |node_number:{3}
 |target_identifier:{titi}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:titi}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C4 l14 {Titi}
 |section_heading_number:{2}
 |section_level:{1}
 |section_number:{3}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Titi}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@nodedescriptionblock C3 l16
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *paragraph C1
    {normal_text:description of titi in block\\n}
   *normal_command@end C1 l18
   |text_arg:{nodedescriptionblock}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:nodedescriptionblock}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l20 {other}
 |node_number:{4}
 |target_identifier:{other}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:other}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C3 l21 {Other}
 |section_heading_number:{3}
 |section_level:{1}
 |section_number:{4}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Other}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@nodedescription C1 l23
   *argument C3
    {ignorable_leading_space: }
    {normal_text:other comes here}
    {ignorable_leading_space:\\n}
';


$result_texis{'nodedescription_description_no_use_nodes'} = '@node Top
@top test of descriptions with nodedescription*

@node toto
@chapter Toto

@nodedescription toto is there:: and the @emph{is a description}@w{slightly long} and @verb{:vv somewhat:} @ringaccent anexpected

@nodedescriptionblock
Block along line node description for toto
@end nodedescriptionblock

@node titi
@chapter Titi

@nodedescriptionblock
description of titi in block
@end nodedescriptionblock

@node other
@chapter Other

@nodedescription other comes here
';


$result_texts{'nodedescription_description_no_use_nodes'} = 'test of descriptions with nodedescription*
******************************************

1 Toto
******



2 Titi
******


3 Other
*******

';

$result_errors{'nodedescription_description_no_use_nodes'} = '* W l7|@verb should not appear on @nodedescription line
 warning: @verb should not appear on @nodedescription line

';

$result_nodes_list{'nodedescription_description_no_use_nodes'} = '1|Top
 associated_section: test of descriptions with nodedescription*
 associated_title_command: test of descriptions with nodedescription*
 node_directions:
  next->toto
2|toto
 associated_section: 1 Toto
 associated_title_command: 1 Toto
 node_descriptions:
  @nodedescription toto is there:: and the @emph{is a description}@w{slightly long} and @verb{:vv somewhat:} @ringaccent anexpected
 node_long_descriptions:
  @nodedescriptionblock l9
 node_directions:
  next->titi
  prev->Top
  up->Top
3|titi
 associated_section: 2 Titi
 associated_title_command: 2 Titi
 node_long_descriptions:
  @nodedescriptionblock l16
 node_directions:
  next->other
  prev->toto
  up->Top
4|other
 associated_section: 3 Other
 associated_title_command: 3 Other
 node_descriptions:
  @nodedescription other comes here
 node_directions:
  prev->titi
  up->Top
';

$result_sections_list{'nodedescription_description_no_use_nodes'} = '1|test of descriptions with nodedescription*
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->Toto
 section_children:
  1|Toto
  2|Titi
  3|Other
2|Toto
 associated_anchor_command: toto
 associated_node: toto
 section_directions:
  next->Titi
  up->test of descriptions with nodedescription*
 toplevel_directions:
  next->Titi
  prev->test of descriptions with nodedescription*
  up->test of descriptions with nodedescription*
3|Titi
 associated_anchor_command: titi
 associated_node: titi
 section_directions:
  next->Other
  prev->Toto
  up->test of descriptions with nodedescription*
 toplevel_directions:
  next->Other
  prev->Toto
  up->test of descriptions with nodedescription*
4|Other
 associated_anchor_command: other
 associated_node: other
 section_directions:
  prev->Titi
  up->test of descriptions with nodedescription*
 toplevel_directions:
  prev->Titi
  up->test of descriptions with nodedescription*
';

$result_sectioning_root{'nodedescription_description_no_use_nodes'} = 'level: -1
list:
 1|test of descriptions with nodedescription*
';

$result_headings_list{'nodedescription_description_no_use_nodes'} = '';

1;
