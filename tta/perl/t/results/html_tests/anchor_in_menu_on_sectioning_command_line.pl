use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'anchor_in_menu_on_sectioning_command_line'} = '*document_root C3
 *before_node_section C1
  *preamble
 *normal_command@node C1 l1 {chap}
 |node_number:{1}
 |target_identifier:{chap}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chap}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C3 l2 {chapter @anchor{ggg} after}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{1}
  *arguments_line C1
   *argument C6
    {ignorable_leading_space: }
    {normal_text:chapter }
    *normal_command@anchor C1 l2
    |target_identifier:{ggg}
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:ggg}
      {ignorable_delimiter:}}
    {ignorable_leading_space: }
    {normal_text:after}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@menu C3 l4
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l5
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{ggg}
     {normal_text:ggg}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 l6
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
';


$result_texis{'anchor_in_menu_on_sectioning_command_line'} = '@node chap
@chapter chapter @anchor{ggg} after

@menu
* ggg::
@end menu
';


$result_texts{'anchor_in_menu_on_sectioning_command_line'} = '1 chapter after
***************

* ggg::
';

$result_errors{'anchor_in_menu_on_sectioning_command_line'} = '* W l2|@anchor should not appear on @chapter line
 warning: @anchor should not appear on @chapter line

';

$result_nodes_list{'anchor_in_menu_on_sectioning_command_line'} = '1|chap
 associated_section: 1 chapter @anchor{ggg} after
 associated_title_command: 1 chapter @anchor{ggg} after
 menus:
  ggg
';

$result_sections_list{'anchor_in_menu_on_sectioning_command_line'} = '1|chapter @anchor{ggg} after
 associated_anchor_command: chap
 associated_node: chap
';

$result_sectioning_root{'anchor_in_menu_on_sectioning_command_line'} = 'level: 0
list:
 1|chapter @anchor{ggg} after
';

$result_headings_list{'anchor_in_menu_on_sectioning_command_line'} = '';


$result_converted{'html'}->{'anchor_in_menu_on_sectioning_command_line'} = '<!DOCTYPE html>
<html>
<!-- Created by texinfo, https://www.gnu.org/software/texinfo/ -->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>Untitled Document</title>

<meta name="description" content="Untitled Document">
<meta name="keywords" content="Untitled Document">
<meta name="resource-type" content="document">
<meta name="distribution" content="global">
<meta name="viewport" content="width=device-width,initial-scale=1">

<link href="#chap" rel="start" title="chap">
<style type="text/css">
a.copiable-link {visibility: hidden; text-decoration: none; line-height: 0em}
span:hover a.copiable-link {visibility: visible}
</style>


</head>

<body>
<div class="chapter-level-extent" id="chap">
<h2 class="chapter" id="chapter-after"><span>1 chapter after<a class="copiable-link" href="#chapter-after"> &para;</a></span></h2>

</div>



</body>
</html>
';

$result_converted_errors{'html'}->{'anchor_in_menu_on_sectioning_command_line'} = '* W |must specify a title with a title command or @top
 warning: must specify a title with a title command or @top

';

1;
