use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'value_in_misc_commands'} = '*document_root C5
 *before_node_section C1
  *preamble C2
   *normal_command@set C2
    *line_following_arg C2
     {ignorable_leading_space: }
     {raw:text}
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:atext}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
 *normal_command@node C1 l3 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
 *normal_command@top C2 l4 {top atext}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:top atext}
    >SOURCEMARKS
    >value_expansion<start;1><p:4>{atext}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:text}
       >{ignorable_delimiter:}}
    >value_expansion<end;1><p:9>
    {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C132 l6 {chap}
 |node_number:{2}
 |target_identifier:{chap}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:chap}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@subheading C1 l8
  |global_command_number:{1}
  |heading_number:{1}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Comment like: atext}
    >SOURCEMARKS
    >value_expansion<start;2><p:14>{atext}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:text}
       >{ignorable_delimiter:}}
    >value_expansion<end;2><p:19>
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:Text line followed by a comment on the same line and another below }
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:comment @value{text}}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:comment @value{text}}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:pagesizes_arg}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:200mm,150mm}
    {ignorable_space_after:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:afourpaper_macro}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:@afourpaper}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >expanded_conditional_command<start;1><p:1>
   >*normal_command@ifnottex C1 l16
    >*arguments_line C1
     >*line_arg C1
      >{ignorable_leading_space:\\n}
  *normal_command@pagesizes C1 l17
  >SOURCEMARKS
  >expanded_conditional_command<end;1>
   >*normal_command@end C1 l18
   >|text_arg:{ifnottex}
    >*line_arg C3
     >{ignorable_leading_space: }
     >{normal_text:ifnottex}
     >{ignorable_space_after:\\n}
  >value_expansion<start;4>{@afourpaper}
   >*normal_command@value C1
    >*brace_arg C3
     >{ignorable_delimiter:{}
     >{normal_text:afourpaper_macro}
     >{ignorable_delimiter:}}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;3><p:1>{200mm,150mm}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:pagesizes_arg}
       >{ignorable_delimiter:}}
    {normal_text:200mm,150mm}
    >SOURCEMARKS
    >value_expansion<end;3><p:11>
    {ignorable_space_after:\\n}
  *normal_command@afourpaper C1 l19
   *line_following_arg C1
    {ignorable_leading_space:\\n}
    >SOURCEMARKS
    >value_expansion<end;4>
  *normal_command@headings C1 l20
  |global_command_number:{1}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:on line following headings atext}
    >SOURCEMARKS
    >value_expansion<start;5><p:27>{atext}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:text}
       >{ignorable_delimiter:}}
    >value_expansion<end;5><p:32>
    {ignorable_space_after:\\n}
  *normal_command@oddfooting C1 l21
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:some text ignored atext}
    >SOURCEMARKS
    >value_expansion<start;6><p:18>{atext}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:text}
       >{ignorable_delimiter:}}
    >value_expansion<end;6><p:23>
    {ignorable_space_after:\\n}
  *normal_command@everyheading C1 l22
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:on line following everyheading atext}
    >SOURCEMARKS
    >value_expansion<start;7><p:31>{atext}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:text}
       >{ignorable_delimiter:}}
    >value_expansion<end;7><p:36>
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:need_arg}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:0.1}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >expanded_conditional_command<start;2><p:1>
   >*normal_command@ifnottex C1 l26
    >*arguments_line C1
     >*line_arg C1
      >{ignorable_leading_space:\\n}
  *normal_command@need C1 l27
  |misc_args:A{0.1}
  >SOURCEMARKS
  >expanded_conditional_command<end;2>
   >*normal_command@end C1 l28
   >|text_arg:{ifnottex}
    >*line_arg C3
     >{ignorable_leading_space: }
     >{normal_text:ifnottex}
     >{ignorable_space_after:\\n}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;8><p:1>{0.1}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:need_arg}
       >{ignorable_delimiter:}}
    {normal_text:0.1}
    >SOURCEMARKS
    >value_expansion<end;8><p:3>
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@set C2
  >SOURCEMARKS
  >value_expansion<start;9>{@raisesections}
   >*normal_command@value C1
    >*brace_arg C3
     >{ignorable_delimiter:{}
     >{normal_text:raisesections_macro}
     >{ignorable_delimiter:}}
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:raisesections_macro}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:@raisesections}
    {ignorable_space_after:\\n}
  *normal_command@raisesections C1
   *line_following_arg C1
    {ignorable_leading_space:\\n}
    >SOURCEMARKS
    >value_expansion<end;9>
  *normal_command@set C2
  >SOURCEMARKS
  >value_expansion<start;10>{@lowersections}
   >*normal_command@value C1
    >*brace_arg C3
     >{ignorable_delimiter:{}
     >{normal_text:lowersections_macro}
     >{ignorable_delimiter:}}
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:lowersections_macro}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:@lowersections}
    {ignorable_space_after:\\n}
  *normal_command@lowersections C1
   *line_following_arg C1
    {ignorable_leading_space:\\n}
    >SOURCEMARKS
    >value_expansion<end;10>
  {empty_line:\\n}
  *normal_command@c C1
  >SOURCEMARKS
  >expanded_conditional_command<start;3>
   >*normal_command@ifnottex C1 l36
    >*arguments_line C1
     >*line_arg C1
      >{ignorable_leading_space:\\n}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:tex error: Use of \\ doesn\'t match its definition.}
    {ignorable_space_after:\\n}
  *paragraph C3
   *normal_command@@
   {normal_text:definfoenclose phoo,//,\\\\  }
   *normal_command@definfoenclose C1 l37
   |misc_args:A{phoo|//|\\\\}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:phoo,//,\\\\}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C2
   *definfoenclose_command@phoo C1 l39
   |infoenclose_begin:{//}
   |infoenclose_end:{\\\\}
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:bar}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   >SOURCEMARKS
   >expanded_conditional_command<end;3><p:1>
    >*normal_command@end C1 l40
    >|text_arg:{ifnottex}
     >*line_arg C3
      >{ignorable_leading_space: }
      >{normal_text:ifnottex}
      >{ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:definfoenclose_name}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:phi}
    {ignorable_space_after:\\n}
  *normal_command@definfoenclose C1 l43
  |misc_args:A{phi|:|:}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;11><p:1>{phi}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:definfoenclose_name}
       >{ignorable_delimiter:}}
    {normal_text:phi,:,:}
    >SOURCEMARKS
    >value_expansion<end;11><p:3>
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C2
   *definfoenclose_command@phi C1 l45
   |infoenclose_begin:{:}
   |infoenclose_end:{:}
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:bar}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:strong_macro}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:@strong}
    {ignorable_space_after:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:strong_name}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:strong}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >value_expansion<start;12><p:1>{@strong}
   >*normal_command@value C1
    >*brace_arg C3
     >{ignorable_delimiter:{}
     >{normal_text:strong_macro}
     >{ignorable_delimiter:}}
  *paragraph C2
   *normal_command@strong C2 l50
    {space_after_cmd_before_arg:}
    >SOURCEMARKS
    >value_expansion<end;12>
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:very strong}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *normal_command@definfoenclose C1 l52
  |misc_args:A{strong|(strong:|:)}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;13><p:1>{strong}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:strong_name}
       >{ignorable_delimiter:}}
    {normal_text:strong,(strong:,:)}
    >SOURCEMARKS
    >value_expansion<end;13><p:6>
    >value_expansion<start;14><p:8>{strong}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:strong_name}
       >{ignorable_delimiter:}}
    >value_expansion<end;14><p:14>
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >value_expansion<start;15><p:1>{@strong}
   >*normal_command@value C1
    >*brace_arg C3
     >{ignorable_delimiter:{}
     >{normal_text:strong_macro}
     >{ignorable_delimiter:}}
  *paragraph C2
   *definfoenclose_command@strong C2 l54
   |infoenclose_begin:{(strong:}
   |infoenclose_end:{:)}
    {space_after_cmd_before_arg:}
    >SOURCEMARKS
    >value_expansion<end;15>
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text: is it really strong? }
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@kbd C1 l56
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:something before kbdinputstyle}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:kbdinputstyle_arg}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:code}
    {ignorable_space_after:\\n}
  *normal_command@kbdinputstyle C1 l59
  |global_command_number:{1}
  |misc_args:A{code}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;16><p:1>{code}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:kbdinputstyle_arg}
       >{ignorable_delimiter:}}
    {normal_text:code}
    >SOURCEMARKS
    >value_expansion<end;16><p:4>
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@kbd C1 l61
   |kbd_code:{1}
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:truc}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *normal_command@example C3 l63
   *arguments_line C1
    *line_arg C1
     {ignorable_leading_space:\\n}
   *preformatted C2
    *normal_command@kbd C1 l64
    |kbd_code:{1}
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:example}
      {ignorable_delimiter:}}
    {normal_text:\\n}
   *normal_command@end C1 l65
   |text_arg:{example}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:asis_arg}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:asis}
    {ignorable_space_after:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:zero}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:0}
    {ignorable_space_after:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:none_arg}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:none}
    {ignorable_space_after:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:four}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:4}
    {ignorable_space_after:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:six}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:6}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@paragraphindent C1 l73
  |global_command_number:{1}
  |misc_args:A{asis}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;17><p:1>{asis}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:asis_arg}
       >{ignorable_delimiter:}}
    {normal_text:asis}
    >SOURCEMARKS
    >value_expansion<end;17><p:4>
    {ignorable_space_after:\\n}
  *normal_command@paragraphindent C1 l74
  |global_command_number:{2}
  |misc_args:A{0}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;18><p:1>{0}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:zero}
       >{ignorable_delimiter:}}
    {normal_text:0}
    >SOURCEMARKS
    >value_expansion<end;18><p:1>
    {ignorable_space_after:\\n}
  *normal_command@paragraphindent C1 l75
  |global_command_number:{3}
  |misc_args:A{none}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;19><p:1>{none}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:none_arg}
       >{ignorable_delimiter:}}
    {normal_text:none}
    >SOURCEMARKS
    >value_expansion<end;19><p:4>
    {ignorable_space_after:\\n}
  *normal_command@paragraphindent C1 l76
  |global_command_number:{4}
  |misc_args:A{4}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;20><p:1>{4}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:four}
       >{ignorable_delimiter:}}
    {normal_text:4}
    >SOURCEMARKS
    >value_expansion<end;20><p:1>
    {ignorable_space_after:\\n}
  *normal_command@firstparagraphindent C1 l77
  |global_command_number:{1}
  |misc_args:A{none}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;21><p:1>{none}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:none_arg}
       >{ignorable_delimiter:}}
    {normal_text:none}
    >SOURCEMARKS
    >value_expansion<end;21><p:4>
    {ignorable_space_after:\\n}
  *normal_command@exampleindent C1 l78
  |global_command_number:{1}
  |misc_args:A{6}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;22><p:1>{6}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:six}
       >{ignorable_delimiter:}}
    {normal_text:6}
    >SOURCEMARKS
    >value_expansion<end;22><p:1>
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:end_arg}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:end}
    {ignorable_space_after:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:separate_arg}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:separate}
    {ignorable_space_after: \\n}
  *normal_command@footnotestyle C1 l82
  |misc_args:A{end}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;23><p:1>{end}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:end_arg}
       >{ignorable_delimiter:}}
    {normal_text:end}
    >SOURCEMARKS
    >value_expansion<end;23><p:3>
    {ignorable_space_after:\\n}
  *normal_command@footnotestyle C1 l83
  |misc_args:A{separate}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;24><p:1>{separate}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:separate_arg}
       >{ignorable_delimiter:}}
    {normal_text:separate}
    >SOURCEMARKS
    >value_expansion<end;24><p:8>
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:latin1}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:ISO-8859-1}
    {ignorable_space_after:\\n}
  *normal_command@documentencoding C1 l86
  |global_command_number:{1}
  |input_encoding_name:{iso-8859-1}
  |text_arg:{ISO-8859-1}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;25><p:1>{ISO-8859-1}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:latin1}
       >{ignorable_delimiter:}}
    {normal_text:ISO-8859-1}
    >SOURCEMARKS
    >value_expansion<end;25><p:10>
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:en}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:en}
    {ignorable_space_after:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:documentlanguage_command}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:@documentlanguage}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C2
   {normal_text:documentlanguage }
   *normal_command@documentlanguage C1 l91
   |global_command_number:{1}
   |text_arg:{en}
    *line_arg C3
     {ignorable_leading_space:  }
     >SOURCEMARKS
     >value_expansion<start;26><p:2>{en}
      >*normal_command@value C1
       >*brace_arg C3
        >{ignorable_delimiter:{}
        >{normal_text:en}
        >{ignorable_delimiter:}}
     {normal_text:en}
     >SOURCEMARKS
     >value_expansion<end;26><p:2>
     {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:documentlanguage on its line\\n}
   >SOURCEMARKS
   >value_expansion<start;27><p:29>{@documentlanguage}
    >*normal_command@value C1
     >*brace_arg C3
      >{ignorable_delimiter:{}
      >{normal_text:documentlanguage_command}
      >{ignorable_delimiter:}}
   *normal_command@documentlanguage C1 l94
   |global_command_number:{2}
   |text_arg:{en}
    *line_arg C3
     {ignorable_leading_space:  }
     >SOURCEMARKS
     >value_expansion<end;27>
     {normal_text:en}
     {ignorable_space_after:\\n}
   {normal_text:line following documentlanguage\\n}
  {empty_line:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:on_arg}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:on}
    {ignorable_space_after:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:off_arg}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:off}
    {ignorable_space_after:\\n}
  *normal_command@frenchspacing C1 l99
  |global_command_number:{1}
  |misc_args:A{on}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;28><p:1>{on}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:on_arg}
       >{ignorable_delimiter:}}
    {normal_text:on}
    >SOURCEMARKS
    >value_expansion<end;28><p:2>
    {ignorable_space_after:\\n}
  *normal_command@frenchspacing C1 l100
  |global_command_number:{2}
  |misc_args:A{off}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;29><p:1>{off}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:off_arg}
       >{ignorable_delimiter:}}
    {normal_text:off}
    >SOURCEMARKS
    >value_expansion<end;29><p:3>
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@c C1
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:accepts 10 or 11}
    {ignorable_space_after:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:ten}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:10}
    {ignorable_space_after:\\n}
  *normal_command@fonttextsize C1 l104
  |misc_args:A{10}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;30><p:1>{10}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:ten}
       >{ignorable_delimiter:}}
    {normal_text:10}
    >SOURCEMARKS
    >value_expansion<end;30><p:2>
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@c C1
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:accept false or true}
    {ignorable_space_after:\\n}
  *normal_command@c C1
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:makeinfo don\'t care about the arg and remove the remaining of the line}
    {ignorable_space_after:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:false_arg}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:false}
    {ignorable_space_after:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:true_arg}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:true}
    {ignorable_space_after:\\n}
  *normal_command@allowcodebreaks C1 l110
  |global_command_number:{1}
  |misc_args:A{false}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;31><p:1>{false}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:false_arg}
       >{ignorable_delimiter:}}
    {normal_text:false}
    >SOURCEMARKS
    >value_expansion<end;31><p:5>
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@allowcodebreaks C1 l112
  |global_command_number:{2}
  |misc_args:A{true}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;32><p:1>{true}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:true_arg}
       >{ignorable_delimiter:}}
    {normal_text:true}
    >SOURCEMARKS
    >value_expansion<end;32><p:4>
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:page_macro}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:@page}
    {ignorable_space_after:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:noindent_macro}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:@noindent}
    {ignorable_space_after:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:refill_macro}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:@refill}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@@
   {normal_text:page }
   >SOURCEMARKS
   >value_expansion<start;33><p:5>{@page}
    >*normal_command@value C1
     >*brace_arg C3
      >{ignorable_delimiter:{}
      >{normal_text:page_macro}
      >{ignorable_delimiter:}}
  *normal_command@page C1
   *line_following_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<end;33>
    {raw:@@noindent @value{noindent_macro} @@refill @value{refill_macro} something}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >value_expansion<start;34><p:1>{@noindent}
   >*normal_command@value C1
    >*brace_arg C3
     >{ignorable_delimiter:{}
     >{normal_text:noindent_macro}
     >{ignorable_delimiter:}}
  *normal_command@noindent l120
  {ignorable_leading_space:     }
  >SOURCEMARKS
  >value_expansion<end;34>
  *paragraph C8
  |paragraph_noindent:{1}
   {normal_text:noindent at beginning of line\\n}
   >SOURCEMARKS
   >value_expansion<start;35><p:30>{@noindent}
    >*normal_command@value C1
     >*brace_arg C3
      >{ignorable_delimiter:{}
      >{normal_text:noindent_macro}
      >{ignorable_delimiter:}}
   *normal_command@noindent l121
   {ignorable_leading_space:\\n}
   >SOURCEMARKS
   >value_expansion<end;35>
   {normal_text:noindent on the preceding line\\n}
   {normal_text:  }
   >SOURCEMARKS
   >value_expansion<start;36><p:2>{@noindent}
    >*normal_command@value C1
     >*brace_arg C3
      >{ignorable_delimiter:{}
      >{normal_text:noindent_macro}
      >{ignorable_delimiter:}}
   *normal_command@noindent l123
   {ignorable_leading_space:    }
   >SOURCEMARKS
   >value_expansion<end;36>
   {normal_text:noindent after space at beginning of line\\n}
  *normal_command@page C1
   *line_following_arg C3
    {ignorable_leading_space:         }
    {raw:page at beginning of line}
    {ignorable_space_after:\\n}
  *normal_command@page C1
   *line_following_arg C1
    {ignorable_leading_space:\\n}
  *paragraph C1
   {normal_text:After page on it\'s own line.\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@@
   {normal_text:page }
   >SOURCEMARKS
   >value_expansion<start;37><p:5>{@page}
    >*normal_command@value C1
     >*brace_arg C3
      >{ignorable_delimiter:{}
      >{normal_text:page_macro}
      >{ignorable_delimiter:}}
  *normal_command@page C1
   *line_following_arg C3
    {ignorable_leading_space:   }
    >SOURCEMARKS
    >value_expansion<end;37>
    {raw:@@noindent @value{noindent_macro}    @@refill @value{refill_macro}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@set C2
  >SOURCEMARKS
  >value_expansion<start;38>{@contents}
   >*normal_command@value C1
    >*brace_arg C3
     >{ignorable_delimiter:{}
     >{normal_text:contents_macro}
     >{ignorable_delimiter:}}
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:contents_macro}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:@contents}
    {ignorable_space_after:\\n}
  *normal_command@contents C1 l131
  |global_command_number:{1}
   *line_following_arg C1
    {ignorable_leading_space:\\n}
    >SOURCEMARKS
    >value_expansion<end;38>
  {empty_line:\\n}
  *normal_command@vskip C1
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:@value{text}}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@set C2
  >SOURCEMARKS
  >value_expansion<start;39>{@exdent}
   >*normal_command@value C1
    >*brace_arg C3
     >{ignorable_delimiter:{}
     >{normal_text:exdent_macro}
     >{ignorable_delimiter:}}
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:exdent_macro}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:@exdent}
    {ignorable_space_after:\\n}
  *normal_command@exdent C1 l136
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<end;39>
    {normal_text:line after exdent}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:two}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:2}
    {ignorable_space_after:\\n}
  *normal_command@sp C1 l139
  |misc_args:A{2}
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >value_expansion<start;40><p:1>{2}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:two}
       >{ignorable_delimiter:}}
    {normal_text:2}
    >SOURCEMARKS
    >value_expansion<end;40><p:1>
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >value_expansion<start;41><p:1>{@contents}
   >*normal_command@value C1
    >*brace_arg C3
     >{ignorable_delimiter:{}
     >{normal_text:contents_macro}
     >{ignorable_delimiter:}}
  *normal_command@contents C1 l141
  |global_command_number:{2}
   *line_following_arg C1
    {ignorable_leading_space:\\n}
    >SOURCEMARKS
    >value_expansion<end;41>
  {empty_line:\\n}
  *normal_command@set C2
  >SOURCEMARKS
  >value_expansion<start;42>{@shortcontents}
   >*normal_command@value C1
    >*brace_arg C3
     >{ignorable_delimiter:{}
     >{normal_text:shortcontents_macro}
     >{ignorable_delimiter:}}
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:shortcontents_macro}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:@shortcontents}
    {ignorable_space_after:\\n}
  *normal_command@shortcontents C1 l144
  |global_command_number:{1}
   *line_following_arg C1
    {ignorable_leading_space:\\n}
    >SOURCEMARKS
    >value_expansion<end;42>
  {empty_line:\\n}
  *normal_command@set C2
   *line_following_arg C2
    {ignorable_leading_space: }
    {raw:bye_macro}
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:@bye}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >value_expansion<start;43><p:1>{@bye}
   >*normal_command@value C1
    >*brace_arg C3
     >{ignorable_delimiter:{}
     >{normal_text:bye_macro}
     >{ignorable_delimiter:}}
 *normal_command@bye C1
  *line_following_arg C1
   {ignorable_leading_space:}
   >SOURCEMARKS
   >value_expansion<end;43>
