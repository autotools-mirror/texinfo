use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'plaintext_ifinfo'} = '*document_root C1
 *before_node_section C3
  *before_beginning C1
  >SOURCEMARKS
  >expanded_conditional_command<start;1>
   >*normal_command@ifinfo C1 l2
    >*arguments_line C1
     >*argument C1
      >{ignorable_leading_space:\\n}
   {empty_line:\\n}
  *preamble
  *paragraph C1
   {normal_text:this text will appear only in Info and plain text.\\n}
   >SOURCEMARKS
   >expanded_conditional_command<end;1><p:51>
    >*normal_command@end C1 l4
    >|text_arg:{ifinfo}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:ifinfo}
      >{ignorable_leading_space:\\n}
';


$result_texis{'plaintext_ifinfo'} = '
this text will appear only in Info and plain text.
';


$result_texts{'plaintext_ifinfo'} = 'this text will appear only in Info and plain text.
';

$result_errors{'plaintext_ifinfo'} = '';

$result_nodes_list{'plaintext_ifinfo'} = '';

$result_sections_list{'plaintext_ifinfo'} = '';

$result_sectioning_root{'plaintext_ifinfo'} = '';

$result_headings_list{'plaintext_ifinfo'} = '';

1;
