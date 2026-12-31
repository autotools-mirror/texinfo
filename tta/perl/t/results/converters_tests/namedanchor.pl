use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'namedanchor'} = '*document_root C11
 *before_node_section C1
  *preamble
 *normal_command@node C1 l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
 *normal_command@top C5 l2 {top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@namedanchor C2 l4
  |target_identifier:{in-Top}
   *brace_arg C2
    {ignorable_delimiter:{}
    {normal_text:in Top}
   *brace_arg C4
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    *normal_command@emph C1 l4
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:n in Top}
      {ignorable_delimiter:}}
    {ignorable_delimiter:}}
  {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l6 {chap}
 |node_number:{2}
 |target_identifier:{chap}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:chap}
    {ignorable_space_after:\\n}
 *normal_command@chapter C17 l7 {chapter @namedanchor{Not here!, There} after}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *line_arg C6
    {ignorable_leading_space: }
    {normal_text:chapter }
    *normal_command@namedanchor C2 l7
    |target_identifier:{Not-here_0021}
     *brace_arg C2
      {ignorable_delimiter:{}
      {normal_text:Not here!}
     *brace_arg C4
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {normal_text:There}
      {ignorable_delimiter:}}
    {ignorable_leading_space: }
    {normal_text:after}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@namedanchor C1 l9
  |target_identifier:{in-chap-no-name}
   *brace_arg C3
    {ignorable_delimiter:{}
    {normal_text:in chap no name}
    {ignorable_delimiter:}}
  {ignorable_leading_space:\\n}
  *normal_command@namedanchor C2 l10
  |target_identifier:{in-chap-empty-name}
   *brace_arg C2
    {ignorable_delimiter:{}
    {normal_text:in chap empty name}
   *brace_arg C3
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {ignorable_delimiter:}}
  {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@namedanchor C2 l12
  |target_identifier:{chap-space-before-brace-no-name}
   {space_after_cmd_before_arg: }
   *brace_arg C3
    {ignorable_delimiter:{}
    {normal_text:chap space before brace no name}
    {ignorable_delimiter:}}
  {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:Empty namedanchor\\n}
   *normal_command@namedanchor C1 l15
    *brace_arg C3
     {ignorable_delimiter:{}
     {ignorable_leading_space: }
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *normal_command@namedanchor C2 l17
  |target_identifier:{normal}
   *brace_arg C2
    {ignorable_delimiter:{}
    {normal_text:normal}
   *brace_arg C4
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:here we are}
    {ignorable_delimiter:}}
  {ignorable_leading_space:\\n}
  *normal_command@namedanchor C3 l18
  |target_identifier:{space-before-brace}
   {space_after_cmd_before_arg:  }
   *brace_arg C2
    {ignorable_delimiter:{}
    {normal_text:space before brace}
   *brace_arg C4
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:point}
    {ignorable_delimiter:}}
  {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l20 {secc1}
 |node_number:{3}
 |target_identifier:{secc1}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:secc1}
    {ignorable_space_after:\\n}
 *normal_command@section C22 l21 {secc1}
 |section_heading_number:{1.1}
 |section_level:{2}
 |section_number:{3}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:secc1}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@xrefautomaticsectiontitle C1 l23
  |global_command_number:{1}
  |misc_args:A{off}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:off}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C6
   *normal_command@xref C1 l25
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{in-chap-no-name}
     {ignorable_delimiter:{}
     {normal_text:in chap no name}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@xref C2 l26
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{in-chap-no-name}
     {ignorable_delimiter:{}
     {normal_text:in chap no name}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:t}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@xref C3 l27
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{in-chap-no-name}
     {ignorable_delimiter:{}
     {normal_text:in chap no name}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:t}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:o}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C6
   *normal_command@xref C1 l29
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{chap-space-before-brace-no-name}
     {ignorable_delimiter:{}
     {normal_text:chap space before brace no name}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@xref C2 l30
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{chap-space-before-brace-no-name}
     {ignorable_delimiter:{}
     {normal_text:chap space before brace no name}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:t}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@xref C3 l31
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{chap-space-before-brace-no-name}
     {ignorable_delimiter:{}
     {normal_text:chap space before brace no name}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:t}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:o}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C6
   *normal_command@xref C1 l33
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{normal}
     {ignorable_delimiter:{}
     {normal_text:normal}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@xref C2 l34
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{normal}
     {ignorable_delimiter:{}
     {normal_text:normal}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:nt}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@xref C3 l35
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{normal}
     {ignorable_delimiter:{}
     {normal_text:normal}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:nt}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:no}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C6
   *normal_command@xref C1 l37
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{space-before-brace}
     {ignorable_delimiter:{}
     {normal_text:space before brace}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@xref C2 l38
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{space-before-brace}
     {ignorable_delimiter:{}
     {normal_text:space before brace}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:nt}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@xref C3 l39
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{space-before-brace}
     {ignorable_delimiter:{}
     {normal_text:space before brace}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:nt}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:no}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *normal_command@xrefautomaticsectiontitle C1 l41
  |global_command_number:{2}
  |misc_args:A{on}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:on}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C6
   *normal_command@xref C1 l43
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{in-chap-empty-name}
     {ignorable_delimiter:{}
     {normal_text:in chap empty name}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@xref C2 l44
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{in-chap-empty-name}
     {ignorable_delimiter:{}
     {normal_text:in chap empty name}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:xat on t}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@xref C3 l45
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{in-chap-empty-name}
     {ignorable_delimiter:{}
     {normal_text:in chap empty name}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:xat on t}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:xat on o}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C6
   *normal_command@xref C1 l47
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{normal}
     {ignorable_delimiter:{}
     {normal_text:normal}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@xref C2 l48
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{normal}
     {ignorable_delimiter:{}
     {normal_text:normal}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:xat on nt}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@xref C3 l49
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{normal}
     {ignorable_delimiter:{}
     {normal_text:normal}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:xat on nt}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:xat on no}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C6
   *normal_command@xref C1 l51
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{space-before-brace}
     {ignorable_delimiter:{}
     {normal_text:space before brace}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@xref C2 l52
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{space-before-brace}
     {ignorable_delimiter:{}
     {normal_text:space before brace}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:xat on nt}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@xref C3 l53
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{space-before-brace}
     {ignorable_delimiter:{}
     {normal_text:space before brace}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:xat on nt}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:xat on no}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C4
   *normal_command@xref C1 l55
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{in-Top}
     {ignorable_delimiter:{}
     {normal_text:in Top}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@xref C1 l56
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{Not-here_0021}
     {ignorable_delimiter:{}
     {normal_text:Not here!}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l58 {chap1}
 |node_number:{4}
 |target_identifier:{chap1}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:chap1}
    {ignorable_space_after:\\n}
 *normal_command@chapter C4 l59 {chap1}
 |section_heading_number:{2}
 |section_level:{1}
 |section_number:{4}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:chap1}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@menu C10 l61
   *arguments_line C1
    *line_arg C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l62
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{secc2}
     {normal_text:secc2}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l63
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{in-Top}
     {normal_text:in Top}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l64
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{Not-here_0021}
     {normal_text:Not here!}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l65
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{in-chap-no-name}
     {normal_text:in chap no name}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l66
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{chap-space-before-brace-no-name}
     {normal_text:chap space before brace no name}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l67
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{normal}
     {normal_text:normal}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l68
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{space-before-brace}
     {normal_text:space before brace}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l69
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{in-chap-empty-name}
     {normal_text:in chap empty name}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 l70
   |text_arg:{menu}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 l72 {secc2}
 |node_number:{5}
 |target_identifier:{secc2}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:secc2}
    {ignorable_space_after:\\n}
 *normal_command@section C1 l73 {Secc2}
 |section_heading_number:{2.1}
 |section_level:{2}
 |section_number:{5}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Secc2}
    {ignorable_space_after:\\n}