';


$result_texis{'value_in_misc_commands'} = '@set text atext

@node Top
@top top atext

@node chap

@subheading Comment like: atext

Text line followed by a comment on the same line and another below @c comment @value{text}
@c comment @value{text}

@set pagesizes_arg 200mm,150mm
@set afourpaper_macro @afourpaper

@pagesizes 200mm,150mm
@afourpaper
@headings on line following headings atext
@oddfooting some text ignored atext
@everyheading on line following everyheading atext

@set need_arg 0.1

@need 0.1

@set raisesections_macro @raisesections
@raisesections
@set lowersections_macro @lowersections
@lowersections

@c tex error: Use of \\ doesn\'t match its definition.
@@definfoenclose phoo,//,\\\\  @definfoenclose phoo,//,\\\\

@phoo{bar}

@set definfoenclose_name phi
@definfoenclose phi,:,:

@phi{bar}

@set strong_macro @strong
@set strong_name strong

@strong{very strong}

@definfoenclose strong,(strong:,:)

@strong{ is it really strong? }

@kbd{something before kbdinputstyle}

@set kbdinputstyle_arg code
@kbdinputstyle code

@kbd{truc}

@example
@kbd{example}
@end example

@set asis_arg asis
@set zero 0
@set none_arg none
@set four 4
@set six 6

