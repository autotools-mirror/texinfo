use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'consecutive_conditionals'} = '*document_root C1
 *before_node_section C1
  *preamble C4
   {normal_text:}
   >SOURCEMARKS
   >ignored_conditional_block<1>
    >*normal_command@ifinfo C3 l1
     >*arguments_line C1
      >*argument C1
       >{ignorable_leading_space:\\n}
     >{raw:in ifinfo\\n}
     >*normal_command@end C1 l3
     >|text_arg:{ifinfo}
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:ifinfo}
       >{ignorable_leading_space:\\n}
   >ignored_conditional_block<2>
    >*normal_command@iftex C3 l4
     >*arguments_line C1
      >*argument C1
       >{ignorable_leading_space:\\n}
     >{raw:in iftex\\n}
     >*normal_command@end C1 l6
     >|text_arg:{iftex}
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:iftex}
       >{ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@set C1
    *argument C3
     {ignorable_leading_space: }
     {raw:b}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >ignored_conditional_block<3><p:1>
    >*normal_command@ifclear C3 l10
     >*arguments_line C1
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:b}
       >{ignorable_leading_space:\\n}
     >{raw:in ifclear\\n}
     >*normal_command@end C1 l12
     >|text_arg:{ifclear}
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:ifclear}
       >{ignorable_leading_space:\\n}
   >ignored_conditional_block<4><p:1>
    >*normal_command@ifset C3 l13
     >*arguments_line C1
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:a}
       >{ignorable_leading_space:\\n}
     >{raw:in ifset\\n}
     >*normal_command@end C1 l15
     >|text_arg:{ifset}
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:ifset}
       >{ignorable_leading_space:\\n}
';


$result_texis{'consecutive_conditionals'} = '
@set b

';


$result_texts{'consecutive_conditionals'} = '

';

$result_errors{'consecutive_conditionals'} = '';

$result_nodes_list{'consecutive_conditionals'} = '';

$result_sections_list{'consecutive_conditionals'} = '';

$result_sectioning_root{'consecutive_conditionals'} = '';

$result_headings_list{'consecutive_conditionals'} = '';

1;
