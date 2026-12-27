use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'blockitem_no_item'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@linemacro C3 l1
   |formal_args:A{a|b|c}
   |macro_name:{mycommand}
    *arguments_line C4
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:mycommand}
      {ignorable_space_after: }
     *line_following_arg C2
      {ignorable_delimiter:{}
      {raw:a}
     *line_following_arg C3
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:b}
     *line_following_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:c}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:\\a\\, \\b\\ \\c\\\\n}
    *normal_command@end C1 l3
    |text_arg:{linemacro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:linemacro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
  *normal_command@itemize C3 l5
   *arguments_line C1
    *line_arg C1
     {ignorable_leading_space:\\n}
   *before_item C1
    *paragraph C3
     {normal_text:AA\\n}
     {normal_text:d, e f }
     >SOURCEMARKS
     >linemacro_expansion<start;1>
      >*linemacro_call@mycommand C3
       >*line_following_arg C2
        >{ignorable_leading_space: }
        >{raw:d}
       >*line_following_arg C2
        >{ignorable_leading_space: }
        >{raw:e}
       >*line_following_arg C2
        >{ignorable_leading_space: }
        >{raw:f @\\n@end itemize}
     *normal_command@\\n
   *normal_command@end C1 l8:@mycommand
   |text_arg:{itemize}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     >SOURCEMARKS
     >linemacro_expansion<end;1><p:7>
     {ignorable_space_after:\\n}
';


$result_texis{'blockitem_no_item'} = '@linemacro mycommand {a, b, c}
\\a\\, \\b\\ \\c\\
@end linemacro

@itemize
AA
d, e f @
@end itemize
';


$result_texts{'blockitem_no_item'} = '
AA
d, e f  ';

$result_errors{'blockitem_no_item'} = '* W l5|@itemize has text but no @item
 warning: @itemize has text but no @item

';

$result_nodes_list{'blockitem_no_item'} = '';

$result_sections_list{'blockitem_no_item'} = '';

$result_sectioning_root{'blockitem_no_item'} = '';

$result_headings_list{'blockitem_no_item'} = '';

1;