@paragraphindent asis
@paragraphindent 0
@paragraphindent none
@paragraphindent 4
@firstparagraphindent none
@exampleindent 6

@set end_arg end
@set separate_arg separate 
@footnotestyle end
@footnotestyle separate

@set latin1 ISO-8859-1
@documentencoding ISO-8859-1

@set en en
@set documentlanguage_command @documentlanguage

documentlanguage @documentlanguage  en

documentlanguage on its line
@documentlanguage  en
line following documentlanguage

@set on_arg on
@set off_arg off
@frenchspacing on
@frenchspacing off

@c accepts 10 or 11
@set ten 10
@fonttextsize 10

@c accept false or true
@c makeinfo don\'t care about the arg and remove the remaining of the line
@set false_arg false
@set true_arg true
@allowcodebreaks false

@allowcodebreaks true

@set page_macro @page
@set noindent_macro @noindent
@set refill_macro @refill

@@page @page @@noindent @value{noindent_macro} @@refill @value{refill_macro} something

@noindent     noindent at beginning of line
@noindent
noindent on the preceding line
  @noindent    noindent after space at beginning of line
@page         page at beginning of line
@page
After page on it\'s own line.

@@page @page   @@noindent @value{noindent_macro}    @@refill @value{refill_macro}

@set contents_macro @contents
@contents

