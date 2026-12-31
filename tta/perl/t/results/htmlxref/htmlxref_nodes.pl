use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'htmlxref_nodes'} = '*document_root C9
 *before_node_section C2
  *before_beginning C2
   {raw:\\input texinfo @c -*-texinfo-*-\\n}
   {empty_line:\\n}
  *preamble
 *normal_command@node C1 test_refs.texi:l3 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C41 test_refs.texi:l4 {Test refs}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Test refs}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@menu C3 test_refs.texi:l6
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 test_refs.texi:l7
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{other-nodes}
     {normal_text:other nodes}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 test_refs.texi:l8
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@subheading C1 test_refs.texi:l10
  |global_command_number:{1}
  |heading_number:{1}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Testing distant nodes}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C5
   *normal_command@verb C1 test_refs.texi:l12
    *argument C5
     {ignorable_delimiter:{}
     {ignorable_delimiter::}
     {raw: a  node }
     {ignorable_delimiter::}
     {ignorable_delimiter:}}
   {normal_text: }
   *normal_command@ref C4 test_refs.texi:l12
    *argument C4
    |node_content:A{2|2}
     {ignorable_delimiter:{}
     {ignorable_leading_space: }
     {normal_text:a  node}
     {ignorable_leading_space: }
    *argument C1
     {ignorable_delimiter:,}
    *argument C1
     {ignorable_delimiter:,}
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:manual}
     {ignorable_delimiter:}}
   *normal_command@*
   {normal_text:\\n}
  *normal_command@example C3 test_refs.texi:l13
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C2
    {normal_text:mono : manual.html#a-node\\n}
    {normal_text:split: ../manual/a-node.html#a-node\\n}
   *normal_command@end C1 test_refs.texi:l16
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C4
   *normal_command@verb C1 test_refs.texi:l18
    *argument C5
     {ignorable_delimiter:{}
     {ignorable_delimiter:;}
     {raw::}
     {ignorable_delimiter:;}
     {ignorable_delimiter:}}
   {normal_text: }
   *normal_command@ref C4 test_refs.texi:l18
    *argument C2
    |node_content:A{1|1}
     {ignorable_delimiter:{}
     {normal_text::}
    *argument C1
     {ignorable_delimiter:,}
    *argument C1
     {ignorable_delimiter:,}
    *argument C3
     {ignorable_delimiter:,}
     {normal_text:manual}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  *normal_command@example C3 test_refs.texi:l19
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C2
    {normal_text:mono : manual.html#_003a\\n}
    {normal_text:split: ../manual/_003a.html#_003a\\n}
   *normal_command@end C1 test_refs.texi:l22
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C5
   *normal_command@verb C1 test_refs.texi:l24
    *argument C5
     {ignorable_delimiter:{}
     {ignorable_delimiter::}
     {raw:Top}
     {ignorable_delimiter::}
     {ignorable_delimiter:}}
   {normal_text: }
   *normal_command@ref C4 test_refs.texi:l24
    *argument C4
    |node_content:A{2|2}
     {ignorable_delimiter:{}
     {ignorable_leading_space: }
     {normal_text:top}
     {ignorable_leading_space: }
    *argument C1
     {ignorable_delimiter:,}
    *argument C1
     {ignorable_delimiter:,}
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:manual}
     {ignorable_delimiter:}}
   *normal_command@*
   {normal_text: \\n}
  *normal_command@example C3 test_refs.texi:l25
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C2
    {normal_text:mono : manual.html#Top\\n}
    {normal_text:split: ../manual/index.html#Top\\n}
   *normal_command@end C1 test_refs.texi:l28
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@subheading C1 test_refs.texi:l30
  |global_command_number:{2}
  |heading_number:{2}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Testing manual name}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C5
   *normal_command@verb C1 test_refs.texi:l32
    *argument C5
     {ignorable_delimiter:{}
     {ignorable_delimiter::}
     {raw:../manual/doc.texi}
     {ignorable_delimiter::}
     {ignorable_delimiter:}}
   {normal_text: }
   *normal_command@ref C4 test_refs.texi:l32
    *argument C2
    |node_content:A{1|1}
     {ignorable_delimiter:{}
     {normal_text:node}
    *argument C1
     {ignorable_delimiter:,}
    *argument C1
     {ignorable_delimiter:,}
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:../manual/doc}
     {ignorable_delimiter:}}
   *normal_command@*
   {normal_text:\\n}
  *normal_command@example C3 test_refs.texi:l33
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C2
    {normal_text:mono : doc.html#node\\n}
    {normal_text:split: ../doc/node.html#node\\n}
   *normal_command@end C1 test_refs.texi:l36
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@subheading C1 test_refs.texi:l38
  |global_command_number:{3}
  |heading_number:{3}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Testing local nodes}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C4
   *normal_command@verb C1 test_refs.texi:l40
    *argument C5
     {ignorable_delimiter:{}
     {ignorable_delimiter::}
     {raw:!_"#$%&\'()*+-.}
     {ignorable_delimiter::}
     {ignorable_delimiter:}}
   {normal_text: }
   *normal_command@ref C1 test_refs.texi:l40
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{_0021_005f_0022_0023_0024_0025_0026_0027_0028_0029_002a_002b_002d_002e}
     {ignorable_delimiter:{}
     {normal_text:!_"#$%&\'()*+-.}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  *normal_command@example C3 test_refs.texi:l41
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C1
    {normal_text:target: #_0021_005f_0022_0023_0024_0025_0026_0027_0028_0029_002a_002b_002d_002e\\n}
   *normal_command@end C1 test_refs.texi:l43
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C5
   *normal_command@verb C1 test_refs.texi:l45
    *argument C5
     {ignorable_delimiter:{}
     {ignorable_delimiter::}
     {raw:/;<=>?[\\]^_`|~}
     {ignorable_delimiter::}
     {ignorable_delimiter:}}
   {normal_text: }
   *normal_command@ref C1 test_refs.texi:l45
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{_002f_003b_003c_003d_003e_003f_005b_005c_005d_005e_005f_0060_007c_007e}
     {ignorable_delimiter:{}
     {normal_text:/;<=>?[\\]^_`|~}
     {ignorable_delimiter:}}
   *normal_command@*
   {normal_text:\\n}
  *normal_command@example C3 test_refs.texi:l46
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C1
    {normal_text:target: #_002f_003b_003c_003d_003e_003f_005b_005c_005d_005e_005f_0060_007c_007e\\n}
   *normal_command@end C1 test_refs.texi:l48
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C4
   *normal_command@verb C1 test_refs.texi:l50
    *argument C5
     {ignorable_delimiter:{}
     {ignorable_delimiter::}
     {raw:Top}
     {ignorable_delimiter::}
     {ignorable_delimiter:}}
   {normal_text: }
   *normal_command@ref C1 test_refs.texi:l50
    *argument C4
    |node_content:A{2|2}
    |normalized_target:{Top}
     {ignorable_delimiter:{}
     {ignorable_leading_space: }
     {normal_text:Top}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  *normal_command@example C3 test_refs.texi:l51
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C1
    {normal_text:target: #Top\\n}
   *normal_command@end C1 test_refs.texi:l53
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C4
   *normal_command@verb C1 test_refs.texi:l55
    *argument C5
     {ignorable_delimiter:{}
     {ignorable_delimiter::}
     {raw: local   node}
     {ignorable_delimiter::}
     {ignorable_delimiter:}}
   {normal_text: }
   *normal_command@ref C1 test_refs.texi:l55
    *argument C4
    |node_content:A{2|2}
    |normalized_target:{local-node}
     {ignorable_delimiter:{}
     {ignorable_leading_space:  }
     {normal_text:local   node}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  *normal_command@example C3 test_refs.texi:l56
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C1
    {normal_text:target: #local-node\\n}
   *normal_command@end C1 test_refs.texi:l58
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@c C1
   *argument C3
    {ignorable_leading_space: }
    {raw:before 2026 was a reference to the mtexinfo external manual}
    {ignorable_leading_space:\\n}
  *paragraph C4
   *normal_command@verb C1 test_refs.texi:l61
    *argument C5
     {ignorable_delimiter:{}
     {ignorable_delimiter::}
     {raw:(mtexinfo)Cross References}
     {ignorable_delimiter::}
     {ignorable_delimiter:}}
   {normal_text: }
   *normal_command@ref C1 test_refs.texi:l61
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{_0028mtexinfo_0029Cross-References}
     {ignorable_delimiter:{}
     {normal_text:(mtexinfo)Cross References}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  *normal_command@example C3 test_refs.texi:l62
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C1
    {normal_text:target: #_0028mtexinfo_0029Cross-References\\n}
   *normal_command@end C1 test_refs.texi:l64
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@anchor C1 test_refs.texi:l66
  |target_identifier:{_0028mtexinfo_0029Cross-References}
   *argument C3
    {ignorable_delimiter:{}
    {normal_text:(mtexinfo)Cross References}
    {ignorable_delimiter:}}
  {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 test_refs.texi:l68 {other nodes}
 |node_number:{2}
 |target_identifier:{other-nodes}
  *arguments_line C4
   *argument C2
    {ignorable_leading_space: }
    {normal_text:other nodes}
   *argument C3
   |node_content:A{2|2}
   |normalized_target:{_0021_005f_0022_0023_0024_0025_0026_0027_0028_0029_002a_002b_002d_002e}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:!_"#$%&\'()*+-.}
   *argument C3
   |node_content:A{2|2}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:Top}
   *argument C4
   |node_content:A{2|2}
   |normalized_target:{Top}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C9 test_refs.texi:l69 {Chapter with nodes}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Chapter with nodes}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@example C3 test_refs.texi:l71
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C1
    {normal_text:id: other-nodes\\n}
   *normal_command@end C1 test_refs.texi:l73
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C4
   *normal_command@verb C1 test_refs.texi:l75
    *argument C5
     {ignorable_delimiter:{}
     {ignorable_delimiter::}
     {raw:Top}
     {ignorable_delimiter::}
     {ignorable_delimiter:}}
   {normal_text: }
   *normal_command@ref C1 test_refs.texi:l75
    *argument C4
    |node_content:A{2|2}
    |normalized_target:{Top}
     {ignorable_delimiter:{}
     {ignorable_leading_space: }
     {normal_text:Top}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  *normal_command@example C3 test_refs.texi:l76
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C1
    {normal_text:target: #Top\\n}
   *normal_command@end C1 test_refs.texi:l78
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@menu C5 test_refs.texi:l80
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 test_refs.texi:l81
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{_0021_005f_0022_0023_0024_0025_0026_0027_0028_0029_002a_002b_002d_002e}
     {normal_text:!_"#$%&\'()*+-.}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 test_refs.texi:l82
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{_002f_003b_003c_003d_003e_003f_005b_005c_005d_005e_005f_0060_007c_007e}
     {normal_text:/;<=>?[\\]^_`|~}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 test_refs.texi:l83
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{local-node}
     {normal_text:local node}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 test_refs.texi:l84
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C3 test_refs.texi:l86 {!_"#$%&\'()*+-.}
 |node_number:{3}
 |target_identifier:{_0021_005f_0022_0023_0024_0025_0026_0027_0028_0029_002a_002b_002d_002e}
  *arguments_line C4
   *argument C2
    {ignorable_leading_space: }
    {normal_text:!_"#$%&\'()*+-.}
   *argument C3
   |node_content:A{2|2}
   |normalized_target:{_002f_003b_003c_003d_003e_003f_005b_005c_005d_005e_005f_0060_007c_007e}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:/;<=>?[\\]^_`|~}
   *argument C3
   |node_content:A{2|2}
   |normalized_target:{other-nodes}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:other nodes}
   *argument C4
   |node_content:A{2|2}
   |normalized_target:{other-nodes}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:other nodes}
    {ignorable_leading_space:\\n}
  *normal_command@example C3 test_refs.texi:l87
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C1
    {normal_text:id: _0021_005f_0022_0023_0024_0025_0026_0027_0028_0029_002a_002b_002d_002e\\n}
   *normal_command@end C1 test_refs.texi:l89
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C3 test_refs.texi:l91 {/;<=>?[\\]^_`|~}
 |node_number:{4}
 |target_identifier:{_002f_003b_003c_003d_003e_003f_005b_005c_005d_005e_005f_0060_007c_007e}
  *arguments_line C4
   *argument C2
    {ignorable_leading_space: }
    {normal_text:/;<=>?[\\]^_`|~}
   *argument C2
   |node_content:A{1|1}
   |normalized_target:{local-node}
    {ignorable_delimiter:,}
    {normal_text:local   node}
   *argument C2
   |node_content:A{1|1}
   |normalized_target:{_0021_005f_0022_0023_0024_0025_0026_0027_0028_0029_002a_002b_002d_002e}
    {ignorable_delimiter:,}
    {normal_text:!_"#$%&\'()*+-.}
   *argument C4
   |node_content:A{2|2}
   |normalized_target:{other-nodes}
    {ignorable_delimiter:,}
    {ignorable_leading_space: }
    {normal_text:other nodes}
    {ignorable_leading_space:\\n}
  *normal_command@example C3 test_refs.texi:l92
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C1
    {normal_text:id: 002f_003b_003c_003d_003e_003f_005b_005c_005d_005e_005f_0060_007c_007e\\n}
   *normal_command@end C1 test_refs.texi:l94
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C3 test_refs.texi:l96 {local   node}
 |node_number:{5}
 |target_identifier:{local-node}
  *arguments_line C4
   *argument C2
    {ignorable_leading_space:  }
    {normal_text:local   node}
   *argument C1
    {ignorable_delimiter:,}
   *argument C2
   |node_content:A{1|1}
   |normalized_target:{_002f_003b_003c_003d_003e_003f_005b_005c_005d_005e_005f_0060_007c_007e}
    {ignorable_delimiter:,}
    {normal_text:/;<=>?[\\]^_`|~}
   *argument C3
   |node_content:A{1|1}
   |normalized_target:{other-nodes}
    {ignorable_delimiter:,}
    {normal_text:other nodes}
    {ignorable_leading_space:\\n}
  *normal_command@example C3 test_refs.texi:l97
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C1
    {normal_text:id: local-node\\n}
   *normal_command@end C1 test_refs.texi:l99
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@bye C1
  *argument C1
   {ignorable_leading_space:\\n}
';


$result_texis{'htmlxref_nodes'} = '\\input texinfo @c -*-texinfo-*-

@node Top
@top Test refs

@menu
* other nodes::
@end menu

@subheading Testing distant nodes

@verb{: a  node :} @ref{ a  node ,,, manual}@*
@example
mono : manual.html#a-node
split: ../manual/a-node.html#a-node
@end example

@verb{;:;} @ref{:,,,manual}
@example
mono : manual.html#_003a
split: ../manual/_003a.html#_003a
@end example

@verb{:Top:} @ref{ top ,,, manual}@* 
@example
mono : manual.html#Top
split: ../manual/index.html#Top
@end example

@subheading Testing manual name

@verb{:../manual/doc.texi:} @ref{node,,, ../manual/doc}@*
@example
mono : doc.html#node
split: ../doc/node.html#node
@end example

@subheading Testing local nodes

@verb{:!_"#$%&\'()*+-.:} @ref{!_"#$%&\'()*+-.}
@example
target: #_0021_005f_0022_0023_0024_0025_0026_0027_0028_0029_002a_002b_002d_002e
@end example

@verb{:/;<=>?[\\]^_`|~:} @ref{/;<=>?[\\]^_`|~}@*
@example
target: #_002f_003b_003c_003d_003e_003f_005b_005c_005d_005e_005f_0060_007c_007e
@end example

@verb{:Top:} @ref{ Top}
@example
target: #Top
@end example

@verb{: local   node:} @ref{  local   node}
@example
target: #local-node
@end example

@c before 2026 was a reference to the mtexinfo external manual
@verb{:(mtexinfo)Cross References:} @ref{(mtexinfo)Cross References}
@example
target: #_0028mtexinfo_0029Cross-References
@end example

@anchor{(mtexinfo)Cross References}

@node other nodes, !_"#$%&\'()*+-., Top, Top
@chapter Chapter with nodes

@example
id: other-nodes
@end example

@verb{:Top:} @ref{ Top}
@example
target: #Top
@end example

@menu
* !_"#$%&\'()*+-.::
* /;<=>?[\\]^_`|~::
* local node::
@end menu

@node !_"#$%&\'()*+-., /;<=>?[\\]^_`|~, other nodes, other nodes
@example
id: _0021_005f_0022_0023_0024_0025_0026_0027_0028_0029_002a_002b_002d_002e
@end example

@node /;<=>?[\\]^_`|~,local   node,!_"#$%&\'()*+-., other nodes
@example
id: 002f_003b_003c_003d_003e_003f_005b_005c_005d_005e_005f_0060_007c_007e
@end example

@node  local   node,,/;<=>?[\\]^_`|~,other nodes
@example
id: local-node
@end example

@bye
';


$result_texts{'htmlxref_nodes'} = 'Test refs
*********

* other nodes::

Testing distant nodes
---------------------

 a  node  a  node

mono : manual.html#a-node
split: ../manual/a-node.html#a-node

: :
mono : manual.html#_003a
split: ../manual/_003a.html#_003a

Top top
 
mono : manual.html#Top
split: ../manual/index.html#Top

Testing manual name
-------------------

../manual/doc.texi node

mono : doc.html#node
split: ../doc/node.html#node

Testing local nodes
-------------------

!_"#$%&\'()*+-. !_"#$%&\'()*+-.
target: #_0021_005f_0022_0023_0024_0025_0026_0027_0028_0029_002a_002b_002d_002e

/;<=>?[\\]^_`|~ /;<=>?[\\]^_`|~

target: #_002f_003b_003c_003d_003e_003f_005b_005c_005d_005e_005f_0060_007c_007e

Top Top
target: #Top

 local   node local   node
target: #local-node

(mtexinfo)Cross References (mtexinfo)Cross References
target: #_0028mtexinfo_0029Cross-References


1 Chapter with nodes
********************

id: other-nodes

Top Top
target: #Top

* !_"#$%&\'()*+-.::
* /;<=>?[\\]^_`|~::
* local node::

id: _0021_005f_0022_0023_0024_0025_0026_0027_0028_0029_002a_002b_002d_002e

id: 002f_003b_003c_003d_003e_003f_005b_005c_005d_005e_005f_0060_007c_007e

id: local-node

';

$result_errors{'htmlxref_nodes'} = '* E test_refs.texi:l66|syntax for an external node used for `(mtexinfo)Cross References\'
 syntax for an external node used for `(mtexinfo)Cross References\'

';

$result_nodes_list{'htmlxref_nodes'} = '1|Top
 associated_section: Test refs
 associated_title_command: Test refs
 menus:
  other nodes
 node_directions:
  next->other nodes
2|other nodes
 associated_section: 1 Chapter with nodes
 associated_title_command: 1 Chapter with nodes
 menus:
  !_"#$%&\'()*+-.
  /;<=>?[\\]^_`|~
  local node
 node_directions:
  next->!_"#$%&\'()*+-.
  prev->Top
  up->Top
3|!_"#$%&\'()*+-.
 node_directions:
  next->/;<=>?[\\]^_`|~
  prev->other nodes
  up->other nodes
4|/;<=>?[\\]^_`|~
 node_directions:
  next->local   node
  prev->!_"#$%&\'()*+-.
  up->other nodes
5|local   node
 node_directions:
  prev->/;<=>?[\\]^_`|~
  up->other nodes
';

$result_sections_list{'htmlxref_nodes'} = '1|Test refs
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->Chapter with nodes
 section_children:
  1|Chapter with nodes
2|Chapter with nodes
 associated_anchor_command: other nodes
 associated_node: other nodes
 section_directions:
  up->Test refs
 toplevel_directions:
  prev->Test refs
  up->Test refs
';

$result_sectioning_root{'htmlxref_nodes'} = 'level: -1
list:
 1|Test refs
';

$result_headings_list{'htmlxref_nodes'} = '1|Testing distant nodes
2|Testing manual name
3|Testing local nodes
';

$result_converted_errors{'file_html'}->{'htmlxref_nodes'} = '* W htmlxref-test.cnf:l15|unrecognized type: foo
 warning: unrecognized type: foo

* W htmlxref-test.cnf:l16|missing type
 warning: missing type

';

1;
