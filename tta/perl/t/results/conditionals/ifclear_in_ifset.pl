use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'ifclear_in_ifset'} = '*document_root C1
 *before_node_section C2
  *before_beginning C1
  >SOURCEMARKS
  >ignored_conditional_block<1>
   >*normal_command@ifset C4 l2
    >*arguments_line C1
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:a}
      >{ignorable_space_after:\\n}
    >{raw:@ifclear ok  - ok, ignored\\n}
    >{raw:@end junky   - ok, ignored\\n}
    >*normal_command@end C1 l5
    >|text_arg:{ifset}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:ifset}
      >{ignorable_space_after:\\n}
   {empty_line:\\n}
  *preamble C1
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:WRONG - missing @end ifset.}
     {ignorable_space_after:\\n}
';


$result_texis{'ifclear_in_ifset'} = '
@c WRONG - missing @end ifset.
';


$result_texts{'ifclear_in_ifset'} = '';

$result_errors{'ifclear_in_ifset'} = '';

$result_nodes_list{'ifclear_in_ifset'} = '';

$result_sections_list{'ifclear_in_ifset'} = '';

$result_sectioning_root{'ifclear_in_ifset'} = '';

$result_headings_list{'ifclear_in_ifset'} = '';

1;
