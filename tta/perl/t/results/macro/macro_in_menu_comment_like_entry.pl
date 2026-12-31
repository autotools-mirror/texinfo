use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_in_menu_comment_like_entry'} = '*document_root C1
 *before_node_section C3
  *before_beginning C1
   {empty_line:\\n}
  *preamble C2
   *normal_command@macro C3 l2
   |formal_args:A{}
   |macro_name:{emptystring}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:emptystring}
      {ignorable_leading_space:\\n}
    {raw:\\n}
    *normal_command@end C1 l4
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *normal_command@menu C3 l6
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_comment C1
    *preformatted C4
     {normal_text:* a5}
     >SOURCEMARKS
     >macro_expansion<start;1><p:1>
      >*macro_call@emptystring C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
     >macro_expansion<end;1><p:1>
     >macro_expansion<start;2><p:3>
      >*macro_call@emptystring C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
     >macro_expansion<end;2><p:3>
     *normal_command@b C1 l7
     >SOURCEMARKS
     >macro_expansion<start;4>
      >*macro_call@emptystring C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
     >macro_expansion<end;4>
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:b}
       >SOURCEMARKS
       >macro_expansion<start;3><p:1>
        >*macro_call@emptystring C1
         >*argument C2
          >{ignorable_delimiter:{}
          >{ignorable_delimiter:}}
       >macro_expansion<end;3><p:1>
       {ignorable_delimiter:}}
     {normal_text:: }
     *normal_command@c C1
      *argument C3
       {ignorable_leading_space: }
       {raw:c}
       {ignorable_leading_space:\\n}
   *normal_command@end C1 l8
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
';


$result_texis{'macro_in_menu_comment_like_entry'} = '
@macro emptystring

@end macro

@menu
* a5@b{b}: @c c
@end menu
';


$result_texts{'macro_in_menu_comment_like_entry'} = '
* a5b: ';

$result_errors{'macro_in_menu_comment_like_entry'} = '';

$result_nodes_list{'macro_in_menu_comment_like_entry'} = '';

$result_sections_list{'macro_in_menu_comment_like_entry'} = '';

$result_sectioning_root{'macro_in_menu_comment_like_entry'} = '';

$result_headings_list{'macro_in_menu_comment_like_entry'} = '';

1;