';


$result_texis{'namedanchor'} = '@node Top
@top top

@namedanchor{in Top, @emph{n in Top}}

@node chap
@chapter chapter @namedanchor{Not here!, There} after

@namedanchor{in chap no name}
@namedanchor{in chap empty name, }

@namedanchor {chap space before brace no name}

Empty namedanchor
@namedanchor{ }.

@namedanchor{normal, here we are}
@namedanchor  {space before brace, point}

@node secc1
@section secc1

@xrefautomaticsectiontitle off

@xref{in chap no name}
@xref{in chap no name, t}
@xref{in chap no name, t, o}

@xref{chap space before brace no name}
@xref{chap space before brace no name, t}
@xref{chap space before brace no name, t, o}

@xref{normal}
@xref{normal, nt}
@xref{normal, nt, no}

@xref{space before brace}
@xref{space before brace, nt}
@xref{space before brace, nt, no}

@xrefautomaticsectiontitle on

@xref{in chap empty name}
@xref{in chap empty name, xat on t}
@xref{in chap empty name, xat on t, xat on o}

@xref{normal}
@xref{normal, xat on nt}
@xref{normal, xat on nt, xat on no}

@xref{space before brace}
@xref{space before brace, xat on nt}
@xref{space before brace, xat on nt, xat on no}

