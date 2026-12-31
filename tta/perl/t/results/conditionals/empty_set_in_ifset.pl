use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'empty_set_in_ifset'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@set C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:a}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >expanded_conditional_command<start;1><p:1>
    >*normal_command@ifset C1 l3
     >*arguments_line C1
      >*line_arg C3
       >{ignorable_leading_space: }
       >{normal_text:a}
       >{ignorable_space_after:\\n}
  *paragraph C1
   {normal_text:a is set to:||.\\n}
   >SOURCEMARKS
   >value_expansion<start;1><p:13>{}
    >*normal_command@value C1
     >*brace_arg C3
      >{ignorable_delimiter:{}
      >{normal_text:a}
      >{ignorable_delimiter:}}
   >value_expansion<end;1><p:13>
   >expanded_conditional_command<end;1><p:16>
    >*normal_command@end C1 l5
    >|text_arg:{ifset}
     >*line_arg C2
      >{ignorable_leading_space: }
      >{normal_text:ifset}
';


$result_texis{'empty_set_in_ifset'} = '@set a

a is set to:||.
';


$result_texts{'empty_set_in_ifset'} = '
a is set to:||.
';

$result_errors{'empty_set_in_ifset'} = '';

$result_nodes_list{'empty_set_in_ifset'} = '';

$result_sections_list{'empty_set_in_ifset'} = '';

$result_sectioning_root{'empty_set_in_ifset'} = '';

$result_headings_list{'empty_set_in_ifset'} = '';

1;
