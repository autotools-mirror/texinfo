use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'text_on_conditional_line_expanded'} = '*document_root C1
 *before_node_section C2
  *preamble C1
   {normal_text:}
   >SOURCEMARKS
   >expanded_conditional_command<start;1>
    >*normal_command@ifnothtml C1 l1
     >*arguments_line C1
      >*argument C3
       >{ignorable_leading_space: }
       >{normal_text:text following ifnothtml,}
       >{ignorable_leading_space:\\n}
  *paragraph C1
   {normal_text:a\\n}
   >SOURCEMARKS
   >expanded_conditional_command<end;1><p:2>
    >*normal_command@end C1 l3
    >|text_arg:{ifnothtml}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:ifnothtml}
      >{ignorable_leading_space:\\n}
';


$result_texis{'text_on_conditional_line_expanded'} = 'a
';


$result_texts{'text_on_conditional_line_expanded'} = 'a
';

$result_errors{'text_on_conditional_line_expanded'} = '* W l1|unexpected argument on @ifnothtml line: text following ifnothtml,
 warning: unexpected argument on @ifnothtml line: text following ifnothtml,

';

$result_nodes_list{'text_on_conditional_line_expanded'} = '';

$result_sections_list{'text_on_conditional_line_expanded'} = '';

$result_sectioning_root{'text_on_conditional_line_expanded'} = '';

$result_headings_list{'text_on_conditional_line_expanded'} = '';

1;