@xref{in Top}
@xref{Not here!}

@node chap1
@chapter chap1

@menu
* secc2::
* in Top::
* Not here!::
* in chap no name::
* chap space before brace no name::
* normal::
* space before brace::
* in chap empty name::
@end menu

@node secc2
@section Secc2
';


$result_texts{'namedanchor'} = 'top
***


1 chapter after
***************



Empty namedanchor
.


1.1 secc1
=========


in chap no name
in chap no name
in chap no name

chap space before brace no name
chap space before brace no name
chap space before brace no name

normal
normal
normal

space before brace
space before brace
space before brace


in chap empty name
in chap empty name
in chap empty name

normal
normal
normal

space before brace
space before brace
space before brace

in Top
Not here!

2 chap1
*******

* secc2::
* in Top::
* Not here!::
* in chap no name::
* chap space before brace no name::
* normal::
* space before brace::
* in chap empty name::

2.1 Secc2
=========
';

$result_errors{'namedanchor'} = '* W l7|@namedanchor should not appear on @chapter line
 warning: @namedanchor should not appear on @chapter line

* E l15|empty argument in @namedanchor
 empty argument in @namedanchor

';

$result_nodes_list{'namedanchor'} = '1|Top
 associated_section: top
 associated_title_command: top
 node_directions:
  next->chap
2|chap
 associated_section: 1 chapter @namedanchor{Not here!, There} after
 associated_title_command: 1 chapter @namedanchor{Not here!, There} after
 node_directions:
  next->chap1
  prev->Top
  up->Top
3|secc1
 associated_section: 1.1 secc1
 associated_title_command: 1.1 secc1
 node_directions:
  up->chap
4|chap1
 associated_section: 2 chap1
 associated_title_command: 2 chap1
 menus:
  secc2
  in Top
  Not here!
  in chap no name
  chap space before brace no name
  normal
  space before brace
  in chap empty name
 node_directions:
  prev->chap
  up->Top
5|secc2
 associated_section: 2.1 Secc2
 associated_title_command: 2.1 Secc2
 node_directions:
  next->in Top
  up->chap1
';

$result_sections_list{'namedanchor'} = '1|top
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->chapter @namedanchor{Not here!, There} after
 section_children:
  1|chapter @namedanchor{Not here!, There} after
  2|chap1
2|chapter @namedanchor{Not here!, There} after
 associated_anchor_command: chap
 associated_node: chap
 section_directions:
  next->chap1
  up->top
 toplevel_directions:
  next->chap1
  prev->top
  up->top
 section_children:
  1|secc1
3|secc1
 associated_anchor_command: secc1
 associated_node: secc1
 section_directions:
  up->chapter @namedanchor{Not here!, There} after
4|chap1
 associated_anchor_command: chap1
 associated_node: chap1
 section_directions:
  prev->chapter @namedanchor{Not here!, There} after
  up->top
 toplevel_directions:
  prev->chapter @namedanchor{Not here!, There} after
  up->top
 section_children:
  1|Secc2
5|Secc2
 associated_anchor_command: secc2
 associated_node: secc2
 section_directions:
  up->chap1
';

$result_sectioning_root{'namedanchor'} = 'level: -1
list:
 1|top
';

$result_headings_list{'namedanchor'} = '';


$result_converted{'plaintext'}->{'namedanchor'} = 'top
***

1 chapter after
***************

Empty namedanchor .

1.1 secc1
=========

