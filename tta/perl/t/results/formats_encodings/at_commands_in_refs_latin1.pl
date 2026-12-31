use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'at_commands_in_refs_latin1'} = '*document_root C55
 *before_node_section C1
  *preamble C3
   *normal_command@setfilename C1 at_commands_in_refs_latin1.texi:l1
   |text_arg:{at_commands_in_refs_latin1.info}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:at_commands_in_refs_latin1.info}
     {ignorable_space_after:\\n}
   *normal_command@documentencoding C1 at_commands_in_refs_latin1.texi:l2
   |global_command_number:{1}
   |input_encoding_name:{iso-8859-15}
   |text_arg:{ISO-8859-15}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:ISO-8859-15}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >include<start;1><p:1>
    >*normal_command@include C1 at_commands_in_refs_latin1.texi:l4
    >|text_arg:{at_commands_in_refs.texi}
     >*line_arg C3
      >{ignorable_leading_space: }
      >{normal_text:at_commands_in_refs.texi}
      >{ignorable_space_after:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
 *normal_command@top C4 at_commands_in_refs.texi:l2 {Top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@menu C28 at_commands_in_refs.texi:l4
   *arguments_line C1
    *line_arg C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l5
    {normal_text:* }
    *menu_entry_node C5
    |node_content:A{0|4}
    |normalized_target:{-_007b-_007d}
     *normal_command@-
     {normal_text: }
     *normal_command@{
     {normal_text: }
     *normal_command@}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l6
    {normal_text:* }
    *menu_entry_node C17
    |node_content:A{0|16}
    |normalized_target:{-_0021-_002e-_002e-_003f-_0040}
     *normal_command@ 
     {normal_text: }
     *normal_command@\\t
     {normal_text: }
     *normal_command@!
     {normal_text: }
     *normal_command@*
     {normal_text: }
     *normal_command@.
     {normal_text: }
     *normal_command@:
     {normal_text: .}
     *normal_command@:
     {normal_text: }
     *normal_command@?
     {normal_text: }
     *normal_command@@
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l7
    {normal_text:* }
    *menu_entry_node C9
    |node_content:A{0|8}
    |normalized_target:{_0040-_007b-_007d-_005c-_0023}
     *normal_command@atchar C1 at_commands_in_refs.texi:l7
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@lbracechar C1 at_commands_in_refs.texi:l7
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@rbracechar C1 at_commands_in_refs.texi:l7
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@backslashchar C1 at_commands_in_refs.texi:l7
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@hashchar C1 at_commands_in_refs.texi:l7
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l8
    {normal_text:* }
    *menu_entry_node C9
    |node_content:A{0|8}
    |normalized_target:{LaTeX-TeX-_002c-_2026-_002e_002e_002e}
     *normal_command@LaTeX C1 at_commands_in_refs.texi:l8
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@TeX C1 at_commands_in_refs.texi:l8
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@comma C1 at_commands_in_refs.texi:l8
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@dots C1 at_commands_in_refs.texi:l8
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@enddots C1 at_commands_in_refs.texi:l8
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l9
    {normal_text:* }
    *menu_entry_node C5
    |node_content:A{0|4}
    |normalized_target:{error_002d_002d_003e-_20ac-_00a1}
     *normal_command@error C1 at_commands_in_refs.texi:l9
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@euro C1 at_commands_in_refs.texi:l9
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@exclamdown C1 at_commands_in_refs.texi:l9
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l10
    {normal_text:* }
    *menu_entry_node C5
    |node_content:A{0|4}
    |normalized_target:{_00aa-_00ba-_00bf}
     *normal_command@ordf C1 at_commands_in_refs.texi:l10
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@ordm C1 at_commands_in_refs.texi:l10
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@questiondown C1 at_commands_in_refs.texi:l10
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l11
    {normal_text:* }
    *menu_entry_node C6
    |node_content:A{0|5}
    |normalized_target:{a-b-_00e5}
     {normal_text:a}
     *normal_command@tie C1 at_commands_in_refs.texi:l11
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text:b }
     *normal_command@today C1 at_commands_in_refs.texi:l11
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@aa C1 at_commands_in_refs.texi:l11
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l12
    {normal_text:* }
    *menu_entry_node C25
    |node_content:A{0|24}
    |normalized_target:{_00c5-_00e6-_0153-_00c6-_0152-_00f8-_00d8-_00df-_0142-_0141-_00d0-_00f0-_00fe}
     *normal_command@AA C1 at_commands_in_refs.texi:l12
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@ae C1 at_commands_in_refs.texi:l12
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@oe C1 at_commands_in_refs.texi:l12
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@AE C1 at_commands_in_refs.texi:l12
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@OE C1 at_commands_in_refs.texi:l12
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@o C1 at_commands_in_refs.texi:l12
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@O C1 at_commands_in_refs.texi:l12
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@ss C1 at_commands_in_refs.texi:l12
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@l C1 at_commands_in_refs.texi:l12
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@L C1 at_commands_in_refs.texi:l12
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@DH C1 at_commands_in_refs.texi:l12
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@dh C1 at_commands_in_refs.texi:l12
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@th C1 at_commands_in_refs.texi:l12
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l13
    {normal_text:* }
    *menu_entry_node C21
    |node_content:A{0|20}
    |normalized_target:{_00e4-_1ebd-_00ee-_00e2-_00e0-_00e9-_00e7-_0113-e_030a-e_030b-_0119}
     *normal_command@" C1 at_commands_in_refs.texi:l13
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:a}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@~ C1 at_commands_in_refs.texi:l13
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@^ C1 at_commands_in_refs.texi:l13
      *brace_arg C3
       {ignorable_delimiter:{}
       *normal_command@dotless C1 at_commands_in_refs.texi:l13
        *brace_arg C3
         {ignorable_delimiter:{}
         {normal_text:i}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@^ C1 at_commands_in_refs.texi:l13
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:a}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@` C1 at_commands_in_refs.texi:l13
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:a}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@\' C1 at_commands_in_refs.texi:l13
      *following_arg C1
       {normal_text:e}
     {normal_text: }
     *normal_command@, C1 at_commands_in_refs.texi:l13
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:c}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@= C1 at_commands_in_refs.texi:l13
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@ringaccent C1 at_commands_in_refs.texi:l13
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@H C1 at_commands_in_refs.texi:l13
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@ogonek C1 at_commands_in_refs.texi:l13
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:e}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l14
    {normal_text:* }
    *menu_entry_node C13
    |node_content:A{0|12}
    |normalized_target:{_0117-_0115-e_0332-_1eb9-_011b-_0237-e_0361e}
     *normal_command@dotaccent C1 at_commands_in_refs.texi:l14
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@u C1 at_commands_in_refs.texi:l14
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@ubaraccent C1 at_commands_in_refs.texi:l14
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@udotaccent C1 at_commands_in_refs.texi:l14
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@v C1 at_commands_in_refs.texi:l14
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@dotless C1 at_commands_in_refs.texi:l14
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:j}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@tieaccent C1 at_commands_in_refs.texi:l14
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:ee}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l15
    {normal_text:* }
    *menu_entry_node C5
    |node_content:A{0|4}
    |normalized_target:{_0131-_1e14-_1e08}
     *normal_command@dotless C1 at_commands_in_refs.texi:l15
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:i}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@` C1 at_commands_in_refs.texi:l15
      *brace_arg C3
       {ignorable_delimiter:{}
       *normal_command@= C1 at_commands_in_refs.texi:l15
        *following_arg C1
         {normal_text:E}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@, C1 at_commands_in_refs.texi:l15
      *brace_arg C3
       {ignorable_delimiter:{}
       *normal_command@\' C1 at_commands_in_refs.texi:l15
        *following_arg C1
         {normal_text:C}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l16
    {normal_text:* }
    *menu_entry_node C11
    |node_content:A{0|10}
    |normalized_target:{_201c-_201d-_2018-_2019-_201e-_201a}
     *normal_command@quotedblleft C1 at_commands_in_refs.texi:l16
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@quotedblright C1 at_commands_in_refs.texi:l16
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@quoteleft C1 at_commands_in_refs.texi:l16
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@quoteright C1 at_commands_in_refs.texi:l16
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@quotedblbase C1 at_commands_in_refs.texi:l16
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@quotesinglbase C1 at_commands_in_refs.texi:l16
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l17
    {normal_text:* }
    *menu_entry_node C11
    |node_content:A{0|10}
    |normalized_target:{_00ab-_00bb-_00ab-_00bb-_2039-_203a}
     *normal_command@guillemetleft C1 at_commands_in_refs.texi:l17
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@guillemetright C1 at_commands_in_refs.texi:l17
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@guillemotleft C1 at_commands_in_refs.texi:l17
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@guillemotright C1 at_commands_in_refs.texi:l17
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@guilsinglleft C1 at_commands_in_refs.texi:l17
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@guilsinglright C1 at_commands_in_refs.texi:l17
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l18
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{_0060_0060-_0027_0027-_002d_002d_002d-_002d_002d-_0060-_0027}
     {normal_text:`` \'\' --- -- ` \'}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l19
    {normal_text:* }
    *menu_entry_node C5
    |node_content:A{0|4}
    |normalized_target:{AAA-AAA-BBB}
     *normal_command@acronym C2 at_commands_in_refs.texi:l19
      *brace_arg C2
       {ignorable_delimiter:{}
       {normal_text:AAA}
      *brace_arg C4
       {ignorable_delimiter:,}
       {ignorable_leading_space: }
       {normal_text:fff}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@acronym C1 at_commands_in_refs.texi:l19
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:AAA}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@acronym C1 at_commands_in_refs.texi:l19
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:BBB}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l20
    {normal_text:* }
    *menu_entry_node C5
    |node_content:A{0|4}
    |normalized_target:{CCC-CCC-DDD}
     *normal_command@abbr C2 at_commands_in_refs.texi:l20
      *brace_arg C2
       {ignorable_delimiter:{}
       {normal_text:CCC}
      *brace_arg C4
       {ignorable_delimiter:,}
       {ignorable_leading_space: }
       {normal_text:rrr}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@abbr C1 at_commands_in_refs.texi:l20
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:CCC}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@abbr C1 at_commands_in_refs.texi:l20
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:DDD}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l21
    {normal_text:* }
    *menu_entry_node C3
    |node_content:A{0|2}
    |normalized_target:{someone_0040somewher-no_005fexplain_0040there}
     *normal_command@email C2 at_commands_in_refs.texi:l21
      *brace_arg C4
       {ignorable_delimiter:{}
       {normal_text:someone}
       *normal_command@@
       {normal_text:somewher}
      *brace_arg C4
       {ignorable_delimiter:,}
       {ignorable_leading_space: }
       {normal_text:the someone}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@email C1 at_commands_in_refs.texi:l21
      *brace_arg C5
       {ignorable_delimiter:{}
       {normal_text:no_explain}
       *normal_command@@
       {normal_text:there}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l22
    {normal_text:* }
    *menu_entry_node C3
    |node_content:A{0|2}
    |normalized_target:{f_002d_002dile1-f_002d_002dile}
     *normal_command@image C1 at_commands_in_refs.texi:l22
     |input_encoding_name:{iso-8859-15}
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:f--ile1}
       {ignorable_delimiter:}}
     {normal_text:  }
     *normal_command@image C5 at_commands_in_refs.texi:l22
     |input_encoding_name:{iso-8859-15}
      *brace_arg C2
       {ignorable_delimiter:{}
       {normal_text:f--ile}
      *brace_arg C2
       {ignorable_delimiter:,}
       {normal_text:aze}
      *brace_arg C2
       {ignorable_delimiter:,}
       {normal_text:az}
      *brace_arg C2
       {ignorable_delimiter:,}
       {normal_text:alt}
      *brace_arg C3
       {ignorable_delimiter:,}
       {normal_text:e--xt}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l23
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{-_0040-_007b_007d-_002e-}
     *normal_command@verb C1 at_commands_in_refs.texi:l23
      *brace_arg C5
       {ignorable_delimiter:{}
       {ignorable_delimiter:.}
       {raw: @ {} . }
       {ignorable_delimiter:.}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l24
    {normal_text:* }
    *menu_entry_node C17
    |node_content:A{0|16}
    |normalized_target:{cite-asis-in-_0040w-b-in-r-sc-str-t-var-dfn-i}
     *normal_command@cite C1 at_commands_in_refs.texi:l24
      *brace_arg C4
       {ignorable_delimiter:{}
       {normal_text:cite }
       *normal_command@asis C1 at_commands_in_refs.texi:l24
        *brace_arg C3
         {ignorable_delimiter:{}
         {normal_text:asis}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@w C1 at_commands_in_refs.texi:l24
      *brace_arg C6
       {ignorable_delimiter:{}
       {normal_text:in }
       *normal_command@@
       {normal_text:w }
       *normal_command@b C1 at_commands_in_refs.texi:l24
        *brace_arg C3
         {ignorable_delimiter:{}
         {normal_text:b}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@r C1 at_commands_in_refs.texi:l24
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:in r}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@sc C1 at_commands_in_refs.texi:l24
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:sc}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@strong C1 at_commands_in_refs.texi:l24
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:str}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@t C1 at_commands_in_refs.texi:l24
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:t}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@var C1 at_commands_in_refs.texi:l24
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:var}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@dfn C1 at_commands_in_refs.texi:l24
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:dfn}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@i C1 at_commands_in_refs.texi:l24
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:i}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l25
    {normal_text:* }
    *menu_entry_node C13
    |node_content:A{0|12}
    |normalized_target:{env-code-option-samp-command-file-C_002dx-ESC}
     *normal_command@env C1 at_commands_in_refs.texi:l25
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:env}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@code C1 at_commands_in_refs.texi:l25
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:code}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@option C1 at_commands_in_refs.texi:l25
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:option}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@samp C1 at_commands_in_refs.texi:l25
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:samp}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@command C1 at_commands_in_refs.texi:l25
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:command}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@file C1 at_commands_in_refs.texi:l25
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:file}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@kbd C1 at_commands_in_refs.texi:l25
      *brace_arg C4
       {ignorable_delimiter:{}
       {normal_text:C-x }
       *normal_command@key C1 at_commands_in_refs.texi:l25
        *brace_arg C3
         {ignorable_delimiter:{}
         {normal_text:ESC}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l26
    {normal_text:* }
    *menu_entry_node C2
    |node_content:A{0|1}
    |normalized_target:{8_002e27in}
     {normal_text:8.27}
     *normal_command@dmn C1 at_commands_in_refs.texi:l26
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:in}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l27
    {normal_text:* }
    *menu_entry_node C3
    |node_content:A{0|2}
    |normalized_target:{sansserif-slanted}
     *normal_command@sansserif C1 at_commands_in_refs.texi:l27
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:sansserif}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@slanted C1 at_commands_in_refs.texi:l27
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:slanted}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l28
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{indicateurl}
     *normal_command@indicateurl C1 at_commands_in_refs.texi:l28
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:indicateurl}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l29
    {normal_text:* }
    *menu_entry_node C3
    |node_content:A{0|2}
    |normalized_target:{gH-3rd}
     *normal_command@sub C1 at_commands_in_refs.texi:l29
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:g}
       {ignorable_delimiter:}}
     {normal_text:H 3}
     *normal_command@sup C1 at_commands_in_refs.texi:l29
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:rd}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 at_commands_in_refs.texi:l30
    {normal_text:* }
    *menu_entry_node C5
    |node_content:A{0|4}
    |normalized_target:{http_003a_002f_002fsomewhere_005faaa-url-_002fman_002ecgi_002f1_002fls}
     *normal_command@url C1 at_commands_in_refs.texi:l30
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:http://somewhere_aaa}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@url C2 at_commands_in_refs.texi:l30
      *brace_arg C2
       {ignorable_delimiter:{}
       {normal_text:url}
      *brace_arg C4
       {ignorable_delimiter:,}
       {ignorable_leading_space: }
       {normal_text:text}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@uref C3 at_commands_in_refs.texi:l30
      *brace_arg C2
       {ignorable_delimiter:{}
       {normal_text:/man.cgi/1/ls}
      *brace_arg C1
       {ignorable_delimiter:,}
      *brace_arg C3
       {ignorable_delimiter:,}
       {normal_text:ls}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 at_commands_in_refs.texi:l31
   |text_arg:{menu}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l33 {@- @{ @}}
 |node_number:{2}
 |target_identifier:{-_007b-_007d}
  *arguments_line C1
   *line_arg C7
    {ignorable_leading_space: }
    *normal_command@-
    {normal_text: }
    *normal_command@{
    {normal_text: }
    *normal_command@}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l34 {@- @{ @}}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *line_arg C7
    {ignorable_leading_space: }
    *normal_command@-
    {normal_text: }
    *normal_command@{
    {normal_text: }
    *normal_command@}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l36 {@  @	 @! @* @. @: .@: @? @@}
 |node_number:{3}
 |target_identifier:{-_0021-_002e-_002e-_003f-_0040}
  *arguments_line C1
   *line_arg C19
    {ignorable_leading_space: }
    *normal_command@ 
    {normal_text: }
    *normal_command@\\t
    {normal_text: }
    *normal_command@!
    {normal_text: }
    *normal_command@*
    {normal_text: }
    *normal_command@.
    {normal_text: }
    *normal_command@:
    {normal_text: .}
    *normal_command@:
    {normal_text: }
    *normal_command@?
    {normal_text: }
    *normal_command@@
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l37 {@  @	 @! @* @. @: .@: @? @@}
 |section_heading_number:{2}
 |section_level:{1}
 |section_number:{3}
  *arguments_line C1
   *line_arg C19
    {ignorable_leading_space: }
    *normal_command@ 
    {normal_text: }
    *normal_command@\\t
    {normal_text: }
    *normal_command@!
    {normal_text: }
    *normal_command@*
    {normal_text: }
    *normal_command@.
    {normal_text: }
    *normal_command@:
    {normal_text: .}
    *normal_command@:
    {normal_text: }
    *normal_command@?
    {normal_text: }
    *normal_command@@
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l39 {@atchar{} @lbracechar{} @rbracechar{} @backslashchar{} @hashchar{}}
 |node_number:{4}
 |target_identifier:{_0040-_007b-_007d-_005c-_0023}
  *arguments_line C1
   *line_arg C11
    {ignorable_leading_space: }
    *normal_command@atchar C1 at_commands_in_refs.texi:l39
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@lbracechar C1 at_commands_in_refs.texi:l39
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@rbracechar C1 at_commands_in_refs.texi:l39
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@backslashchar C1 at_commands_in_refs.texi:l39
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@hashchar C1 at_commands_in_refs.texi:l39
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l40 {@atchar{} @lbracechar{} @rbracechar{} @backslashchar{} @hashchar{}}
 |section_heading_number:{3}
 |section_level:{1}
 |section_number:{4}
  *arguments_line C1
   *line_arg C11
    {ignorable_leading_space: }
    *normal_command@atchar C1 at_commands_in_refs.texi:l40
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@lbracechar C1 at_commands_in_refs.texi:l40
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@rbracechar C1 at_commands_in_refs.texi:l40
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@backslashchar C1 at_commands_in_refs.texi:l40
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@hashchar C1 at_commands_in_refs.texi:l40
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l42 {@LaTeX{} @TeX{} @comma{} @dots{} @enddots{}}
 |node_number:{5}
 |target_identifier:{LaTeX-TeX-_002c-_2026-_002e_002e_002e}
  *arguments_line C1
   *line_arg C11
    {ignorable_leading_space: }
    *normal_command@LaTeX C1 at_commands_in_refs.texi:l42
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@TeX C1 at_commands_in_refs.texi:l42
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@comma C1 at_commands_in_refs.texi:l42
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@dots C1 at_commands_in_refs.texi:l42
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@enddots C1 at_commands_in_refs.texi:l42
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l43 {@LaTeX{} @TeX{} @comma{} @dots{} @enddots{}}
 |section_heading_number:{4}
 |section_level:{1}
 |section_number:{5}
  *arguments_line C1
   *line_arg C11
    {ignorable_leading_space: }
    *normal_command@LaTeX C1 at_commands_in_refs.texi:l43
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@TeX C1 at_commands_in_refs.texi:l43
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@comma C1 at_commands_in_refs.texi:l43
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@dots C1 at_commands_in_refs.texi:l43
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@enddots C1 at_commands_in_refs.texi:l43
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l45 {@error{} @euro{} @exclamdown{}}
 |node_number:{6}
 |target_identifier:{error_002d_002d_003e-_20ac-_00a1}
  *arguments_line C1
   *line_arg C7
    {ignorable_leading_space: }
    *normal_command@error C1 at_commands_in_refs.texi:l45
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@euro C1 at_commands_in_refs.texi:l45
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@exclamdown C1 at_commands_in_refs.texi:l45
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l46 {@error{} @euro{} @exclamdown{}}
 |section_heading_number:{5}
 |section_level:{1}
 |section_number:{6}
  *arguments_line C1
   *line_arg C7
    {ignorable_leading_space: }
    *normal_command@error C1 at_commands_in_refs.texi:l46
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@euro C1 at_commands_in_refs.texi:l46
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@exclamdown C1 at_commands_in_refs.texi:l46
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l48 {@ordf{} @ordm{} @questiondown{}}
 |node_number:{7}
 |target_identifier:{_00aa-_00ba-_00bf}
  *arguments_line C1
   *line_arg C7
    {ignorable_leading_space: }
    *normal_command@ordf C1 at_commands_in_refs.texi:l48
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@ordm C1 at_commands_in_refs.texi:l48
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@questiondown C1 at_commands_in_refs.texi:l48
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l49 {@ordf{} @ordm{} @questiondown{}}
 |section_heading_number:{6}
 |section_level:{1}
 |section_number:{7}
  *arguments_line C1
   *line_arg C7
    {ignorable_leading_space: }
    *normal_command@ordf C1 at_commands_in_refs.texi:l49
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@ordm C1 at_commands_in_refs.texi:l49
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@questiondown C1 at_commands_in_refs.texi:l49
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l51 {a@tie{}b @today{} @aa{}}
 |node_number:{8}
 |target_identifier:{a-b-_00e5}
  *arguments_line C1
   *line_arg C8
    {ignorable_leading_space: }
    {normal_text:a}
    *normal_command@tie C1 at_commands_in_refs.texi:l51
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text:b }
    *normal_command@today C1 at_commands_in_refs.texi:l51
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@aa C1 at_commands_in_refs.texi:l51
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l52 {a@tie{}b @today{} @aa{}}
 |section_heading_number:{7}
 |section_level:{1}
 |section_number:{8}
  *arguments_line C1
   *line_arg C8
    {ignorable_leading_space: }
    {normal_text:a}
    *normal_command@tie C1 at_commands_in_refs.texi:l52
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text:b }
    *normal_command@today C1 at_commands_in_refs.texi:l52
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@aa C1 at_commands_in_refs.texi:l52
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l54 {@AA{} @ae{} @oe{} @AE{} @OE{} @o{} @O{} @ss{} @l{} @L{} @DH{} @dh{} @th{}}
 |node_number:{9}
 |target_identifier:{_00c5-_00e6-_0153-_00c6-_0152-_00f8-_00d8-_00df-_0142-_0141-_00d0-_00f0-_00fe}
  *arguments_line C1
   *line_arg C27
    {ignorable_leading_space: }
    *normal_command@AA C1 at_commands_in_refs.texi:l54
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@ae C1 at_commands_in_refs.texi:l54
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@oe C1 at_commands_in_refs.texi:l54
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@AE C1 at_commands_in_refs.texi:l54
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@OE C1 at_commands_in_refs.texi:l54
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@o C1 at_commands_in_refs.texi:l54
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@O C1 at_commands_in_refs.texi:l54
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@ss C1 at_commands_in_refs.texi:l54
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@l C1 at_commands_in_refs.texi:l54
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@L C1 at_commands_in_refs.texi:l54
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@DH C1 at_commands_in_refs.texi:l54
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@dh C1 at_commands_in_refs.texi:l54
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@th C1 at_commands_in_refs.texi:l54
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l55 {@AA{} @ae{} @oe{} @AE{} @OE{} @o{} @O{} @ss{} @l{} @L{} @DH{} @dh{} @th{}}
 |section_heading_number:{8}
 |section_level:{1}
 |section_number:{9}
  *arguments_line C1
   *line_arg C27
    {ignorable_leading_space: }
    *normal_command@AA C1 at_commands_in_refs.texi:l55
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@ae C1 at_commands_in_refs.texi:l55
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@oe C1 at_commands_in_refs.texi:l55
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@AE C1 at_commands_in_refs.texi:l55
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@OE C1 at_commands_in_refs.texi:l55
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@o C1 at_commands_in_refs.texi:l55
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@O C1 at_commands_in_refs.texi:l55
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@ss C1 at_commands_in_refs.texi:l55
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@l C1 at_commands_in_refs.texi:l55
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@L C1 at_commands_in_refs.texi:l55
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@DH C1 at_commands_in_refs.texi:l55
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@dh C1 at_commands_in_refs.texi:l55
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@th C1 at_commands_in_refs.texi:l55
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l57 {@"{a} @~{e} @^{@dotless{i}} @^{a} @`{a} @\'e @,{c} @={e} @ringaccent{e} @H{e} @ogonek{e}}
 |node_number:{10}
 |target_identifier:{_00e4-_1ebd-_00ee-_00e2-_00e0-_00e9-_00e7-_0113-e_030a-e_030b-_0119}
  *arguments_line C1
   *line_arg C23
    {ignorable_leading_space: }
    *normal_command@" C1 at_commands_in_refs.texi:l57
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:a}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@~ C1 at_commands_in_refs.texi:l57
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:e}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@^ C1 at_commands_in_refs.texi:l57
     *brace_arg C3
      {ignorable_delimiter:{}
      *normal_command@dotless C1 at_commands_in_refs.texi:l57
       *brace_arg C3
        {ignorable_delimiter:{}
        {normal_text:i}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@^ C1 at_commands_in_refs.texi:l57
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:a}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@` C1 at_commands_in_refs.texi:l57
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:a}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@\' C1 at_commands_in_refs.texi:l57
     *following_arg C1
      {normal_text:e}
    {normal_text: }
    *normal_command@, C1 at_commands_in_refs.texi:l57
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:c}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@= C1 at_commands_in_refs.texi:l57
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:e}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@ringaccent C1 at_commands_in_refs.texi:l57
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:e}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@H C1 at_commands_in_refs.texi:l57
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:e}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@ogonek C1 at_commands_in_refs.texi:l57
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:e}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l58 {@"{a} @~{e} @^{@dotless{i}} @^{a} @`{a} @\'e @,{c} @={e} @ringaccent{e} @H{e} @ogonek{e}}
 |section_heading_number:{9}
 |section_level:{1}
 |section_number:{10}
  *arguments_line C1
   *line_arg C23
    {ignorable_leading_space:  }
    *normal_command@" C1 at_commands_in_refs.texi:l58
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:a}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@~ C1 at_commands_in_refs.texi:l58
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:e}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@^ C1 at_commands_in_refs.texi:l58
     *brace_arg C3
      {ignorable_delimiter:{}
      *normal_command@dotless C1 at_commands_in_refs.texi:l58
       *brace_arg C3
        {ignorable_delimiter:{}
        {normal_text:i}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@^ C1 at_commands_in_refs.texi:l58
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:a}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@` C1 at_commands_in_refs.texi:l58
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:a}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@\' C1 at_commands_in_refs.texi:l58
     *following_arg C1
      {normal_text:e}
    {normal_text: }
    *normal_command@, C1 at_commands_in_refs.texi:l58
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:c}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@= C1 at_commands_in_refs.texi:l58
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:e}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@ringaccent C1 at_commands_in_refs.texi:l58
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:e}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@H C1 at_commands_in_refs.texi:l58
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:e}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@ogonek C1 at_commands_in_refs.texi:l58
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:e}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l60 {@dotaccent{e} @u{e} @ubaraccent{e} @udotaccent{e} @v{e} @dotless{j} @tieaccent{ee}}
 |node_number:{11}
 |target_identifier:{_0117-_0115-e_0332-_1eb9-_011b-_0237-e_0361e}
  *arguments_line C1
   *line_arg C15
    {ignorable_leading_space: }
    *normal_command@dotaccent C1 at_commands_in_refs.texi:l60
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:e}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@u C1 at_commands_in_refs.texi:l60
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:e}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@ubaraccent C1 at_commands_in_refs.texi:l60
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:e}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@udotaccent C1 at_commands_in_refs.texi:l60
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:e}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@v C1 at_commands_in_refs.texi:l60
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:e}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@dotless C1 at_commands_in_refs.texi:l60
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:j}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@tieaccent C1 at_commands_in_refs.texi:l60
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:ee}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l61 {@dotaccent{e} @u{e} @ubaraccent{e} @udotaccent{e} @v{e} @dotless{j} @tieaccent{ee}}
 |section_heading_number:{10}
 |section_level:{1}
 |section_number:{11}
  *arguments_line C1
   *line_arg C15
    {ignorable_leading_space: }
    *normal_command@dotaccent C1 at_commands_in_refs.texi:l61
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:e}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@u C1 at_commands_in_refs.texi:l61
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:e}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@ubaraccent C1 at_commands_in_refs.texi:l61
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:e}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@udotaccent C1 at_commands_in_refs.texi:l61
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:e}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@v C1 at_commands_in_refs.texi:l61
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:e}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@dotless C1 at_commands_in_refs.texi:l61
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:j}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@tieaccent C1 at_commands_in_refs.texi:l61
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:ee}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l63 {@dotless{i} @`{@=E} @,{@\'C}}
 |node_number:{12}
 |target_identifier:{_0131-_1e14-_1e08}
  *arguments_line C1
   *line_arg C7
    {ignorable_leading_space: }
    *normal_command@dotless C1 at_commands_in_refs.texi:l63
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:i}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@` C1 at_commands_in_refs.texi:l63
     *brace_arg C3
      {ignorable_delimiter:{}
      *normal_command@= C1 at_commands_in_refs.texi:l63
       *following_arg C1
        {normal_text:E}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@, C1 at_commands_in_refs.texi:l63
     *brace_arg C3
      {ignorable_delimiter:{}
      *normal_command@\' C1 at_commands_in_refs.texi:l63
       *following_arg C1
        {normal_text:C}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l64 {@dotless{i} @`{@=E} @,{@\'C}}
 |section_heading_number:{11}
 |section_level:{1}
 |section_number:{12}
  *arguments_line C1
   *line_arg C7
    {ignorable_leading_space: }
    *normal_command@dotless C1 at_commands_in_refs.texi:l64
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:i}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@` C1 at_commands_in_refs.texi:l64
     *brace_arg C3
      {ignorable_delimiter:{}
      *normal_command@= C1 at_commands_in_refs.texi:l64
       *following_arg C1
        {normal_text:E}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@, C1 at_commands_in_refs.texi:l64
     *brace_arg C3
      {ignorable_delimiter:{}
      *normal_command@\' C1 at_commands_in_refs.texi:l64
       *following_arg C1
        {normal_text:C}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l66 {@quotedblleft{} @quotedblright{} @quoteleft{} @quoteright{} @quotedblbase{} @quotesinglbase{}}
 |node_number:{13}
 |target_identifier:{_201c-_201d-_2018-_2019-_201e-_201a}
  *arguments_line C1
   *line_arg C13
    {ignorable_leading_space: }
    *normal_command@quotedblleft C1 at_commands_in_refs.texi:l66
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@quotedblright C1 at_commands_in_refs.texi:l66
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@quoteleft C1 at_commands_in_refs.texi:l66
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@quoteright C1 at_commands_in_refs.texi:l66
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@quotedblbase C1 at_commands_in_refs.texi:l66
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@quotesinglbase C1 at_commands_in_refs.texi:l66
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l67 {@quotedblleft{} @quotedblright{} @quoteleft{} @quoteright{} @quotedblbase{} @quotesinglbase{}}
 |section_heading_number:{12}
 |section_level:{1}
 |section_number:{13}
  *arguments_line C1
   *line_arg C13
    {ignorable_leading_space: }
    *normal_command@quotedblleft C1 at_commands_in_refs.texi:l67
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@quotedblright C1 at_commands_in_refs.texi:l67
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@quoteleft C1 at_commands_in_refs.texi:l67
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@quoteright C1 at_commands_in_refs.texi:l67
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@quotedblbase C1 at_commands_in_refs.texi:l67
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@quotesinglbase C1 at_commands_in_refs.texi:l67
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l69 {@guillemetleft{} @guillemetright{} @guillemotleft{} @guillemotright{} @guilsinglleft{} @guilsinglright{}}
 |node_number:{14}
 |target_identifier:{_00ab-_00bb-_00ab-_00bb-_2039-_203a}
  *arguments_line C1
   *line_arg C13
    {ignorable_leading_space: }
    *normal_command@guillemetleft C1 at_commands_in_refs.texi:l69
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@guillemetright C1 at_commands_in_refs.texi:l69
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@guillemotleft C1 at_commands_in_refs.texi:l69
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@guillemotright C1 at_commands_in_refs.texi:l69
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@guilsinglleft C1 at_commands_in_refs.texi:l69
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@guilsinglright C1 at_commands_in_refs.texi:l69
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l70 {@guillemetleft{} @guillemetright{} @guillemotleft{} @guillemotright{} @guilsinglleft{} @guilsinglright{}}
 |section_heading_number:{13}
 |section_level:{1}
 |section_number:{14}
  *arguments_line C1
   *line_arg C13
    {ignorable_leading_space: }
    *normal_command@guillemetleft C1 at_commands_in_refs.texi:l70
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@guillemetright C1 at_commands_in_refs.texi:l70
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@guillemotleft C1 at_commands_in_refs.texi:l70
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@guillemotright C1 at_commands_in_refs.texi:l70
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@guilsinglleft C1 at_commands_in_refs.texi:l70
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@guilsinglright C1 at_commands_in_refs.texi:l70
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l72 {`` \'\' --- -- ` \'}
 |node_number:{15}
 |target_identifier:{_0060_0060-_0027_0027-_002d_002d_002d-_002d_002d-_0060-_0027}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:`` \'\' --- -- ` \'}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l73 {`` \'\' --- -- ` \'}
 |section_heading_number:{14}
 |section_level:{1}
 |section_number:{15}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:`` \'\' --- -- ` \'}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l75 {@acronym{AAA, fff} @acronym{AAA} @acronym{BBB}}
 |node_number:{16}
 |target_identifier:{AAA-AAA-BBB}
  *arguments_line C1
   *line_arg C7
    {ignorable_leading_space: }
    *normal_command@acronym C2 at_commands_in_refs.texi:l75
     *brace_arg C2
      {ignorable_delimiter:{}
      {normal_text:AAA}
     *brace_arg C4
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {normal_text:fff}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@acronym C1 at_commands_in_refs.texi:l75
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:AAA}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@acronym C1 at_commands_in_refs.texi:l75
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:BBB}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l76 {@acronym{AAA, fff} @acronym{AAA} @acronym{BBB}}
 |section_heading_number:{15}
 |section_level:{1}
 |section_number:{16}
  *arguments_line C1
   *line_arg C7
    {ignorable_leading_space: }
    *normal_command@acronym C2 at_commands_in_refs.texi:l76
     *brace_arg C2
      {ignorable_delimiter:{}
      {normal_text:AAA}
     *brace_arg C4
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {normal_text:fff}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@acronym C1 at_commands_in_refs.texi:l76
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:AAA}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@acronym C1 at_commands_in_refs.texi:l76
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:BBB}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l78 {@abbr{CCC, rrr} @abbr{CCC} @abbr{DDD}}
 |node_number:{17}
 |target_identifier:{CCC-CCC-DDD}
  *arguments_line C1
   *line_arg C7
   >SOURCEMARKS
   >expanded_conditional_command<start;1>
    >*normal_command@ifnottex C1 at_commands_in_refs.texi:l79
     >*arguments_line C1
      >*line_arg C1
       >{ignorable_leading_space:\\n}
    {ignorable_leading_space: }
    *normal_command@abbr C2 at_commands_in_refs.texi:l78
     *brace_arg C2
      {ignorable_delimiter:{}
      {normal_text:CCC}
     *brace_arg C4
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {normal_text:rrr}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@abbr C1 at_commands_in_refs.texi:l78
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:CCC}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@abbr C1 at_commands_in_refs.texi:l78
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:DDD}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l80 {@abbr{CCC, rrr} @abbr{CCC} @abbr{DDD}}
 |section_heading_number:{16}
 |section_level:{1}
 |section_number:{17}
  *arguments_line C1
   *line_arg C7
   >SOURCEMARKS
   >expanded_conditional_command<end;1>
    >*normal_command@end C1 at_commands_in_refs.texi:l81
    >|text_arg:{ifnottex}
     >*line_arg C3
      >{ignorable_leading_space: }
      >{normal_text:ifnottex}
      >{ignorable_space_after:\\n}
    {ignorable_leading_space: }
    *normal_command@abbr C2 at_commands_in_refs.texi:l80
     *brace_arg C2
      {ignorable_delimiter:{}
      {normal_text:CCC}
     *brace_arg C4
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {normal_text:rrr}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@abbr C1 at_commands_in_refs.texi:l80
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:CCC}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@abbr C1 at_commands_in_refs.texi:l80
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:DDD}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l83 {@email{someone@@somewher, the someone} @email{no_explain@@there}}
 |node_number:{18}
 |target_identifier:{someone_0040somewher-no_005fexplain_0040there}
  *arguments_line C1
   *line_arg C5
    {ignorable_leading_space: }
    *normal_command@email C2 at_commands_in_refs.texi:l83
     *brace_arg C4
      {ignorable_delimiter:{}
      {normal_text:someone}
      *normal_command@@
      {normal_text:somewher}
     *brace_arg C4
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {normal_text:the someone}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@email C1 at_commands_in_refs.texi:l83
     *brace_arg C5
      {ignorable_delimiter:{}
      {normal_text:no_explain}
      *normal_command@@
      {normal_text:there}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l84 {@email{someone@@somewher, the someone} @email{no_explain@@there}}
 |section_heading_number:{17}
 |section_level:{1}
 |section_number:{18}
  *arguments_line C1
   *line_arg C5
    {ignorable_leading_space: }
    *normal_command@email C2 at_commands_in_refs.texi:l84
     *brace_arg C4
      {ignorable_delimiter:{}
      {normal_text:someone}
      *normal_command@@
      {normal_text:somewher}
     *brace_arg C4
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {normal_text:the someone}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@email C1 at_commands_in_refs.texi:l84
     *brace_arg C5
      {ignorable_delimiter:{}
      {normal_text:no_explain}
      *normal_command@@
      {normal_text:there}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l86 {@image{f--ile1}  @image{f--ile,aze,az,alt,e--xt}}
 |node_number:{19}
 |target_identifier:{f_002d_002dile1-f_002d_002dile}
  *arguments_line C1
   *line_arg C5
   >SOURCEMARKS
   >expanded_conditional_command<start;2>
    >*normal_command@ifnottex C1 at_commands_in_refs.texi:l87
     >*arguments_line C1
      >*line_arg C1
       >{ignorable_leading_space:\\n}
    {ignorable_leading_space: }
    *normal_command@image C1 at_commands_in_refs.texi:l86
    |input_encoding_name:{iso-8859-15}
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:f--ile1}
      {ignorable_delimiter:}}
    {normal_text:  }
    *normal_command@image C5 at_commands_in_refs.texi:l86
    |input_encoding_name:{iso-8859-15}
     *brace_arg C2
      {ignorable_delimiter:{}
      {normal_text:f--ile}
     *brace_arg C2
      {ignorable_delimiter:,}
      {normal_text:aze}
     *brace_arg C2
      {ignorable_delimiter:,}
      {normal_text:az}
     *brace_arg C2
      {ignorable_delimiter:,}
      {normal_text:alt}
     *brace_arg C3
      {ignorable_delimiter:,}
      {normal_text:e--xt}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l88 {@image{f--ile1}  @image{f--ile,aze,az,alt,e--xt}}
 |section_heading_number:{18}
 |section_level:{1}
 |section_number:{19}
  *arguments_line C1
   *line_arg C5
   >SOURCEMARKS
   >expanded_conditional_command<end;2>
    >*normal_command@end C1 at_commands_in_refs.texi:l89
    >|text_arg:{ifnottex}
     >*line_arg C3
      >{ignorable_leading_space: }
      >{normal_text:ifnottex}
      >{ignorable_space_after:\\n}
    {ignorable_leading_space: }
    *normal_command@image C1 at_commands_in_refs.texi:l88
    |input_encoding_name:{iso-8859-15}
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:f--ile1}
      {ignorable_delimiter:}}
    {normal_text:  }
    *normal_command@image C5 at_commands_in_refs.texi:l88
    |input_encoding_name:{iso-8859-15}
     *brace_arg C2
      {ignorable_delimiter:{}
      {normal_text:f--ile}
     *brace_arg C2
      {ignorable_delimiter:,}
      {normal_text:aze}
     *brace_arg C2
      {ignorable_delimiter:,}
      {normal_text:az}
     *brace_arg C2
      {ignorable_delimiter:,}
      {normal_text:alt}
     *brace_arg C3
      {ignorable_delimiter:,}
      {normal_text:e--xt}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l91 {@verb{. @ {} . .}}
 |node_number:{20}
 |target_identifier:{-_0040-_007b_007d-_002e-}
  *arguments_line C1
   *line_arg C3
   >SOURCEMARKS
   >expanded_conditional_command<start;3>
    >*normal_command@ifnottex C1 at_commands_in_refs.texi:l92
     >*arguments_line C1
      >*line_arg C1
       >{ignorable_leading_space:\\n}
    {ignorable_leading_space: }
    *normal_command@verb C1 at_commands_in_refs.texi:l91
     *brace_arg C5
      {ignorable_delimiter:{}
      {ignorable_delimiter:.}
      {raw: @ {} . }
      {ignorable_delimiter:.}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l93 {@verb{. @ {} . .}}
 |section_heading_number:{19}
 |section_level:{1}
 |section_number:{20}
  *arguments_line C1
   *line_arg C3
   >SOURCEMARKS
   >expanded_conditional_command<end;3>
    >*normal_command@end C1 at_commands_in_refs.texi:l94
    >|text_arg:{ifnottex}
     >*line_arg C3
      >{ignorable_leading_space: }
      >{normal_text:ifnottex}
      >{ignorable_space_after:\\n}
    {ignorable_leading_space: }
    *normal_command@verb C1 at_commands_in_refs.texi:l93
     *brace_arg C5
      {ignorable_delimiter:{}
      {ignorable_delimiter:.}
      {raw: @ {} . }
      {ignorable_delimiter:.}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l96 {@cite{cite @asis{asis}} @w{in @@w @b{b}} @r{in r} @sc{sc} @strong{str} @t{t} @var{var} @dfn{dfn} @i{i}}
 |node_number:{21}
 |target_identifier:{cite-asis-in-_0040w-b-in-r-sc-str-t-var-dfn-i}
  *arguments_line C1
   *line_arg C19
    {ignorable_leading_space: }
    *normal_command@cite C1 at_commands_in_refs.texi:l96
     *brace_arg C4
      {ignorable_delimiter:{}
      {normal_text:cite }
      *normal_command@asis C1 at_commands_in_refs.texi:l96
       *brace_arg C3
        {ignorable_delimiter:{}
        {normal_text:asis}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@w C1 at_commands_in_refs.texi:l96
     *brace_arg C6
      {ignorable_delimiter:{}
      {normal_text:in }
      *normal_command@@
      {normal_text:w }
      *normal_command@b C1 at_commands_in_refs.texi:l96
       *brace_arg C3
        {ignorable_delimiter:{}
        {normal_text:b}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@r C1 at_commands_in_refs.texi:l96
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:in r}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@sc C1 at_commands_in_refs.texi:l96
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:sc}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@strong C1 at_commands_in_refs.texi:l96
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:str}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@t C1 at_commands_in_refs.texi:l96
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:t}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@var C1 at_commands_in_refs.texi:l96
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:var}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@dfn C1 at_commands_in_refs.texi:l96
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:dfn}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@i C1 at_commands_in_refs.texi:l96
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:i}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l97 {@cite{cite @asis{asis}} @w{in @@w @b{b}} @r{in r} @sc{sc} @strong{str} @t{t} @var{var} @dfn{dfn} @i{i}}
 |section_heading_number:{20}
 |section_level:{1}
 |section_number:{21}
  *arguments_line C1
   *line_arg C19
    {ignorable_leading_space: }
    *normal_command@cite C1 at_commands_in_refs.texi:l97
     *brace_arg C4
      {ignorable_delimiter:{}
      {normal_text:cite }
      *normal_command@asis C1 at_commands_in_refs.texi:l97
       *brace_arg C3
        {ignorable_delimiter:{}
        {normal_text:asis}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@w C1 at_commands_in_refs.texi:l97
     *brace_arg C6
      {ignorable_delimiter:{}
      {normal_text:in }
      *normal_command@@
      {normal_text:w }
      *normal_command@b C1 at_commands_in_refs.texi:l97
       *brace_arg C3
        {ignorable_delimiter:{}
        {normal_text:b}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@r C1 at_commands_in_refs.texi:l97
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:in r}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@sc C1 at_commands_in_refs.texi:l97
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:sc}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@strong C1 at_commands_in_refs.texi:l97
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:str}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@t C1 at_commands_in_refs.texi:l97
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:t}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@var C1 at_commands_in_refs.texi:l97
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:var}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@dfn C1 at_commands_in_refs.texi:l97
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:dfn}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@i C1 at_commands_in_refs.texi:l97
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:i}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l99 {@env{env} @code{code} @option{option} @samp{samp} @command{command} @file{file} @kbd{C-x @key{ESC}}}
 |node_number:{22}
 |target_identifier:{env-code-option-samp-command-file-C_002dx-ESC}
  *arguments_line C1
   *line_arg C15
    {ignorable_leading_space: }
    *normal_command@env C1 at_commands_in_refs.texi:l99
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:env}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@code C1 at_commands_in_refs.texi:l99
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:code}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@option C1 at_commands_in_refs.texi:l99
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:option}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@samp C1 at_commands_in_refs.texi:l99
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:samp}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@command C1 at_commands_in_refs.texi:l99
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:command}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@file C1 at_commands_in_refs.texi:l99
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:file}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@kbd C1 at_commands_in_refs.texi:l99
     *brace_arg C4
      {ignorable_delimiter:{}
      {normal_text:C-x }
      *normal_command@key C1 at_commands_in_refs.texi:l99
       *brace_arg C3
        {ignorable_delimiter:{}
        {normal_text:ESC}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l100 {@env{env} @code{code} @option{option} @samp{samp} @command{command} @file{file} @kbd{C-x @key{ESC}}}
 |section_heading_number:{21}
 |section_level:{1}
 |section_number:{22}
  *arguments_line C1
   *line_arg C15
    {ignorable_leading_space: }
    *normal_command@env C1 at_commands_in_refs.texi:l100
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:env}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@code C1 at_commands_in_refs.texi:l100
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:code}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@option C1 at_commands_in_refs.texi:l100
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:option}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@samp C1 at_commands_in_refs.texi:l100
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:samp}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@command C1 at_commands_in_refs.texi:l100
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:command}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@file C1 at_commands_in_refs.texi:l100
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:file}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@kbd C1 at_commands_in_refs.texi:l100
     *brace_arg C4
      {ignorable_delimiter:{}
      {normal_text:C-x }
      *normal_command@key C1 at_commands_in_refs.texi:l100
       *brace_arg C3
        {ignorable_delimiter:{}
        {normal_text:ESC}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l102 {8.27@dmn{in}}
 |node_number:{23}
 |target_identifier:{8_002e27in}
  *arguments_line C1
   *line_arg C4
    {ignorable_leading_space: }
    {normal_text:8.27}
    *normal_command@dmn C1 at_commands_in_refs.texi:l102
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:in}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l103 {8.27@dmn{in}}
 |section_heading_number:{22}
 |section_level:{1}
 |section_number:{23}
  *arguments_line C1
   *line_arg C4
    {ignorable_leading_space: }
    {normal_text:8.27}
    *normal_command@dmn C1 at_commands_in_refs.texi:l103
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:in}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l105 {@sansserif{sansserif} @slanted{slanted}}
 |node_number:{24}
 |target_identifier:{sansserif-slanted}
  *arguments_line C1
   *line_arg C5
    {ignorable_leading_space: }
    *normal_command@sansserif C1 at_commands_in_refs.texi:l105
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:sansserif}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@slanted C1 at_commands_in_refs.texi:l105
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:slanted}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l106 {@sansserif{sansserif} @slanted{slanted}}
 |section_heading_number:{23}
 |section_level:{1}
 |section_number:{24}
  *arguments_line C1
   *line_arg C5
    {ignorable_leading_space: }
    *normal_command@sansserif C1 at_commands_in_refs.texi:l106
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:sansserif}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@slanted C1 at_commands_in_refs.texi:l106
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:slanted}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l108 {@indicateurl{indicateurl}}
 |node_number:{25}
 |target_identifier:{indicateurl}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@indicateurl C1 at_commands_in_refs.texi:l108
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:indicateurl}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l109 {@indicateurl{indicateurl}}
 |section_heading_number:{24}
 |section_level:{1}
 |section_number:{25}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@indicateurl C1 at_commands_in_refs.texi:l109
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:indicateurl}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l111 {@sub{g}H 3@sup{rd}}
 |node_number:{26}
 |target_identifier:{gH-3rd}
  *arguments_line C1
   *line_arg C5
    {ignorable_leading_space: }
    *normal_command@sub C1 at_commands_in_refs.texi:l111
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:g}
      {ignorable_delimiter:}}
    {normal_text:H 3}
    *normal_command@sup C1 at_commands_in_refs.texi:l111
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:rd}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C2 at_commands_in_refs.texi:l112 {@sub{g}H 3@sup{rd}}
 |section_heading_number:{25}
 |section_level:{1}
 |section_number:{26}
  *arguments_line C1
   *line_arg C5
    {ignorable_leading_space: }
    *normal_command@sub C1 at_commands_in_refs.texi:l112
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:g}
      {ignorable_delimiter:}}
    {normal_text:H 3}
    *normal_command@sup C1 at_commands_in_refs.texi:l112
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:rd}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 at_commands_in_refs.texi:l114 {@url{http://somewhere_aaa} @url{url, text} @uref{/man.cgi/1/ls,,ls}}
 |node_number:{27}
 |target_identifier:{http_003a_002f_002fsomewhere_005faaa-url-_002fman_002ecgi_002f1_002fls}
  *arguments_line C1
   *line_arg C7
    {ignorable_leading_space: }
    *normal_command@url C1 at_commands_in_refs.texi:l114
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:http://somewhere_aaa}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@url C2 at_commands_in_refs.texi:l114
     *brace_arg C2
      {ignorable_delimiter:{}
      {normal_text:url}
     *brace_arg C4
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {normal_text:text}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@uref C3 at_commands_in_refs.texi:l114
     *brace_arg C2
      {ignorable_delimiter:{}
      {normal_text:/man.cgi/1/ls}
     *brace_arg C1
      {ignorable_delimiter:,}
     *brace_arg C3
      {ignorable_delimiter:,}
      {normal_text:ls}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
 *normal_command@chapter C54 at_commands_in_refs.texi:l115 {@url{http://somewhere_aaa} @url{url, text} @uref{/man.cgi/1/ls,,ls}}
 |section_heading_number:{26}
 |section_level:{1}
 |section_number:{27}
  *arguments_line C1
   *line_arg C7
    {ignorable_leading_space: }
    *normal_command@url C1 at_commands_in_refs.texi:l115
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:http://somewhere_aaa}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@url C2 at_commands_in_refs.texi:l115
     *brace_arg C2
      {ignorable_delimiter:{}
      {normal_text:url}
     *brace_arg C4
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {normal_text:text}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@uref C3 at_commands_in_refs.texi:l115
     *brace_arg C2
      {ignorable_delimiter:{}
      {normal_text:/man.cgi/1/ls}
     *brace_arg C1
      {ignorable_delimiter:,}
     *brace_arg C3
      {ignorable_delimiter:,}
      {normal_text:ls}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l117
    *brace_arg C7
    |node_content:A{1|5}
    |normalized_target:{-_007b-_007d}
     {ignorable_delimiter:{}
     *normal_command@-
     {normal_text: }
     *normal_command@{
     {normal_text: }
     *normal_command@}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l119
    *brace_arg C19
    |node_content:A{1|17}
    |normalized_target:{-_0021-_002e-_002e-_003f-_0040}
     {ignorable_delimiter:{}
     *normal_command@ 
     {normal_text: }
     *normal_command@\\t
     {normal_text: }
     *normal_command@!
     {normal_text: }
     *normal_command@*
     {normal_text: }
     *normal_command@.
     {normal_text: }
     *normal_command@:
     {normal_text: .}
     *normal_command@:
     {normal_text: }
     *normal_command@?
     {normal_text: }
     *normal_command@@
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l121
    *brace_arg C11
    |node_content:A{1|9}
    |normalized_target:{_0040-_007b-_007d-_005c-_0023}
     {ignorable_delimiter:{}
     *normal_command@atchar C1 at_commands_in_refs.texi:l121
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@lbracechar C1 at_commands_in_refs.texi:l121
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@rbracechar C1 at_commands_in_refs.texi:l121
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@backslashchar C1 at_commands_in_refs.texi:l121
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@hashchar C1 at_commands_in_refs.texi:l121
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l123
    *brace_arg C11
    |node_content:A{1|9}
    |normalized_target:{LaTeX-TeX-_002c-_2026-_002e_002e_002e}
     {ignorable_delimiter:{}
     *normal_command@LaTeX C1 at_commands_in_refs.texi:l123
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@TeX C1 at_commands_in_refs.texi:l123
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@comma C1 at_commands_in_refs.texi:l123
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@dots C1 at_commands_in_refs.texi:l123
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@enddots C1 at_commands_in_refs.texi:l123
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l125
    *brace_arg C7
    |node_content:A{1|5}
    |normalized_target:{error_002d_002d_003e-_20ac-_00a1}
     {ignorable_delimiter:{}
     *normal_command@error C1 at_commands_in_refs.texi:l125
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@euro C1 at_commands_in_refs.texi:l125
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@exclamdown C1 at_commands_in_refs.texi:l125
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l127
    *brace_arg C7
    |node_content:A{1|5}
    |normalized_target:{_00aa-_00ba-_00bf}
     {ignorable_delimiter:{}
     *normal_command@ordf C1 at_commands_in_refs.texi:l127
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@ordm C1 at_commands_in_refs.texi:l127
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@questiondown C1 at_commands_in_refs.texi:l127
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l129
    *brace_arg C8
    |node_content:A{1|6}
    |normalized_target:{a-b-_00e5}
     {ignorable_delimiter:{}
     {normal_text:a}
     *normal_command@tie C1 at_commands_in_refs.texi:l129
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text:b }
     *normal_command@today C1 at_commands_in_refs.texi:l129
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@aa C1 at_commands_in_refs.texi:l129
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l131
    *brace_arg C27
    |node_content:A{1|25}
    |normalized_target:{_00c5-_00e6-_0153-_00c6-_0152-_00f8-_00d8-_00df-_0142-_0141-_00d0-_00f0-_00fe}
     {ignorable_delimiter:{}
     *normal_command@AA C1 at_commands_in_refs.texi:l131
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@ae C1 at_commands_in_refs.texi:l131
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@oe C1 at_commands_in_refs.texi:l131
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@AE C1 at_commands_in_refs.texi:l131
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@OE C1 at_commands_in_refs.texi:l131
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@o C1 at_commands_in_refs.texi:l131
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@O C1 at_commands_in_refs.texi:l131
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@ss C1 at_commands_in_refs.texi:l131
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@l C1 at_commands_in_refs.texi:l131
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@L C1 at_commands_in_refs.texi:l131
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@DH C1 at_commands_in_refs.texi:l131
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@dh C1 at_commands_in_refs.texi:l131
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@th C1 at_commands_in_refs.texi:l131
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l133
    *brace_arg C23
    |node_content:A{1|21}
    |normalized_target:{_00e4-_1ebd-_00ee-_00e2-_00e0-_00e9-_00e7-_0113-e_030a-e_030b-_0119}
     {ignorable_delimiter:{}
     *normal_command@" C1 at_commands_in_refs.texi:l133
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:a}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@~ C1 at_commands_in_refs.texi:l133
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@^ C1 at_commands_in_refs.texi:l133
      *brace_arg C3
       {ignorable_delimiter:{}
       *normal_command@dotless C1 at_commands_in_refs.texi:l133
        *brace_arg C3
         {ignorable_delimiter:{}
         {normal_text:i}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@^ C1 at_commands_in_refs.texi:l133
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:a}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@` C1 at_commands_in_refs.texi:l133
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:a}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@\' C1 at_commands_in_refs.texi:l133
      *following_arg C1
       {normal_text:e}
     {normal_text: }
     *normal_command@, C1 at_commands_in_refs.texi:l133
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:c}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@= C1 at_commands_in_refs.texi:l133
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@ringaccent C1 at_commands_in_refs.texi:l133
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@H C1 at_commands_in_refs.texi:l133
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@ogonek C1 at_commands_in_refs.texi:l133
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:e}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l135
    *brace_arg C15
    |node_content:A{1|13}
    |normalized_target:{_0117-_0115-e_0332-_1eb9-_011b-_0237-e_0361e}
     {ignorable_delimiter:{}
     *normal_command@dotaccent C1 at_commands_in_refs.texi:l135
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@u C1 at_commands_in_refs.texi:l135
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@ubaraccent C1 at_commands_in_refs.texi:l135
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@udotaccent C1 at_commands_in_refs.texi:l135
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@v C1 at_commands_in_refs.texi:l135
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@dotless C1 at_commands_in_refs.texi:l135
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:j}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@tieaccent C1 at_commands_in_refs.texi:l135
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:ee}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l137
    *brace_arg C7
    |node_content:A{1|5}
    |normalized_target:{_0131-_1e14-_1e08}
     {ignorable_delimiter:{}
     *normal_command@dotless C1 at_commands_in_refs.texi:l137
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:i}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@` C1 at_commands_in_refs.texi:l137
      *brace_arg C3
       {ignorable_delimiter:{}
       *normal_command@= C1 at_commands_in_refs.texi:l137
        *following_arg C1
         {normal_text:E}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@, C1 at_commands_in_refs.texi:l137
      *brace_arg C3
       {ignorable_delimiter:{}
       *normal_command@\' C1 at_commands_in_refs.texi:l137
        *following_arg C1
         {normal_text:C}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l139
    *brace_arg C13
    |node_content:A{1|11}
    |normalized_target:{_201c-_201d-_2018-_2019-_201e-_201a}
     {ignorable_delimiter:{}
     *normal_command@quotedblleft C1 at_commands_in_refs.texi:l139
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@quotedblright C1 at_commands_in_refs.texi:l139
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@quoteleft C1 at_commands_in_refs.texi:l139
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@quoteright C1 at_commands_in_refs.texi:l139
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@quotedblbase C1 at_commands_in_refs.texi:l139
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@quotesinglbase C1 at_commands_in_refs.texi:l139
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l141
    *brace_arg C13
    |node_content:A{1|11}
    |normalized_target:{_00ab-_00bb-_00ab-_00bb-_2039-_203a}
     {ignorable_delimiter:{}
     *normal_command@guillemetleft C1 at_commands_in_refs.texi:l141
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@guillemetright C1 at_commands_in_refs.texi:l141
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@guillemotleft C1 at_commands_in_refs.texi:l141
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@guillemotright C1 at_commands_in_refs.texi:l141
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@guilsinglleft C1 at_commands_in_refs.texi:l141
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@guilsinglright C1 at_commands_in_refs.texi:l141
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l143
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{_0060_0060-_0027_0027-_002d_002d_002d-_002d_002d-_0060-_0027}
     {ignorable_delimiter:{}
     {normal_text:`` \'\' --- -- ` \'}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l145
    *brace_arg C7
    |node_content:A{1|5}
    |normalized_target:{AAA-AAA-BBB}
     {ignorable_delimiter:{}
     *normal_command@acronym C2 at_commands_in_refs.texi:l145
      *brace_arg C2
       {ignorable_delimiter:{}
       {normal_text:AAA}
      *brace_arg C4
       {ignorable_delimiter:,}
       {ignorable_leading_space: }
       {normal_text:fff}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@acronym C1 at_commands_in_refs.texi:l145
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:AAA}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@acronym C1 at_commands_in_refs.texi:l145
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:BBB}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >expanded_conditional_command<start;4><p:1>
   >*normal_command@ifnottex C1 at_commands_in_refs.texi:l147
    >*arguments_line C1
     >*line_arg C1
      >{ignorable_leading_space:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l148
    *brace_arg C7
    |node_content:A{1|5}
    |normalized_target:{CCC-CCC-DDD}
     {ignorable_delimiter:{}
     *normal_command@abbr C2 at_commands_in_refs.texi:l148
      *brace_arg C2
       {ignorable_delimiter:{}
       {normal_text:CCC}
      *brace_arg C4
       {ignorable_delimiter:,}
       {ignorable_leading_space: }
       {normal_text:rrr}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@abbr C1 at_commands_in_refs.texi:l148
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:CCC}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@abbr C1 at_commands_in_refs.texi:l148
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:DDD}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   >SOURCEMARKS
   >expanded_conditional_command<end;4><p:1>
    >*normal_command@end C1 at_commands_in_refs.texi:l149
    >|text_arg:{ifnottex}
     >*line_arg C3
      >{ignorable_leading_space: }
      >{normal_text:ifnottex}
      >{ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l151
    *brace_arg C5
    |node_content:A{1|3}
    |normalized_target:{someone_0040somewher-no_005fexplain_0040there}
     {ignorable_delimiter:{}
     *normal_command@email C2 at_commands_in_refs.texi:l151
      *brace_arg C4
       {ignorable_delimiter:{}
       {normal_text:someone}
       *normal_command@@
       {normal_text:somewher}
      *brace_arg C4
       {ignorable_delimiter:,}
       {ignorable_leading_space: }
       {normal_text:the someone}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@email C1 at_commands_in_refs.texi:l151
      *brace_arg C5
       {ignorable_delimiter:{}
       {normal_text:no_explain}
       *normal_command@@
       {normal_text:there}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >expanded_conditional_command<start;5><p:1>
   >*normal_command@ifnottex C1 at_commands_in_refs.texi:l153
    >*arguments_line C1
     >*line_arg C1
      >{ignorable_leading_space:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l154
    *brace_arg C5
    |node_content:A{1|3}
    |normalized_target:{f_002d_002dile1-f_002d_002dile}
     {ignorable_delimiter:{}
     *normal_command@image C1 at_commands_in_refs.texi:l154
     |input_encoding_name:{iso-8859-15}
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:f--ile1}
       {ignorable_delimiter:}}
     {normal_text:  }
     *normal_command@image C5 at_commands_in_refs.texi:l154
     |input_encoding_name:{iso-8859-15}
      *brace_arg C2
       {ignorable_delimiter:{}
       {normal_text:f--ile}
      *brace_arg C2
       {ignorable_delimiter:,}
       {normal_text:aze}
      *brace_arg C2
       {ignorable_delimiter:,}
       {normal_text:az}
      *brace_arg C2
       {ignorable_delimiter:,}
       {normal_text:alt}
      *brace_arg C3
       {ignorable_delimiter:,}
       {normal_text:e--xt}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l156
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{-_0040-_007b_007d-_002e-}
     {ignorable_delimiter:{}
     *normal_command@verb C1 at_commands_in_refs.texi:l156
      *brace_arg C5
       {ignorable_delimiter:{}
       {ignorable_delimiter:.}
       {raw: @ {} . }
       {ignorable_delimiter:.}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   >SOURCEMARKS
   >expanded_conditional_command<end;5><p:1>
    >*normal_command@end C1 at_commands_in_refs.texi:l157
    >|text_arg:{ifnottex}
     >*line_arg C3
      >{ignorable_leading_space: }
      >{normal_text:ifnottex}
      >{ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l159
    *brace_arg C19
    |node_content:A{1|17}
    |normalized_target:{cite-asis-in-_0040w-b-in-r-sc-str-t-var-dfn-i}
     {ignorable_delimiter:{}
     *normal_command@cite C1 at_commands_in_refs.texi:l159
      *brace_arg C4
       {ignorable_delimiter:{}
       {normal_text:cite }
       *normal_command@asis C1 at_commands_in_refs.texi:l159
        *brace_arg C3
         {ignorable_delimiter:{}
         {normal_text:asis}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@w C1 at_commands_in_refs.texi:l159
      *brace_arg C6
       {ignorable_delimiter:{}
       {normal_text:in }
       *normal_command@@
       {normal_text:w }
       *normal_command@b C1 at_commands_in_refs.texi:l159
        *brace_arg C3
         {ignorable_delimiter:{}
         {normal_text:b}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@r C1 at_commands_in_refs.texi:l159
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:in r}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@sc C1 at_commands_in_refs.texi:l159
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:sc}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@strong C1 at_commands_in_refs.texi:l159
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:str}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@t C1 at_commands_in_refs.texi:l159
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:t}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@var C1 at_commands_in_refs.texi:l159
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:var}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@dfn C1 at_commands_in_refs.texi:l159
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:dfn}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@i C1 at_commands_in_refs.texi:l159
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:i}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l161
    *brace_arg C15
    |node_content:A{1|13}
    |normalized_target:{env-code-option-samp-command-file-C_002dx-ESC}
     {ignorable_delimiter:{}
     *normal_command@env C1 at_commands_in_refs.texi:l161
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:env}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@code C1 at_commands_in_refs.texi:l161
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:code}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@option C1 at_commands_in_refs.texi:l161
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:option}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@samp C1 at_commands_in_refs.texi:l161
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:samp}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@command C1 at_commands_in_refs.texi:l161
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:command}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@file C1 at_commands_in_refs.texi:l161
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:file}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@kbd C1 at_commands_in_refs.texi:l161
      *brace_arg C4
       {ignorable_delimiter:{}
       {normal_text:C-x }
       *normal_command@key C1 at_commands_in_refs.texi:l161
        *brace_arg C3
         {ignorable_delimiter:{}
         {normal_text:ESC}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l163
    *brace_arg C4
    |node_content:A{1|2}
    |normalized_target:{8_002e27in}
     {ignorable_delimiter:{}
     {normal_text:8.27}
     *normal_command@dmn C1 at_commands_in_refs.texi:l163
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:in}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l165
    *brace_arg C5
    |node_content:A{1|3}
    |normalized_target:{sansserif-slanted}
     {ignorable_delimiter:{}
     *normal_command@sansserif C1 at_commands_in_refs.texi:l165
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:sansserif}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@slanted C1 at_commands_in_refs.texi:l165
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:slanted}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l167
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{indicateurl}
     {ignorable_delimiter:{}
     *normal_command@indicateurl C1 at_commands_in_refs.texi:l167
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:indicateurl}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l169
    *brace_arg C5
    |node_content:A{1|3}
    |normalized_target:{gH-3rd}
     {ignorable_delimiter:{}
     *normal_command@sub C1 at_commands_in_refs.texi:l169
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:g}
       {ignorable_delimiter:}}
     {normal_text:H 3}
     *normal_command@sup C1 at_commands_in_refs.texi:l169
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:rd}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 at_commands_in_refs.texi:l171
    *brace_arg C7
    |node_content:A{1|5}
    |normalized_target:{http_003a_002f_002fsomewhere_005faaa-url-_002fman_002ecgi_002f1_002fls}
     {ignorable_delimiter:{}
     *normal_command@url C1 at_commands_in_refs.texi:l171
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:http://somewhere_aaa}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@url C2 at_commands_in_refs.texi:l171
      *brace_arg C2
       {ignorable_delimiter:{}
       {normal_text:url}
      *brace_arg C4
       {ignorable_delimiter:,}
       {ignorable_leading_space: }
       {normal_text:text}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@uref C3 at_commands_in_refs.texi:l171
      *brace_arg C2
       {ignorable_delimiter:{}
       {normal_text:/man.cgi/1/ls}
      *brace_arg C1
       {ignorable_delimiter:,}
      *brace_arg C3
       {ignorable_delimiter:,}
       {normal_text:ls}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >include<end;1><p:1>
';


$result_texis{'at_commands_in_refs_latin1'} = '@setfilename at_commands_in_refs_latin1.info
@documentencoding ISO-8859-15

@node Top
@top Top

@menu
* @- @{ @}::
* @  @	 @! @* @. @: .@: @? @@::
* @atchar{} @lbracechar{} @rbracechar{} @backslashchar{} @hashchar{}::
* @LaTeX{} @TeX{} @comma{} @dots{} @enddots{}::
* @error{} @euro{} @exclamdown{}::
* @ordf{} @ordm{} @questiondown{}::
* a@tie{}b @today{} @aa{}::
* @AA{} @ae{} @oe{} @AE{} @OE{} @o{} @O{} @ss{} @l{} @L{} @DH{} @dh{} @th{}::
* @"{a} @~{e} @^{@dotless{i}} @^{a} @`{a} @\'e @,{c} @={e} @ringaccent{e} @H{e} @ogonek{e}::
* @dotaccent{e} @u{e} @ubaraccent{e} @udotaccent{e} @v{e} @dotless{j} @tieaccent{ee}::
* @dotless{i} @`{@=E} @,{@\'C}::
* @quotedblleft{} @quotedblright{} @quoteleft{} @quoteright{} @quotedblbase{} @quotesinglbase{}::
* @guillemetleft{} @guillemetright{} @guillemotleft{} @guillemotright{} @guilsinglleft{} @guilsinglright{}::
* `` \'\' --- -- ` \'::
* @acronym{AAA, fff} @acronym{AAA} @acronym{BBB}::
* @abbr{CCC, rrr} @abbr{CCC} @abbr{DDD}::
* @email{someone@@somewher, the someone} @email{no_explain@@there}::
* @image{f--ile1}  @image{f--ile,aze,az,alt,e--xt}::
* @verb{. @ {} . .}::
* @cite{cite @asis{asis}} @w{in @@w @b{b}} @r{in r} @sc{sc} @strong{str} @t{t} @var{var} @dfn{dfn} @i{i}::
* @env{env} @code{code} @option{option} @samp{samp} @command{command} @file{file} @kbd{C-x @key{ESC}}::
* 8.27@dmn{in}::
* @sansserif{sansserif} @slanted{slanted}::
* @indicateurl{indicateurl}::
* @sub{g}H 3@sup{rd}::
* @url{http://somewhere_aaa} @url{url, text} @uref{/man.cgi/1/ls,,ls}::
@end menu

@node @- @{ @}
@chapter @- @{ @}

@node @  @	 @! @* @. @: .@: @? @@
@chapter @  @	 @! @* @. @: .@: @? @@

@node @atchar{} @lbracechar{} @rbracechar{} @backslashchar{} @hashchar{}
@chapter @atchar{} @lbracechar{} @rbracechar{} @backslashchar{} @hashchar{}

@node @LaTeX{} @TeX{} @comma{} @dots{} @enddots{}
@chapter @LaTeX{} @TeX{} @comma{} @dots{} @enddots{}

@node @error{} @euro{} @exclamdown{}
@chapter @error{} @euro{} @exclamdown{}

@node @ordf{} @ordm{} @questiondown{}
@chapter @ordf{} @ordm{} @questiondown{}

@node a@tie{}b @today{} @aa{}
@chapter a@tie{}b @today{} @aa{}

@node @AA{} @ae{} @oe{} @AE{} @OE{} @o{} @O{} @ss{} @l{} @L{} @DH{} @dh{} @th{}
@chapter @AA{} @ae{} @oe{} @AE{} @OE{} @o{} @O{} @ss{} @l{} @L{} @DH{} @dh{} @th{}

@node @"{a} @~{e} @^{@dotless{i}} @^{a} @`{a} @\'e @,{c} @={e} @ringaccent{e} @H{e} @ogonek{e}
@chapter  @"{a} @~{e} @^{@dotless{i}} @^{a} @`{a} @\'e @,{c} @={e} @ringaccent{e} @H{e} @ogonek{e}

@node @dotaccent{e} @u{e} @ubaraccent{e} @udotaccent{e} @v{e} @dotless{j} @tieaccent{ee}
@chapter @dotaccent{e} @u{e} @ubaraccent{e} @udotaccent{e} @v{e} @dotless{j} @tieaccent{ee}

@node @dotless{i} @`{@=E} @,{@\'C}
@chapter @dotless{i} @`{@=E} @,{@\'C}

@node @quotedblleft{} @quotedblright{} @quoteleft{} @quoteright{} @quotedblbase{} @quotesinglbase{}
@chapter @quotedblleft{} @quotedblright{} @quoteleft{} @quoteright{} @quotedblbase{} @quotesinglbase{}

@node @guillemetleft{} @guillemetright{} @guillemotleft{} @guillemotright{} @guilsinglleft{} @guilsinglright{}
@chapter @guillemetleft{} @guillemetright{} @guillemotleft{} @guillemotright{} @guilsinglleft{} @guilsinglright{}

@node `` \'\' --- -- ` \'
@chapter `` \'\' --- -- ` \'

@node @acronym{AAA, fff} @acronym{AAA} @acronym{BBB}
@chapter @acronym{AAA, fff} @acronym{AAA} @acronym{BBB}

@node @abbr{CCC, rrr} @abbr{CCC} @abbr{DDD}
@chapter @abbr{CCC, rrr} @abbr{CCC} @abbr{DDD}

@node @email{someone@@somewher, the someone} @email{no_explain@@there}
@chapter @email{someone@@somewher, the someone} @email{no_explain@@there}

@node @image{f--ile1}  @image{f--ile,aze,az,alt,e--xt}
@chapter @image{f--ile1}  @image{f--ile,aze,az,alt,e--xt}

@node @verb{. @ {} . .}
@chapter @verb{. @ {} . .}

@node @cite{cite @asis{asis}} @w{in @@w @b{b}} @r{in r} @sc{sc} @strong{str} @t{t} @var{var} @dfn{dfn} @i{i}
@chapter @cite{cite @asis{asis}} @w{in @@w @b{b}} @r{in r} @sc{sc} @strong{str} @t{t} @var{var} @dfn{dfn} @i{i}

@node @env{env} @code{code} @option{option} @samp{samp} @command{command} @file{file} @kbd{C-x @key{ESC}}
@chapter @env{env} @code{code} @option{option} @samp{samp} @command{command} @file{file} @kbd{C-x @key{ESC}}

@node 8.27@dmn{in}
@chapter 8.27@dmn{in}

@node @sansserif{sansserif} @slanted{slanted}
@chapter @sansserif{sansserif} @slanted{slanted}

@node @indicateurl{indicateurl}
@chapter @indicateurl{indicateurl}

@node @sub{g}H 3@sup{rd}
@chapter @sub{g}H 3@sup{rd}

@node @url{http://somewhere_aaa} @url{url, text} @uref{/man.cgi/1/ls,,ls}
@chapter @url{http://somewhere_aaa} @url{url, text} @uref{/man.cgi/1/ls,,ls}

@ref{@- @{ @}}

@ref{@  @	 @! @* @. @: .@: @? @@}

@ref{@atchar{} @lbracechar{} @rbracechar{} @backslashchar{} @hashchar{}}

@ref{@LaTeX{} @TeX{} @comma{} @dots{} @enddots{}}

@ref{@error{} @euro{} @exclamdown{}}

@ref{@ordf{} @ordm{} @questiondown{}}

@ref{a@tie{}b @today{} @aa{}}

@ref{@AA{} @ae{} @oe{} @AE{} @OE{} @o{} @O{} @ss{} @l{} @L{} @DH{} @dh{} @th{}}

@ref{@"{a} @~{e} @^{@dotless{i}} @^{a} @`{a} @\'e @,{c} @={e} @ringaccent{e} @H{e} @ogonek{e}}

@ref{@dotaccent{e} @u{e} @ubaraccent{e} @udotaccent{e} @v{e} @dotless{j} @tieaccent{ee}}

@ref{@dotless{i} @`{@=E} @,{@\'C}}

@ref{@quotedblleft{} @quotedblright{} @quoteleft{} @quoteright{} @quotedblbase{} @quotesinglbase{}}

@ref{@guillemetleft{} @guillemetright{} @guillemotleft{} @guillemotright{} @guilsinglleft{} @guilsinglright{}}

@ref{`` \'\' --- -- ` \'}

@ref{@acronym{AAA, fff} @acronym{AAA} @acronym{BBB}}

@ref{@abbr{CCC, rrr} @abbr{CCC} @abbr{DDD}}

@ref{@email{someone@@somewher, the someone} @email{no_explain@@there}}

@ref{@image{f--ile1}  @image{f--ile,aze,az,alt,e--xt}}

@ref{@verb{. @ {} . .}}

@ref{@cite{cite @asis{asis}} @w{in @@w @b{b}} @r{in r} @sc{sc} @strong{str} @t{t} @var{var} @dfn{dfn} @i{i}}

@ref{@env{env} @code{code} @option{option} @samp{samp} @command{command} @file{file} @kbd{C-x @key{ESC}}}

@ref{8.27@dmn{in}}

@ref{@sansserif{sansserif} @slanted{slanted}}

@ref{@indicateurl{indicateurl}}

@ref{@sub{g}H 3@sup{rd}}

@ref{@url{http://somewhere_aaa} @url{url, text} @uref{/man.cgi/1/ls,,ls}}

';


$result_texts{'at_commands_in_refs_latin1'} = '
Top
***

*  { }::
*     ! 
 .  . ? @::
* @ { } \\ #::
* LaTeX TeX , ... ...::
* error-> Euro !::
* a o ?::
* a b a sunny day aa::
* AA ae oe AE OE /o /O ss /l /L D d th::
* a" e~ i^ a^ a` e\' c, e= e* e\'\' e;::
* e. e( e_ .e e< j ee[::
* i E=` C\',::
* " " ` \' ,, ,::
* << >> << >> < >::
* `` \'\' --- -- ` \'::
* AAA (fff) AAA BBB::
* CCC (rrr) CCC DDD::
* the someone no_explain@there::
* f--ile1  f--ile::
*  @ {} . ::
* cite asis in @w b in r SC str t var dfn i::
* env code option samp command file C-x ESC::
* 8.27in::
* sansserif slanted::
* indicateurl::
* gH 3rd::
* http://somewhere_aaa url (text) ls::

1  { }
******

2     ! 
 .  . ? @
*****************

3 @ { } \\ #
***********

4 LaTeX TeX , ... ...
*********************

5 error-> Euro !
****************

6 a o ?
*******

7 a b a sunny day aa
********************

8 AA ae oe AE OE /o /O ss /l /L D d th
**************************************

9 a" e~ i^ a^ a` e\' c, e= e* e\'\' e;
***********************************

10 e. e( e_ .e e< j ee[
***********************

11 i E=` C\',
************

12 " " ` \' ,, ,
***************

13 << >> << >> < >
******************

14 " " -- - ` \'
***************

15 AAA (fff) AAA BBB
********************

16 CCC (rrr) CCC DDD
********************

17 the someone no_explain@there
*******************************

18 f--ile1  f--ile
******************

19  @ {} . 
***********

20 cite asis in @w b in r SC str t var dfn i
********************************************

21 env code option samp command file C-x ESC
********************************************

22 8.27in
*********

23 sansserif slanted
********************

24 indicateurl
**************

25 gH 3rd
*********

26 http://somewhere_aaa url (text) ls
*************************************

 { }

    ! 
 .  . ? @

@ { } \\ #

LaTeX TeX , ... ...

error-> Euro !

a o ?

a b a sunny day aa

AA ae oe AE OE /o /O ss /l /L D d th

a" e~ i^ a^ a` e\' c, e= e* e\'\' e;

e. e( e_ .e e< j ee[

i E=` C\',

" " ` \' ,, ,

<< >> << >> < >

" " -- - ` \'

AAA (fff) AAA BBB

CCC (rrr) CCC DDD

the someone no_explain@there

f--ile1  f--ile

 @ {} . 

cite asis in @w b in r SC str t var dfn i

env code option samp command file C-x ESC

8.27in

sansserif slanted

indicateurl

gH 3rd

http://somewhere_aaa url (text) ls

';

$result_errors{'at_commands_in_refs_latin1'} = '* W at_commands_in_refs.texi:l91|@verb should not appear on @node line
 warning: @verb should not appear on @node line

* W at_commands_in_refs.texi:l93|@verb should not appear on @chapter line
 warning: @verb should not appear on @chapter line

* W at_commands_in_refs.texi:l156|@verb should not appear anywhere inside @ref
 warning: @verb should not appear anywhere inside @ref

';

$result_nodes_list{'at_commands_in_refs_latin1'} = '1|Top
 associated_section: Top
 associated_title_command: Top
 menus:
  @- @{ @}
  @  @	 @! @* @. @: .@: @? @@
  @atchar{} @lbracechar{} @rbracechar{} @backslashchar{} @hashchar{}
  @LaTeX{} @TeX{} @comma{} @dots{} @enddots{}
  @error{} @euro{} @exclamdown{}
  @ordf{} @ordm{} @questiondown{}
  a@tie{}b @today{} @aa{}
  @AA{} @ae{} @oe{} @AE{} @OE{} @o{} @O{} @ss{} @l{} @L{} @DH{} @dh{} @th{}
  @"{a} @~{e} @^{@dotless{i}} @^{a} @`{a} @\'e @,{c} @={e} @ringaccent{e} @H{e} @ogonek{e}
  @dotaccent{e} @u{e} @ubaraccent{e} @udotaccent{e} @v{e} @dotless{j} @tieaccent{ee}
  @dotless{i} @`{@=E} @,{@\'C}
  @quotedblleft{} @quotedblright{} @quoteleft{} @quoteright{} @quotedblbase{} @quotesinglbase{}
  @guillemetleft{} @guillemetright{} @guillemotleft{} @guillemotright{} @guilsinglleft{} @guilsinglright{}
  `` \'\' --- -- ` \'
  @acronym{AAA, fff} @acronym{AAA} @acronym{BBB}
  @abbr{CCC, rrr} @abbr{CCC} @abbr{DDD}
  @email{someone@@somewher, the someone} @email{no_explain@@there}
  @image{f--ile1}  @image{f--ile,aze,az,alt,e--xt}
  @verb{. @ {} . .}
  @cite{cite @asis{asis}} @w{in @@w @b{b}} @r{in r} @sc{sc} @strong{str} @t{t} @var{var} @dfn{dfn} @i{i}
  @env{env} @code{code} @option{option} @samp{samp} @command{command} @file{file} @kbd{C-x @key{ESC}}
  8.27@dmn{in}
  @sansserif{sansserif} @slanted{slanted}
  @indicateurl{indicateurl}
  @sub{g}H 3@sup{rd}
  @url{http://somewhere_aaa} @url{url, text} @uref{/man.cgi/1/ls,,ls}
 node_directions:
  next->@- @{ @}
2|@- @{ @}
 associated_section: 1 @- @{ @}
 associated_title_command: 1 @- @{ @}
 node_directions:
  next->@  @	 @! @* @. @: .@: @? @@
  prev->Top
  up->Top
3|@  @	 @! @* @. @: .@: @? @@
 associated_section: 2 @  @	 @! @* @. @: .@: @? @@
 associated_title_command: 2 @  @	 @! @* @. @: .@: @? @@
 node_directions:
  next->@atchar{} @lbracechar{} @rbracechar{} @backslashchar{} @hashchar{}
  prev->@- @{ @}
  up->Top
4|@atchar{} @lbracechar{} @rbracechar{} @backslashchar{} @hashchar{}
 associated_section: 3 @atchar{} @lbracechar{} @rbracechar{} @backslashchar{} @hashchar{}
 associated_title_command: 3 @atchar{} @lbracechar{} @rbracechar{} @backslashchar{} @hashchar{}
 node_directions:
  next->@LaTeX{} @TeX{} @comma{} @dots{} @enddots{}
  prev->@  @	 @! @* @. @: .@: @? @@
  up->Top
5|@LaTeX{} @TeX{} @comma{} @dots{} @enddots{}
 associated_section: 4 @LaTeX{} @TeX{} @comma{} @dots{} @enddots{}
 associated_title_command: 4 @LaTeX{} @TeX{} @comma{} @dots{} @enddots{}
 node_directions:
  next->@error{} @euro{} @exclamdown{}
  prev->@atchar{} @lbracechar{} @rbracechar{} @backslashchar{} @hashchar{}
  up->Top
6|@error{} @euro{} @exclamdown{}
 associated_section: 5 @error{} @euro{} @exclamdown{}
 associated_title_command: 5 @error{} @euro{} @exclamdown{}
 node_directions:
  next->@ordf{} @ordm{} @questiondown{}
  prev->@LaTeX{} @TeX{} @comma{} @dots{} @enddots{}
  up->Top
7|@ordf{} @ordm{} @questiondown{}
 associated_section: 6 @ordf{} @ordm{} @questiondown{}
 associated_title_command: 6 @ordf{} @ordm{} @questiondown{}
 node_directions:
  next->a@tie{}b @today{} @aa{}
  prev->@error{} @euro{} @exclamdown{}
  up->Top
8|a@tie{}b @today{} @aa{}
 associated_section: 7 a@tie{}b @today{} @aa{}
 associated_title_command: 7 a@tie{}b @today{} @aa{}
 node_directions:
  next->@AA{} @ae{} @oe{} @AE{} @OE{} @o{} @O{} @ss{} @l{} @L{} @DH{} @dh{} @th{}
  prev->@ordf{} @ordm{} @questiondown{}
  up->Top
9|@AA{} @ae{} @oe{} @AE{} @OE{} @o{} @O{} @ss{} @l{} @L{} @DH{} @dh{} @th{}
 associated_section: 8 @AA{} @ae{} @oe{} @AE{} @OE{} @o{} @O{} @ss{} @l{} @L{} @DH{} @dh{} @th{}
 associated_title_command: 8 @AA{} @ae{} @oe{} @AE{} @OE{} @o{} @O{} @ss{} @l{} @L{} @DH{} @dh{} @th{}
 node_directions:
  next->@"{a} @~{e} @^{@dotless{i}} @^{a} @`{a} @\'e @,{c} @={e} @ringaccent{e} @H{e} @ogonek{e}
  prev->a@tie{}b @today{} @aa{}
  up->Top
10|@"{a} @~{e} @^{@dotless{i}} @^{a} @`{a} @\'e @,{c} @={e} @ringaccent{e} @H{e} @ogonek{e}
 associated_section: 9 @"{a} @~{e} @^{@dotless{i}} @^{a} @`{a} @\'e @,{c} @={e} @ringaccent{e} @H{e} @ogonek{e}
 associated_title_command: 9 @"{a} @~{e} @^{@dotless{i}} @^{a} @`{a} @\'e @,{c} @={e} @ringaccent{e} @H{e} @ogonek{e}
 node_directions:
  next->@dotaccent{e} @u{e} @ubaraccent{e} @udotaccent{e} @v{e} @dotless{j} @tieaccent{ee}
  prev->@AA{} @ae{} @oe{} @AE{} @OE{} @o{} @O{} @ss{} @l{} @L{} @DH{} @dh{} @th{}
  up->Top
11|@dotaccent{e} @u{e} @ubaraccent{e} @udotaccent{e} @v{e} @dotless{j} @tieaccent{ee}
 associated_section: 10 @dotaccent{e} @u{e} @ubaraccent{e} @udotaccent{e} @v{e} @dotless{j} @tieaccent{ee}
 associated_title_command: 10 @dotaccent{e} @u{e} @ubaraccent{e} @udotaccent{e} @v{e} @dotless{j} @tieaccent{ee}
 node_directions:
  next->@dotless{i} @`{@=E} @,{@\'C}
  prev->@"{a} @~{e} @^{@dotless{i}} @^{a} @`{a} @\'e @,{c} @={e} @ringaccent{e} @H{e} @ogonek{e}
  up->Top
12|@dotless{i} @`{@=E} @,{@\'C}
 associated_section: 11 @dotless{i} @`{@=E} @,{@\'C}
 associated_title_command: 11 @dotless{i} @`{@=E} @,{@\'C}
 node_directions:
  next->@quotedblleft{} @quotedblright{} @quoteleft{} @quoteright{} @quotedblbase{} @quotesinglbase{}
  prev->@dotaccent{e} @u{e} @ubaraccent{e} @udotaccent{e} @v{e} @dotless{j} @tieaccent{ee}
  up->Top
13|@quotedblleft{} @quotedblright{} @quoteleft{} @quoteright{} @quotedblbase{} @quotesinglbase{}
 associated_section: 12 @quotedblleft{} @quotedblright{} @quoteleft{} @quoteright{} @quotedblbase{} @quotesinglbase{}
 associated_title_command: 12 @quotedblleft{} @quotedblright{} @quoteleft{} @quoteright{} @quotedblbase{} @quotesinglbase{}
 node_directions:
  next->@guillemetleft{} @guillemetright{} @guillemotleft{} @guillemotright{} @guilsinglleft{} @guilsinglright{}
  prev->@dotless{i} @`{@=E} @,{@\'C}
  up->Top
14|@guillemetleft{} @guillemetright{} @guillemotleft{} @guillemotright{} @guilsinglleft{} @guilsinglright{}
 associated_section: 13 @guillemetleft{} @guillemetright{} @guillemotleft{} @guillemotright{} @guilsinglleft{} @guilsinglright{}
 associated_title_command: 13 @guillemetleft{} @guillemetright{} @guillemotleft{} @guillemotright{} @guilsinglleft{} @guilsinglright{}
 node_directions:
  next->`` \'\' --- -- ` \'
  prev->@quotedblleft{} @quotedblright{} @quoteleft{} @quoteright{} @quotedblbase{} @quotesinglbase{}
  up->Top
15|`` \'\' --- -- ` \'
 associated_section: 14 `` \'\' --- -- ` \'
 associated_title_command: 14 `` \'\' --- -- ` \'
 node_directions:
  next->@acronym{AAA, fff} @acronym{AAA} @acronym{BBB}
  prev->@guillemetleft{} @guillemetright{} @guillemotleft{} @guillemotright{} @guilsinglleft{} @guilsinglright{}
  up->Top
16|@acronym{AAA, fff} @acronym{AAA} @acronym{BBB}
 associated_section: 15 @acronym{AAA, fff} @acronym{AAA} @acronym{BBB}
 associated_title_command: 15 @acronym{AAA, fff} @acronym{AAA} @acronym{BBB}
 node_directions:
  next->@abbr{CCC, rrr} @abbr{CCC} @abbr{DDD}
  prev->`` \'\' --- -- ` \'
  up->Top
17|@abbr{CCC, rrr} @abbr{CCC} @abbr{DDD}
 associated_section: 16 @abbr{CCC, rrr} @abbr{CCC} @abbr{DDD}
 associated_title_command: 16 @abbr{CCC, rrr} @abbr{CCC} @abbr{DDD}
 node_directions:
  next->@email{someone@@somewher, the someone} @email{no_explain@@there}
  prev->@acronym{AAA, fff} @acronym{AAA} @acronym{BBB}
  up->Top
18|@email{someone@@somewher, the someone} @email{no_explain@@there}
 associated_section: 17 @email{someone@@somewher, the someone} @email{no_explain@@there}
 associated_title_command: 17 @email{someone@@somewher, the someone} @email{no_explain@@there}
 node_directions:
  next->@image{f--ile1}  @image{f--ile,aze,az,alt,e--xt}
  prev->@abbr{CCC, rrr} @abbr{CCC} @abbr{DDD}
  up->Top
19|@image{f--ile1}  @image{f--ile,aze,az,alt,e--xt}
 associated_section: 18 @image{f--ile1}  @image{f--ile,aze,az,alt,e--xt}
 associated_title_command: 18 @image{f--ile1}  @image{f--ile,aze,az,alt,e--xt}
 node_directions:
  next->@verb{. @ {} . .}
  prev->@email{someone@@somewher, the someone} @email{no_explain@@there}
  up->Top
20|@verb{. @ {} . .}
 associated_section: 19 @verb{. @ {} . .}
 associated_title_command: 19 @verb{. @ {} . .}
 node_directions:
  next->@cite{cite @asis{asis}} @w{in @@w @b{b}} @r{in r} @sc{sc} @strong{str} @t{t} @var{var} @dfn{dfn} @i{i}
  prev->@image{f--ile1}  @image{f--ile,aze,az,alt,e--xt}
  up->Top
21|@cite{cite @asis{asis}} @w{in @@w @b{b}} @r{in r} @sc{sc} @strong{str} @t{t} @var{var} @dfn{dfn} @i{i}
 associated_section: 20 @cite{cite @asis{asis}} @w{in @@w @b{b}} @r{in r} @sc{sc} @strong{str} @t{t} @var{var} @dfn{dfn} @i{i}
 associated_title_command: 20 @cite{cite @asis{asis}} @w{in @@w @b{b}} @r{in r} @sc{sc} @strong{str} @t{t} @var{var} @dfn{dfn} @i{i}
 node_directions:
  next->@env{env} @code{code} @option{option} @samp{samp} @command{command} @file{file} @kbd{C-x @key{ESC}}
  prev->@verb{. @ {} . .}
  up->Top
22|@env{env} @code{code} @option{option} @samp{samp} @command{command} @file{file} @kbd{C-x @key{ESC}}
 associated_section: 21 @env{env} @code{code} @option{option} @samp{samp} @command{command} @file{file} @kbd{C-x @key{ESC}}
 associated_title_command: 21 @env{env} @code{code} @option{option} @samp{samp} @command{command} @file{file} @kbd{C-x @key{ESC}}
 node_directions:
  next->8.27@dmn{in}
  prev->@cite{cite @asis{asis}} @w{in @@w @b{b}} @r{in r} @sc{sc} @strong{str} @t{t} @var{var} @dfn{dfn} @i{i}
  up->Top
23|8.27@dmn{in}
 associated_section: 22 8.27@dmn{in}
 associated_title_command: 22 8.27@dmn{in}
 node_directions:
  next->@sansserif{sansserif} @slanted{slanted}
  prev->@env{env} @code{code} @option{option} @samp{samp} @command{command} @file{file} @kbd{C-x @key{ESC}}
  up->Top
24|@sansserif{sansserif} @slanted{slanted}
 associated_section: 23 @sansserif{sansserif} @slanted{slanted}
 associated_title_command: 23 @sansserif{sansserif} @slanted{slanted}
 node_directions:
  next->@indicateurl{indicateurl}
  prev->8.27@dmn{in}
  up->Top
25|@indicateurl{indicateurl}
 associated_section: 24 @indicateurl{indicateurl}
 associated_title_command: 24 @indicateurl{indicateurl}
 node_directions:
  next->@sub{g}H 3@sup{rd}
  prev->@sansserif{sansserif} @slanted{slanted}
  up->Top
26|@sub{g}H 3@sup{rd}
 associated_section: 25 @sub{g}H 3@sup{rd}
 associated_title_command: 25 @sub{g}H 3@sup{rd}
 node_directions:
  next->@url{http://somewhere_aaa} @url{url, text} @uref{/man.cgi/1/ls,,ls}
  prev->@indicateurl{indicateurl}
  up->Top
27|@url{http://somewhere_aaa} @url{url, text} @uref{/man.cgi/1/ls,,ls}
 associated_section: 26 @url{http://somewhere_aaa} @url{url, text} @uref{/man.cgi/1/ls,,ls}
 associated_title_command: 26 @url{http://somewhere_aaa} @url{url, text} @uref{/man.cgi/1/ls,,ls}
 node_directions:
  prev->@sub{g}H 3@sup{rd}
  up->Top
';

$result_sections_list{'at_commands_in_refs_latin1'} = '1|Top
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->@- @{ @}
 section_children:
  1|@- @{ @}
  2|@  @	 @! @* @. @: .@: @? @@
  3|@atchar{} @lbracechar{} @rbracechar{} @backslashchar{} @hashchar{}
  4|@LaTeX{} @TeX{} @comma{} @dots{} @enddots{}
  5|@error{} @euro{} @exclamdown{}
  6|@ordf{} @ordm{} @questiondown{}
  7|a@tie{}b @today{} @aa{}
  8|@AA{} @ae{} @oe{} @AE{} @OE{} @o{} @O{} @ss{} @l{} @L{} @DH{} @dh{} @th{}
  9|@"{a} @~{e} @^{@dotless{i}} @^{a} @`{a} @\'e @,{c} @={e} @ringaccent{e} @H{e} @ogonek{e}
  10|@dotaccent{e} @u{e} @ubaraccent{e} @udotaccent{e} @v{e} @dotless{j} @tieaccent{ee}
  11|@dotless{i} @`{@=E} @,{@\'C}
  12|@quotedblleft{} @quotedblright{} @quoteleft{} @quoteright{} @quotedblbase{} @quotesinglbase{}
  13|@guillemetleft{} @guillemetright{} @guillemotleft{} @guillemotright{} @guilsinglleft{} @guilsinglright{}
  14|`` \'\' --- -- ` \'
  15|@acronym{AAA, fff} @acronym{AAA} @acronym{BBB}
  16|@abbr{CCC, rrr} @abbr{CCC} @abbr{DDD}
  17|@email{someone@@somewher, the someone} @email{no_explain@@there}
  18|@image{f--ile1}  @image{f--ile,aze,az,alt,e--xt}
  19|@verb{. @ {} . .}
  20|@cite{cite @asis{asis}} @w{in @@w @b{b}} @r{in r} @sc{sc} @strong{str} @t{t} @var{var} @dfn{dfn} @i{i}
  21|@env{env} @code{code} @option{option} @samp{samp} @command{command} @file{file} @kbd{C-x @key{ESC}}
  22|8.27@dmn{in}
  23|@sansserif{sansserif} @slanted{slanted}
  24|@indicateurl{indicateurl}
  25|@sub{g}H 3@sup{rd}
  26|@url{http://somewhere_aaa} @url{url, text} @uref{/man.cgi/1/ls,,ls}
2|@- @{ @}
 associated_anchor_command: @- @{ @}
 associated_node: @- @{ @}
 section_directions:
  next->@  @	 @! @* @. @: .@: @? @@
  up->Top
 toplevel_directions:
  next->@  @	 @! @* @. @: .@: @? @@
  prev->Top
  up->Top
3|@  @	 @! @* @. @: .@: @? @@
 associated_anchor_command: @  @	 @! @* @. @: .@: @? @@
 associated_node: @  @	 @! @* @. @: .@: @? @@
 section_directions:
  next->@atchar{} @lbracechar{} @rbracechar{} @backslashchar{} @hashchar{}
  prev->@- @{ @}
  up->Top
 toplevel_directions:
  next->@atchar{} @lbracechar{} @rbracechar{} @backslashchar{} @hashchar{}
  prev->@- @{ @}
  up->Top
4|@atchar{} @lbracechar{} @rbracechar{} @backslashchar{} @hashchar{}
 associated_anchor_command: @atchar{} @lbracechar{} @rbracechar{} @backslashchar{} @hashchar{}
 associated_node: @atchar{} @lbracechar{} @rbracechar{} @backslashchar{} @hashchar{}
 section_directions:
  next->@LaTeX{} @TeX{} @comma{} @dots{} @enddots{}
  prev->@  @	 @! @* @. @: .@: @? @@
  up->Top
 toplevel_directions:
  next->@LaTeX{} @TeX{} @comma{} @dots{} @enddots{}
  prev->@  @	 @! @* @. @: .@: @? @@
  up->Top
5|@LaTeX{} @TeX{} @comma{} @dots{} @enddots{}
 associated_anchor_command: @LaTeX{} @TeX{} @comma{} @dots{} @enddots{}
 associated_node: @LaTeX{} @TeX{} @comma{} @dots{} @enddots{}
 section_directions:
  next->@error{} @euro{} @exclamdown{}
  prev->@atchar{} @lbracechar{} @rbracechar{} @backslashchar{} @hashchar{}
  up->Top
 toplevel_directions:
  next->@error{} @euro{} @exclamdown{}
  prev->@atchar{} @lbracechar{} @rbracechar{} @backslashchar{} @hashchar{}
  up->Top
6|@error{} @euro{} @exclamdown{}
 associated_anchor_command: @error{} @euro{} @exclamdown{}
 associated_node: @error{} @euro{} @exclamdown{}
 section_directions:
  next->@ordf{} @ordm{} @questiondown{}
  prev->@LaTeX{} @TeX{} @comma{} @dots{} @enddots{}
  up->Top
 toplevel_directions:
  next->@ordf{} @ordm{} @questiondown{}
  prev->@LaTeX{} @TeX{} @comma{} @dots{} @enddots{}
  up->Top
7|@ordf{} @ordm{} @questiondown{}
 associated_anchor_command: @ordf{} @ordm{} @questiondown{}
 associated_node: @ordf{} @ordm{} @questiondown{}
 section_directions:
  next->a@tie{}b @today{} @aa{}
  prev->@error{} @euro{} @exclamdown{}
  up->Top
 toplevel_directions:
  next->a@tie{}b @today{} @aa{}
  prev->@error{} @euro{} @exclamdown{}
  up->Top
8|a@tie{}b @today{} @aa{}
 associated_anchor_command: a@tie{}b @today{} @aa{}
 associated_node: a@tie{}b @today{} @aa{}
 section_directions:
  next->@AA{} @ae{} @oe{} @AE{} @OE{} @o{} @O{} @ss{} @l{} @L{} @DH{} @dh{} @th{}
  prev->@ordf{} @ordm{} @questiondown{}
  up->Top
 toplevel_directions:
  next->@AA{} @ae{} @oe{} @AE{} @OE{} @o{} @O{} @ss{} @l{} @L{} @DH{} @dh{} @th{}
  prev->@ordf{} @ordm{} @questiondown{}
  up->Top
9|@AA{} @ae{} @oe{} @AE{} @OE{} @o{} @O{} @ss{} @l{} @L{} @DH{} @dh{} @th{}
 associated_anchor_command: @AA{} @ae{} @oe{} @AE{} @OE{} @o{} @O{} @ss{} @l{} @L{} @DH{} @dh{} @th{}
 associated_node: @AA{} @ae{} @oe{} @AE{} @OE{} @o{} @O{} @ss{} @l{} @L{} @DH{} @dh{} @th{}
 section_directions:
  next->@"{a} @~{e} @^{@dotless{i}} @^{a} @`{a} @\'e @,{c} @={e} @ringaccent{e} @H{e} @ogonek{e}
  prev->a@tie{}b @today{} @aa{}
  up->Top
 toplevel_directions:
  next->@"{a} @~{e} @^{@dotless{i}} @^{a} @`{a} @\'e @,{c} @={e} @ringaccent{e} @H{e} @ogonek{e}
  prev->a@tie{}b @today{} @aa{}
  up->Top
10|@"{a} @~{e} @^{@dotless{i}} @^{a} @`{a} @\'e @,{c} @={e} @ringaccent{e} @H{e} @ogonek{e}
 associated_anchor_command: @"{a} @~{e} @^{@dotless{i}} @^{a} @`{a} @\'e @,{c} @={e} @ringaccent{e} @H{e} @ogonek{e}
 associated_node: @"{a} @~{e} @^{@dotless{i}} @^{a} @`{a} @\'e @,{c} @={e} @ringaccent{e} @H{e} @ogonek{e}
 section_directions:
  next->@dotaccent{e} @u{e} @ubaraccent{e} @udotaccent{e} @v{e} @dotless{j} @tieaccent{ee}
  prev->@AA{} @ae{} @oe{} @AE{} @OE{} @o{} @O{} @ss{} @l{} @L{} @DH{} @dh{} @th{}
  up->Top
 toplevel_directions:
  next->@dotaccent{e} @u{e} @ubaraccent{e} @udotaccent{e} @v{e} @dotless{j} @tieaccent{ee}
  prev->@AA{} @ae{} @oe{} @AE{} @OE{} @o{} @O{} @ss{} @l{} @L{} @DH{} @dh{} @th{}
  up->Top
11|@dotaccent{e} @u{e} @ubaraccent{e} @udotaccent{e} @v{e} @dotless{j} @tieaccent{ee}
 associated_anchor_command: @dotaccent{e} @u{e} @ubaraccent{e} @udotaccent{e} @v{e} @dotless{j} @tieaccent{ee}
 associated_node: @dotaccent{e} @u{e} @ubaraccent{e} @udotaccent{e} @v{e} @dotless{j} @tieaccent{ee}
 section_directions:
  next->@dotless{i} @`{@=E} @,{@\'C}
  prev->@"{a} @~{e} @^{@dotless{i}} @^{a} @`{a} @\'e @,{c} @={e} @ringaccent{e} @H{e} @ogonek{e}
  up->Top
 toplevel_directions:
  next->@dotless{i} @`{@=E} @,{@\'C}
  prev->@"{a} @~{e} @^{@dotless{i}} @^{a} @`{a} @\'e @,{c} @={e} @ringaccent{e} @H{e} @ogonek{e}
  up->Top
12|@dotless{i} @`{@=E} @,{@\'C}
 associated_anchor_command: @dotless{i} @`{@=E} @,{@\'C}
 associated_node: @dotless{i} @`{@=E} @,{@\'C}
 section_directions:
  next->@quotedblleft{} @quotedblright{} @quoteleft{} @quoteright{} @quotedblbase{} @quotesinglbase{}
  prev->@dotaccent{e} @u{e} @ubaraccent{e} @udotaccent{e} @v{e} @dotless{j} @tieaccent{ee}
  up->Top
 toplevel_directions:
  next->@quotedblleft{} @quotedblright{} @quoteleft{} @quoteright{} @quotedblbase{} @quotesinglbase{}
  prev->@dotaccent{e} @u{e} @ubaraccent{e} @udotaccent{e} @v{e} @dotless{j} @tieaccent{ee}
  up->Top
13|@quotedblleft{} @quotedblright{} @quoteleft{} @quoteright{} @quotedblbase{} @quotesinglbase{}
 associated_anchor_command: @quotedblleft{} @quotedblright{} @quoteleft{} @quoteright{} @quotedblbase{} @quotesinglbase{}
 associated_node: @quotedblleft{} @quotedblright{} @quoteleft{} @quoteright{} @quotedblbase{} @quotesinglbase{}
 section_directions:
  next->@guillemetleft{} @guillemetright{} @guillemotleft{} @guillemotright{} @guilsinglleft{} @guilsinglright{}
  prev->@dotless{i} @`{@=E} @,{@\'C}
  up->Top
 toplevel_directions:
  next->@guillemetleft{} @guillemetright{} @guillemotleft{} @guillemotright{} @guilsinglleft{} @guilsinglright{}
  prev->@dotless{i} @`{@=E} @,{@\'C}
  up->Top
14|@guillemetleft{} @guillemetright{} @guillemotleft{} @guillemotright{} @guilsinglleft{} @guilsinglright{}
 associated_anchor_command: @guillemetleft{} @guillemetright{} @guillemotleft{} @guillemotright{} @guilsinglleft{} @guilsinglright{}
 associated_node: @guillemetleft{} @guillemetright{} @guillemotleft{} @guillemotright{} @guilsinglleft{} @guilsinglright{}
 section_directions:
  next->`` \'\' --- -- ` \'
  prev->@quotedblleft{} @quotedblright{} @quoteleft{} @quoteright{} @quotedblbase{} @quotesinglbase{}
  up->Top
 toplevel_directions:
  next->`` \'\' --- -- ` \'
  prev->@quotedblleft{} @quotedblright{} @quoteleft{} @quoteright{} @quotedblbase{} @quotesinglbase{}
  up->Top
15|`` \'\' --- -- ` \'
 associated_anchor_command: `` \'\' --- -- ` \'
 associated_node: `` \'\' --- -- ` \'
 section_directions:
  next->@acronym{AAA, fff} @acronym{AAA} @acronym{BBB}
  prev->@guillemetleft{} @guillemetright{} @guillemotleft{} @guillemotright{} @guilsinglleft{} @guilsinglright{}
  up->Top
 toplevel_directions:
  next->@acronym{AAA, fff} @acronym{AAA} @acronym{BBB}
  prev->@guillemetleft{} @guillemetright{} @guillemotleft{} @guillemotright{} @guilsinglleft{} @guilsinglright{}
  up->Top
16|@acronym{AAA, fff} @acronym{AAA} @acronym{BBB}
 associated_anchor_command: @acronym{AAA, fff} @acronym{AAA} @acronym{BBB}
 associated_node: @acronym{AAA, fff} @acronym{AAA} @acronym{BBB}
 section_directions:
  next->@abbr{CCC, rrr} @abbr{CCC} @abbr{DDD}
  prev->`` \'\' --- -- ` \'
  up->Top
 toplevel_directions:
  next->@abbr{CCC, rrr} @abbr{CCC} @abbr{DDD}
  prev->`` \'\' --- -- ` \'
  up->Top
17|@abbr{CCC, rrr} @abbr{CCC} @abbr{DDD}
 associated_anchor_command: @abbr{CCC, rrr} @abbr{CCC} @abbr{DDD}
 associated_node: @abbr{CCC, rrr} @abbr{CCC} @abbr{DDD}
 section_directions:
  next->@email{someone@@somewher, the someone} @email{no_explain@@there}
  prev->@acronym{AAA, fff} @acronym{AAA} @acronym{BBB}
  up->Top
 toplevel_directions:
  next->@email{someone@@somewher, the someone} @email{no_explain@@there}
  prev->@acronym{AAA, fff} @acronym{AAA} @acronym{BBB}
  up->Top
18|@email{someone@@somewher, the someone} @email{no_explain@@there}
 associated_anchor_command: @email{someone@@somewher, the someone} @email{no_explain@@there}
 associated_node: @email{someone@@somewher, the someone} @email{no_explain@@there}
 section_directions:
  next->@image{f--ile1}  @image{f--ile,aze,az,alt,e--xt}
  prev->@abbr{CCC, rrr} @abbr{CCC} @abbr{DDD}
  up->Top
 toplevel_directions:
  next->@image{f--ile1}  @image{f--ile,aze,az,alt,e--xt}
  prev->@abbr{CCC, rrr} @abbr{CCC} @abbr{DDD}
  up->Top
19|@image{f--ile1}  @image{f--ile,aze,az,alt,e--xt}
 associated_anchor_command: @image{f--ile1}  @image{f--ile,aze,az,alt,e--xt}
 associated_node: @image{f--ile1}  @image{f--ile,aze,az,alt,e--xt}
 section_directions:
  next->@verb{. @ {} . .}
  prev->@email{someone@@somewher, the someone} @email{no_explain@@there}
  up->Top
 toplevel_directions:
  next->@verb{. @ {} . .}
  prev->@email{someone@@somewher, the someone} @email{no_explain@@there}
  up->Top
20|@verb{. @ {} . .}
 associated_anchor_command: @verb{. @ {} . .}
 associated_node: @verb{. @ {} . .}
 section_directions:
  next->@cite{cite @asis{asis}} @w{in @@w @b{b}} @r{in r} @sc{sc} @strong{str} @t{t} @var{var} @dfn{dfn} @i{i}
  prev->@image{f--ile1}  @image{f--ile,aze,az,alt,e--xt}
  up->Top
 toplevel_directions:
  next->@cite{cite @asis{asis}} @w{in @@w @b{b}} @r{in r} @sc{sc} @strong{str} @t{t} @var{var} @dfn{dfn} @i{i}
  prev->@image{f--ile1}  @image{f--ile,aze,az,alt,e--xt}
  up->Top
21|@cite{cite @asis{asis}} @w{in @@w @b{b}} @r{in r} @sc{sc} @strong{str} @t{t} @var{var} @dfn{dfn} @i{i}
 associated_anchor_command: @cite{cite @asis{asis}} @w{in @@w @b{b}} @r{in r} @sc{sc} @strong{str} @t{t} @var{var} @dfn{dfn} @i{i}
 associated_node: @cite{cite @asis{asis}} @w{in @@w @b{b}} @r{in r} @sc{sc} @strong{str} @t{t} @var{var} @dfn{dfn} @i{i}
 section_directions:
  next->@env{env} @code{code} @option{option} @samp{samp} @command{command} @file{file} @kbd{C-x @key{ESC}}
  prev->@verb{. @ {} . .}
  up->Top
 toplevel_directions:
  next->@env{env} @code{code} @option{option} @samp{samp} @command{command} @file{file} @kbd{C-x @key{ESC}}
  prev->@verb{. @ {} . .}
  up->Top
22|@env{env} @code{code} @option{option} @samp{samp} @command{command} @file{file} @kbd{C-x @key{ESC}}
 associated_anchor_command: @env{env} @code{code} @option{option} @samp{samp} @command{command} @file{file} @kbd{C-x @key{ESC}}
 associated_node: @env{env} @code{code} @option{option} @samp{samp} @command{command} @file{file} @kbd{C-x @key{ESC}}
 section_directions:
  next->8.27@dmn{in}
  prev->@cite{cite @asis{asis}} @w{in @@w @b{b}} @r{in r} @sc{sc} @strong{str} @t{t} @var{var} @dfn{dfn} @i{i}
  up->Top
 toplevel_directions:
  next->8.27@dmn{in}
  prev->@cite{cite @asis{asis}} @w{in @@w @b{b}} @r{in r} @sc{sc} @strong{str} @t{t} @var{var} @dfn{dfn} @i{i}
  up->Top
23|8.27@dmn{in}
 associated_anchor_command: 8.27@dmn{in}
 associated_node: 8.27@dmn{in}
 section_directions:
  next->@sansserif{sansserif} @slanted{slanted}
  prev->@env{env} @code{code} @option{option} @samp{samp} @command{command} @file{file} @kbd{C-x @key{ESC}}
  up->Top
 toplevel_directions:
  next->@sansserif{sansserif} @slanted{slanted}
  prev->@env{env} @code{code} @option{option} @samp{samp} @command{command} @file{file} @kbd{C-x @key{ESC}}
  up->Top
24|@sansserif{sansserif} @slanted{slanted}
 associated_anchor_command: @sansserif{sansserif} @slanted{slanted}
 associated_node: @sansserif{sansserif} @slanted{slanted}
 section_directions:
  next->@indicateurl{indicateurl}
  prev->8.27@dmn{in}
  up->Top
 toplevel_directions:
  next->@indicateurl{indicateurl}
  prev->8.27@dmn{in}
  up->Top
25|@indicateurl{indicateurl}
 associated_anchor_command: @indicateurl{indicateurl}
 associated_node: @indicateurl{indicateurl}
 section_directions:
  next->@sub{g}H 3@sup{rd}
  prev->@sansserif{sansserif} @slanted{slanted}
  up->Top
 toplevel_directions:
  next->@sub{g}H 3@sup{rd}
  prev->@sansserif{sansserif} @slanted{slanted}
  up->Top
26|@sub{g}H 3@sup{rd}
 associated_anchor_command: @sub{g}H 3@sup{rd}
 associated_node: @sub{g}H 3@sup{rd}
 section_directions:
  next->@url{http://somewhere_aaa} @url{url, text} @uref{/man.cgi/1/ls,,ls}
  prev->@indicateurl{indicateurl}
  up->Top
 toplevel_directions:
  next->@url{http://somewhere_aaa} @url{url, text} @uref{/man.cgi/1/ls,,ls}
  prev->@indicateurl{indicateurl}
  up->Top
27|@url{http://somewhere_aaa} @url{url, text} @uref{/man.cgi/1/ls,,ls}
 associated_anchor_command: @url{http://somewhere_aaa} @url{url, text} @uref{/man.cgi/1/ls,,ls}
 associated_node: @url{http://somewhere_aaa} @url{url, text} @uref{/man.cgi/1/ls,,ls}
 section_directions:
  prev->@sub{g}H 3@sup{rd}
  up->Top
 toplevel_directions:
  prev->@sub{g}H 3@sup{rd}
  up->Top
';

$result_sectioning_root{'at_commands_in_refs_latin1'} = 'level: -1
list:
 1|Top
';

$result_headings_list{'at_commands_in_refs_latin1'} = '';

$result_converted_errors{'file_html'}->{'at_commands_in_refs_latin1'} = '* W at_commands_in_refs.texi:l88|@image file `f--ile1\' (for HTML) not found, using `f--ile1.jpg\'
 warning: @image file `f--ile1\' (for HTML) not found, using `f--ile1.jpg\'

* W at_commands_in_refs.texi:l86|@image file `f--ile1\' (for HTML) not found, using `f--ile1.jpg\'
 warning: @image file `f--ile1\' (for HTML) not found, using `f--ile1.jpg\'

* W at_commands_in_refs.texi:l86|@image file `f--ile1\' (for HTML) not found, using `f--ile1.jpg\'
 warning: @image file `f--ile1\' (for HTML) not found, using `f--ile1.jpg\'

* W at_commands_in_refs.texi:l88|@image file `f--ile1\' (for HTML) not found, using `f--ile1.jpg\'
 warning: @image file `f--ile1\' (for HTML) not found, using `f--ile1.jpg\'

* W at_commands_in_refs.texi:l154|@image file `f--ile1\' (for HTML) not found, using `f--ile1.jpg\'
 warning: @image file `f--ile1\' (for HTML) not found, using `f--ile1.jpg\'

';

$result_converted_errors{'file_info'}->{'at_commands_in_refs_latin1'} = '* W at_commands_in_refs.texi:l86|could not find @image file `f--ile1.txt\' nor alternate text
 warning: could not find @image file `f--ile1.txt\' nor alternate text

* W at_commands_in_refs.texi:l22|could not find @image file `f--ile1.txt\' nor alternate text
 warning: could not find @image file `f--ile1.txt\' nor alternate text

* W at_commands_in_refs.texi:l30|menu entry node name should not contain `:\'
 warning: menu entry node name should not contain `:\'

* W at_commands_in_refs.texi:l42|node name should not contain `,\': LaTeX TeX , ... ...
 warning: node name should not contain `,\': LaTeX TeX , ... ...

* W at_commands_in_refs.texi:l63|node name should not contain `,\': i E=` C\',
 warning: node name should not contain `,\': i E=` C\',

* W at_commands_in_refs.texi:l66|node name should not contain `,\': " " ` \' ,, ,
 warning: node name should not contain `,\': " " ` \' ,, ,

* W at_commands_in_refs.texi:l88|could not find @image file `f--ile1.txt\' nor alternate text
 warning: could not find @image file `f--ile1.txt\' nor alternate text

* W at_commands_in_refs.texi:l86|could not find @image file `f--ile1.txt\' nor alternate text
 warning: could not find @image file `f--ile1.txt\' nor alternate text

* W at_commands_in_refs.texi:l171|@ref node name should not contain `:\'
 warning: @ref node name should not contain `:\'

';

1;
