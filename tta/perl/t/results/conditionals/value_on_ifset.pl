use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'value_on_ifset'} = '*document_root C1
 *before_node_section C3
  *preamble C3
   *normal_command@set C2
    *line_following_arg C2
     {ignorable_leading_space: }
     {raw:xval}
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:x}
     {ignorable_space_after:\\n}
   *normal_command@set C2
    *line_following_arg C2
     {ignorable_leading_space: }
     {raw:x}
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:1}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >expanded_conditional_command<start;1><p:1>
    >*normal_command@ifset C1 l4
     >*arguments_line C1
      >*line_arg C3
       >{ignorable_leading_space: }
       >>SOURCEMARKS
       >>value_expansion<start;1><p:1>{x}
        >>*normal_command@value C1
         >>*brace_arg C3
          >>{ignorable_delimiter:{}
          >>{normal_text:xval}
          >>{ignorable_delimiter:}}
       >{normal_text:x}
       >>SOURCEMARKS
       >>value_expansion<end;1><p:1>
       >{ignorable_space_after:\\n}
  *paragraph C1
   {normal_text:XVAL SET\\n}
   >SOURCEMARKS
   >expanded_conditional_command<end;1><p:9>
    >*normal_command@end C1 l6
    >|text_arg:{ifset}
     >*line_arg C3
      >{ignorable_leading_space: }
      >{normal_text:ifset}
      >{ignorable_space_after:\\n}
  {empty_line:\\n}
  >SOURCEMARKS
  >ignored_conditional_block<1><p:1>
   >*normal_command@ifset C5 l8
    >*arguments_line C1
     >*line_arg C3
      >{ignorable_leading_space: }
      >{normal_text:b}
      >{ignorable_space_after:\\n}
    >{raw:@ifset @value{xval}\\n}
    >{raw:INTERNALXV\\n}
    >{raw:@end ifset\\n}
    >*normal_command@end C1 l12
    >|text_arg:{ifset}
     >*line_arg C3
      >{ignorable_leading_space: }
      >{normal_text:ifset}
      >{ignorable_space_after:\\n}
';


$result_texis{'value_on_ifset'} = '@set xval x
@set x 1

XVAL SET

';


$result_texts{'value_on_ifset'} = '
XVAL SET

';

$result_errors{'value_on_ifset'} = '';

$result_nodes_list{'value_on_ifset'} = '';

$result_sections_list{'value_on_ifset'} = '';

$result_sectioning_root{'value_on_ifset'} = '';

$result_headings_list{'value_on_ifset'} = '';

1;