See in chap no name See t: in chap no name See t: in chap no name

   See chap space before brace no name See t: chap space before brace no
name See t: chap space before brace no name

   See normal See nt: normal See nt: normal

   See space before brace See nt: space before brace See nt: space
before brace

   See in chap empty name See xat on t: in chap empty name See xat on t:
in chap empty name

   See normal See xat on nt: normal See xat on nt: normal

   See space before brace See xat on nt: space before brace See xat on
nt: space before brace

   See in Top See Not here!

2 chap1
*******

2.1 Secc2
=========

';


$result_converted{'html_text'}->{'namedanchor'} = '<div class="top-level-extent" id="Top">
<h1 class="top" id="top"><span>top<a class="copiable-link" href="#top"> &para;</a></span></h1>

<a class="namedanchor" id="in-Top"></a>
<ul class="mini-toc">
<li><a href="#chap">chapter <a class="namedanchor" id="Not-here_0021"></a>after</a></li>
<li><a href="#chap1">chap1</a></li>
</ul>
<hr>
<div class="chapter-level-extent" id="chap">
<h2 class="chapter" id="chapter-after"><span>1 chapter after<a class="copiable-link" href="#chapter-after"> &para;</a></span></h2>

<a class="namedanchor" id="in-chap-no-name"></a><a class="namedanchor" id="in-chap-empty-name"></a>
<a class="namedanchor" id="chap-space-before-brace-no-name"></a>
<p>Empty namedanchor
.
</p>
<a class="namedanchor" id="normal"></a><a class="namedanchor" id="space-before-brace"></a>
<ul class="mini-toc">
<li><a href="#secc1">secc1</a></li>
</ul>
<hr>
<div class="section-level-extent" id="secc1">
<h3 class="section" id="secc1-1"><span>1.1 secc1<a class="copiable-link" href="#secc1-1"> &para;</a></span></h3>


<p>See <a class="xref" href="#in-chap-no-name">in chap no name</a>
See <a class="xref" href="#in-chap-no-name">t</a>
See <a class="xref" href="#in-chap-no-name">o</a>
</p>
<p>See <a class="xref" href="#chap-space-before-brace-no-name">chap space before brace no name</a>
See <a class="xref" href="#chap-space-before-brace-no-name">t</a>
See <a class="xref" href="#chap-space-before-brace-no-name">o</a>
</p>
<p>See <a class="xref" href="#normal">normal</a>
See <a class="xref" href="#normal">nt</a>
See <a class="xref" href="#normal">no</a>
</p>
<p>See <a class="xref" href="#space-before-brace">space before brace</a>
See <a class="xref" href="#space-before-brace">nt</a>
See <a class="xref" href="#space-before-brace">no</a>
</p>

<p>See <a class="xref" href="#in-chap-empty-name">in chap empty name</a>
See <a class="xref" href="#in-chap-empty-name">xat on t</a>
See <a class="xref" href="#in-chap-empty-name">xat on o</a>
</p>
<p>See <a class="xref" href="#normal">here we are</a>
See <a class="xref" href="#normal">xat on nt</a>
See <a class="xref" href="#normal">xat on no</a>
</p>
<p>See <a class="xref" href="#space-before-brace">point</a>
See <a class="xref" href="#space-before-brace">xat on nt</a>
See <a class="xref" href="#space-before-brace">xat on no</a>
</p>
<p>See <a class="xref" href="#in-Top"><em class="emph">n in Top</em></a>
See <a class="xref" href="#Not-here_0021">There</a>
</p>
<hr>
</div>
</div>
<div class="chapter-level-extent" id="chap1">
<h2 class="chapter" id="chap1-1"><span>2 chap1<a class="copiable-link" href="#chap1-1"> &para;</a></span></h2>


<ul class="mini-toc">
<li><a href="#secc2">Secc2</a></li>
</ul>
<hr>
<div class="section-level-extent" id="secc2">
<h3 class="section" id="Secc2"><span>2.1 Secc2<a class="copiable-link" href="#Secc2"> &para;</a></span></h3>
</div>
</div>
</div>
';


$result_converted{'xml'}->{'namedanchor'} = '<node identifier="Top"><nodename> Top</nodename><nodenext automatic="on"> chap</nodenext></node>
<top><sectiontitle> top</sectiontitle>

