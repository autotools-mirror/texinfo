use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'not_set'} = '*document_root C1
 *before_node_section C1
  *preamble C1
   {normal_text:}
   >SOURCEMARKS
   >ignored_conditional_block<1>
    >*normal_command@ifset C5 l1
     >*arguments_line C1
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:a}
       >{ignorable_leading_space:\\n}
     >{raw:\\n}
     >{raw:Flag a is set.\\n}
     >{raw:\\n}
     >*normal_command@end C1 l5
     >|text_arg:{ifset}
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:ifset}
       >{ignorable_leading_space:\\n}
';


$result_texis{'not_set'} = '';


$result_texts{'not_set'} = '';

$result_errors{'not_set'} = '';

$result_nodes_list{'not_set'} = '';

$result_sections_list{'not_set'} = '';

$result_sectioning_root{'not_set'} = '';

$result_headings_list{'not_set'} = '';

1;
