use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'additional_space_in_end_conditional'} = '*document_root C1
 *before_node_section C1
  *preamble C1
   {normal_text:}
   >SOURCEMARKS
   >ignored_conditional_block<1>
    >*normal_command@ifnothtml C3 l1
     >*arguments_line C1
      >*argument C1
       >{ignorable_leading_space:\\n}
     >{raw:not html\\n}
     >*normal_command@end C1 l3
     >|text_arg:{ifnothtml}
      >*argument C3
       >{ignorable_leading_space:  }
       >{normal_text:ifnothtml}
       >{ignorable_leading_space:\\n}
';


$result_texis{'additional_space_in_end_conditional'} = '';


$result_texts{'additional_space_in_end_conditional'} = '';

$result_errors{'additional_space_in_end_conditional'} = '';

$result_nodes_list{'additional_space_in_end_conditional'} = '';

$result_sections_list{'additional_space_in_end_conditional'} = '';

$result_sectioning_root{'additional_space_in_end_conditional'} = '';

$result_headings_list{'additional_space_in_end_conditional'} = '';

1;