@vskip @value{text}

@set exdent_macro @exdent
@exdent line after exdent

@set two 2
@sp 2

@contents

@set shortcontents_macro @shortcontents
@shortcontents

@set bye_macro @bye

@bye';


$result_texts{'value_in_misc_commands'} = '
top atext
*********


Comment like: atext
-------------------

Text line followed by a comment on the same line and another below 





@definfoenclose phoo,//,\\\\  
bar


bar


very strong


 is it really strong? 

something before kbdinputstyle


truc

example






documentlanguage 
documentlanguage on its line
line following documentlanguage






@page 

noindent at beginning of line
noindent on the preceding line
  noindent after space at beginning of line


After page on it\'s own line.

@page 



line after exdent







';

$result_errors{'value_in_misc_commands'} = '* E l20|bad argument to @headings: on line following headings atext
 bad argument to @headings: on line following headings atext

* W l37|@definfoenclose is obsolete
 warning: @definfoenclose is obsolete

* W l37|@definfoenclose should only appear at the beginning of a line
 warning: @definfoenclose should only appear at the beginning of a line

* W l43|@definfoenclose is obsolete
 warning: @definfoenclose is obsolete

* WC l43|further warnings for @definfoenclose suppressed
 warning: further warnings for @definfoenclose suppressed