<namedanchor><anchoridentifier identifier="in-Top">in Top</anchoridentifier><anchorname> <emph>n in Top</emph></anchorname></namedanchor>

</top>
<node identifier="chap"><nodename> chap</nodename><nodenext automatic="on"> chap1</nodenext><nodeprev automatic="on"> Top</nodeprev><nodeup automatic="on"> Top</nodeup></node>
<chapter><sectiontitle> chapter <namedanchor><anchoridentifier identifier="Not-here_0021">Not here!</anchoridentifier><anchorname> There</anchorname></namedanchor> after</sectiontitle>

<namedanchor><anchoridentifier identifier="in-chap-no-name">in chap no name</anchoridentifier></namedanchor>
<namedanchor><anchoridentifier identifier="in-chap-empty-name">in chap empty name</anchoridentifier><anchorname> </anchorname></namedanchor>

<namedanchor><anchoridentifier identifier="chap-space-before-brace-no-name"> </anchoridentifier><anchorname>chap space before brace no name</anchorname></namedanchor>

<para>Empty namedanchor
<namedanchor><anchoridentifier identifier=""> </anchoridentifier></namedanchor>.
</para>
<namedanchor><anchoridentifier identifier="normal">normal</anchoridentifier><anchorname> here we are</anchorname></namedanchor>
<namedanchor><anchoridentifier identifier="space-before-brace">  </anchoridentifier><anchorname>space before brace</anchorname></namedanchor>

<node identifier="secc1"><nodename> secc1</nodename><nodeup automatic="on"> chap</nodeup></node>
<section><sectiontitle> secc1</sectiontitle>

<xrefautomaticsectiontitle value="off" line=" off"></xrefautomaticsectiontitle>

<para><xref label="in-chap-no-name"><xrefnodename>in chap no name</xrefnodename></xref>
<xref label="in-chap-no-name"><xrefnodename>in chap no name</xrefnodename><xrefinfoname> t</xrefinfoname></xref>
<xref label="in-chap-no-name"><xrefnodename>in chap no name</xrefnodename><xrefinfoname> t</xrefinfoname><xrefprinteddesc> o</xrefprinteddesc></xref>
</para>
<para><xref label="chap-space-before-brace-no-name"><xrefnodename>chap space before brace no name</xrefnodename></xref>
<xref label="chap-space-before-brace-no-name"><xrefnodename>chap space before brace no name</xrefnodename><xrefinfoname> t</xrefinfoname></xref>
<xref label="chap-space-before-brace-no-name"><xrefnodename>chap space before brace no name</xrefnodename><xrefinfoname> t</xrefinfoname><xrefprinteddesc> o</xrefprinteddesc></xref>
</para>
<para><xref label="normal"><xrefnodename>normal</xrefnodename></xref>
<xref label="normal"><xrefnodename>normal</xrefnodename><xrefinfoname> nt</xrefinfoname></xref>
<xref label="normal"><xrefnodename>normal</xrefnodename><xrefinfoname> nt</xrefinfoname><xrefprinteddesc> no</xrefprinteddesc></xref>
</para>
<para><xref label="space-before-brace"><xrefnodename>space before brace</xrefnodename></xref>
<xref label="space-before-brace"><xrefnodename>space before brace</xrefnodename><xrefinfoname> nt</xrefinfoname></xref>
<xref label="space-before-brace"><xrefnodename>space before brace</xrefnodename><xrefinfoname> nt</xrefinfoname><xrefprinteddesc> no</xrefprinteddesc></xref>
</para>
<xrefautomaticsectiontitle value="on" line=" on"></xrefautomaticsectiontitle>

