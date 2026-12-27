use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'no_arguments'} = '*document_root C1
 *before_node_section C6
  *preamble C2
   *normal_command@linemacro C3 l1
   |formal_args:A{}
   |macro_name:{noarg}
    *arguments_line C1
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:noarg}
      {ignorable_space_after:\\n}
    {raw:Body.\\n}
    *normal_command@end C1 l3
    |text_arg:{linemacro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:linemacro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:Body.\\n}
   >SOURCEMARKS
   >linemacro_expansion<start;1>
    >*linemacro_call@noarg C1
     >*line_following_arg C1
      >{raw:}
   >linemacro_expansion<end;1><p:5>
  {empty_line:\\n}
  *paragraph C1
   {normal_text:Body.\\n}
   >SOURCEMARKS
   >linemacro_expansion<start;2>
    >*linemacro_call@noarg C1
     >*line_following_arg C2
      >{ignorable_leading_space: }
      >{raw:A B}
   >linemacro_expansion<end;2><p:5>
  {empty_line:\\n}
  *paragraph C1
   {normal_text:Body.\\n}
   >SOURCEMARKS
   >linemacro_expansion<start;3>
    >*linemacro_call@noarg C1
     >*line_following_arg C4
      >{ignorable_leading_space: }
      >{ignorable_delimiter:{}
      >{raw:in brace}
      >{ignorable_delimiter:}}
   >linemacro_expansion<end;3><p:5>
';


$result_texis{'no_arguments'} = '@linemacro noarg
Body.
@end linemacro

Body.

Body.

Body.
';


$result_texts{'no_arguments'} = '
Body.

Body.

Body.
';

$result_errors{'no_arguments'} = '';

$result_nodes_list{'no_arguments'} = '';

$result_sections_list{'no_arguments'} = '';

$result_sectioning_root{'no_arguments'} = '';

$result_headings_list{'no_arguments'} = '';

1;
