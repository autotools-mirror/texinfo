use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'plaintext_ifinfo_ifnotplaintext'} = '*document_root C1
 *before_node_section C1
  *preamble C1
   {normal_text:}
   >SOURCEMARKS
   >expanded_conditional_command<start;1>
    >*normal_command@ifinfo C1 l1
     >*arguments_line C1
      >*argument C1
       >{ignorable_leading_space:\\n}
   >ignored_conditional_block<1>
    >*normal_command@ifnotplaintext C3 l2
     >*arguments_line C1
      >*argument C1
       >{ignorable_leading_space:\\n}
     >{raw:This will be in Info, but not plain text.\\n}
     >*normal_command@end C1 l4
     >|text_arg:{ifnotplaintext}
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:ifnotplaintext}
       >{ignorable_leading_space:\\n}
   >expanded_conditional_command<end;1>
    >*normal_command@end C1 l5
    >|text_arg:{ifinfo}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:ifinfo}
      >{ignorable_leading_space:\\n}
';


$result_texis{'plaintext_ifinfo_ifnotplaintext'} = '';


$result_texts{'plaintext_ifinfo_ifnotplaintext'} = '';

$result_errors{'plaintext_ifinfo_ifnotplaintext'} = '';

$result_nodes_list{'plaintext_ifinfo_ifnotplaintext'} = '';

$result_sections_list{'plaintext_ifinfo_ifnotplaintext'} = '';

$result_sectioning_root{'plaintext_ifinfo_ifnotplaintext'} = '';

$result_headings_list{'plaintext_ifinfo_ifnotplaintext'} = '';

1;