<para><xref label="in-chap-empty-name"><xrefnodename>in chap empty name</xrefnodename></xref>
<xref label="in-chap-empty-name"><xrefnodename>in chap empty name</xrefnodename><xrefinfoname> xat on t</xrefinfoname></xref>
<xref label="in-chap-empty-name"><xrefnodename>in chap empty name</xrefnodename><xrefinfoname> xat on t</xrefinfoname><xrefprinteddesc> xat on o</xrefprinteddesc></xref>
</para>
<para><xref label="normal"><xrefnodename>normal</xrefnodename></xref>
<xref label="normal"><xrefnodename>normal</xrefnodename><xrefinfoname> xat on nt</xrefinfoname></xref>
<xref label="normal"><xrefnodename>normal</xrefnodename><xrefinfoname> xat on nt</xrefinfoname><xrefprinteddesc> xat on no</xrefprinteddesc></xref>
</para>
<para><xref label="space-before-brace"><xrefnodename>space before brace</xrefnodename></xref>
<xref label="space-before-brace"><xrefnodename>space before brace</xrefnodename><xrefinfoname> xat on nt</xrefinfoname></xref>
<xref label="space-before-brace"><xrefnodename>space before brace</xrefnodename><xrefinfoname> xat on nt</xrefinfoname><xrefprinteddesc> xat on no</xrefprinteddesc></xref>
</para>
<para><xref label="in-Top"><xrefnodename>in Top</xrefnodename></xref>
<xref label="Not-here_0021"><xrefnodename>Not here!</xrefnodename></xref>
</para>
</section>
</chapter>
<node identifier="chap1"><nodename> chap1</nodename><nodeprev automatic="on"> chap</nodeprev><nodeup automatic="on"> Top</nodeup></node>
<chapter><sectiontitle> chap1</sectiontitle>

<menu endspaces=" ">
<menuentry>* <menunode>secc2</menunode>::<menudescription><pre xml:space="preserve">
</pre></menudescription></menuentry><menuentry>* <menunode>in Top</menunode>::<menudescription><pre xml:space="preserve">
</pre></menudescription></menuentry><menuentry>* <menunode>Not here!</menunode>::<menudescription><pre xml:space="preserve">
</pre></menudescription></menuentry><menuentry>* <menunode>in chap no name</menunode>::<menudescription><pre xml:space="preserve">
</pre></menudescription></menuentry><menuentry>* <menunode>chap space before brace no name</menunode>::<menudescription><pre xml:space="preserve">
</pre></menudescription></menuentry><menuentry>* <menunode>normal</menunode>::<menudescription><pre xml:space="preserve">
</pre></menudescription></menuentry><menuentry>* <menunode>space before brace</menunode>::<menudescription><pre xml:space="preserve">
</pre></menudescription></menuentry><menuentry>* <menunode>in chap empty name</menunode>::<menudescription><pre xml:space="preserve">
</pre></menudescription></menuentry></menu>

<node identifier="secc2"><nodename> secc2</nodename><nodenext automatic="on">in Top</nodenext><nodeup automatic="on"> chap1</nodeup></node>
<section><sectiontitle> Secc2</sectiontitle>
</section>
</chapter>
';


$result_converted{'docbook'}->{'namedanchor'} = '<chapter label="1" id="chap">
<title>chapter <anchor id="Not-here_0021"/>after</title>

<anchor id="in-chap-no-name"/><anchor id="in-chap-empty-name"/>
<anchor id="chap-space-before-brace-no-name"/>
<para>Empty namedanchor
.
</para>
<anchor id="normal"/><anchor id="space-before-brace"/>
<sect1 label="1.1" id="secc1">
<title>secc1</title>


<para>See <link linkend="in-chap-no-name">in chap no name</link>
See <link linkend="in-chap-no-name">t</link>
See <link linkend="in-chap-no-name">o</link>
</para>
<para>See <link linkend="chap-space-before-brace-no-name">chap space before brace no name</link>
See <link linkend="chap-space-before-brace-no-name">t</link>
See <link linkend="chap-space-before-brace-no-name">o</link>
</para>
<para>See <link linkend="normal">normal</link>
See <link linkend="normal">nt</link>
See <link linkend="normal">no</link>
</para>
<para>See <link linkend="space-before-brace">space before brace</link>
See <link linkend="space-before-brace">nt</link>
See <link linkend="space-before-brace">no</link>
</para>