* W l83|multiple @footnotestyle
 warning: multiple @footnotestyle

* W l91|@documentlanguage should only appear at the beginning of a line
 warning: @documentlanguage should only appear at the beginning of a line

* W l118|@page should only appear at the beginning of a line
 warning: @page should only appear at the beginning of a line

* W l118|remaining argument on @page line: @@noindent @value{noindent_macro} @@refill @value{refill_macro} something
 warning: remaining argument on @page line: @@noindent @value{noindent_macro} @@refill @value{refill_macro} something

* W l121|@noindent is useless inside of a paragraph
 warning: @noindent is useless inside of a paragraph

* W l123|@noindent is useless inside of a paragraph
 warning: @noindent is useless inside of a paragraph

* W l124|remaining argument on @page line: page at beginning of line
 warning: remaining argument on @page line: page at beginning of line

* W l128|@page should only appear at the beginning of a line
 warning: @page should only appear at the beginning of a line

* W l128|remaining argument on @page line: @@noindent @value{noindent_macro}    @@refill @value{refill_macro}
 warning: remaining argument on @page line: @@noindent @value{noindent_macro}    @@refill @value{refill_macro}

* W l6|node `chap\' not in menu
 warning: node `chap\' not in menu

';

$result_nodes_list{'value_in_misc_commands'} = '1|Top
 associated_section: top atext
 associated_title_command: top atext
 node_directions:
  next->chap
2|chap
 associated_title_command: @subheading Comment like: atext
 node_directions:
  prev->Top
';

$result_sections_list{'value_in_misc_commands'} = '1|top atext
 associated_anchor_command: Top
 associated_node: Top
';

$result_sectioning_root{'value_in_misc_commands'} = 'level: -1
list:
 1|top atext
';

$result_headings_list{'value_in_misc_commands'} = '1|Comment like: atext
 associated_anchor_command: chap
';

1;