<para>See <link linkend="in-chap-empty-name">in chap empty name</link>
See <link linkend="in-chap-empty-name">xat on t</link>
See <link linkend="in-chap-empty-name">xat on o</link>
</para>
<para>See <link linkend="normal">normal</link>
See <link linkend="normal">xat on nt</link>
See <link linkend="normal">xat on no</link>
</para>
<para>See <link linkend="space-before-brace">space before brace</link>
See <link linkend="space-before-brace">xat on nt</link>
See <link linkend="space-before-brace">xat on no</link>
</para>
<para>See <link linkend="in-Top">in Top</link>
See <link linkend="Not-here_0021">Not here!</link>
</para>
</sect1>
</chapter>
<chapter label="2" id="chap1">
<title>chap1</title>


<sect1 label="2.1" id="secc2">
<title>Secc2</title>
</sect1>
</chapter>
';


$result_converted{'latex_text'}->{'namedanchor'} = '\\begin{document}
\\label{anchor:Top}%
\\label{anchor:in-Top}%
\\Texinfochapter{{chapter \\label{anchor:Not-here_0021}%
after}}
\\label{anchor:chap}%

\\label{anchor:in-chap-no-name}%
\\label{anchor:in-chap-empty-name}%

\\label{anchor:chap-space-before-brace-no-name}%

Empty namedanchor
.

\\label{anchor:normal}%
\\label{anchor:space-before-brace}%

\\section{{secc1}}
\\label{anchor:secc1}%


See \\hyperref[anchor:in-chap-no-name]{[in chap no name], page~\\pageref*{anchor:in-chap-no-name}}
See \\hyperref[anchor:in-chap-no-name]{[in chap no name], page~\\pageref*{anchor:in-chap-no-name}}
See \\hyperref[anchor:in-chap-no-name]{[o], page~\\pageref*{anchor:in-chap-no-name}}

See \\hyperref[anchor:chap-space-before-brace-no-name]{[chap space before brace no name], page~\\pageref*{anchor:chap-space-before-brace-no-name}}
See \\hyperref[anchor:chap-space-before-brace-no-name]{[chap space before brace no name], page~\\pageref*{anchor:chap-space-before-brace-no-name}}
See \\hyperref[anchor:chap-space-before-brace-no-name]{[o], page~\\pageref*{anchor:chap-space-before-brace-no-name}}

See \\hyperref[anchor:normal]{[normal], page~\\pageref*{anchor:normal}}
See \\hyperref[anchor:normal]{[normal], page~\\pageref*{anchor:normal}}
See \\hyperref[anchor:normal]{[no], page~\\pageref*{anchor:normal}}

See \\hyperref[anchor:space-before-brace]{[space before brace], page~\\pageref*{anchor:space-before-brace}}
See \\hyperref[anchor:space-before-brace]{[space before brace], page~\\pageref*{anchor:space-before-brace}}
See \\hyperref[anchor:space-before-brace]{[no], page~\\pageref*{anchor:space-before-brace}}


See \\hyperref[anchor:in-chap-empty-name]{[chapter \\label{anchor:Not-here_0021}%
after], page~\\pageref*{anchor:in-chap-empty-name}}
See \\hyperref[anchor:in-chap-empty-name]{[chapter \\label{anchor:Not-here_0021}%
after], page~\\pageref*{anchor:in-chap-empty-name}}
See \\hyperref[anchor:in-chap-empty-name]{[xat on o], page~\\pageref*{anchor:in-chap-empty-name}}

See \\hyperref[anchor:normal]{[here we are], page~\\pageref*{anchor:normal}}
See \\hyperref[anchor:normal]{[here we are], page~\\pageref*{anchor:normal}}
See \\hyperref[anchor:normal]{[xat on no], page~\\pageref*{anchor:normal}}

See \\hyperref[anchor:space-before-brace]{[space before brace], page~\\pageref*{anchor:space-before-brace}}
See \\hyperref[anchor:space-before-brace]{[space before brace], page~\\pageref*{anchor:space-before-brace}}
See \\hyperref[anchor:space-before-brace]{[xat on no], page~\\pageref*{anchor:space-before-brace}}

See \\hyperref[anchor:in-Top]{[\\emph{n in Top}], page~\\pageref*{anchor:in-Top}}
See \\hyperref[anchor:Not-here_0021]{[There], page~\\pageref*{anchor:Not-here_0021}}

\\Texinfochapter{{chap1}}
\\label{anchor:chap1}%


\\section{{Secc2}}
\\label{anchor:secc2}%
';

1;
