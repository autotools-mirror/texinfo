use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'bad_ifclear_argument'} = '*document_root C1
 *before_node_section C2
  *before_beginning C1
  >SOURCEMARKS
  >ignored_conditional_block<1>
   >*normal_command@ifclear C3 l2
    >*arguments_line C1
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:#something}
      >{ignorable_leading_space:\\n}
    >{raw:R#something\\n}
    >*normal_command@end C1 l4
    >|text_arg:{ifclear}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:ifclear}
      >{ignorable_leading_space:\\n}
   {empty_line:\\n}
  *preamble
';


$result_texis{'bad_ifclear_argument'} = '
';


$result_texts{'bad_ifclear_argument'} = '';

$result_errors{'bad_ifclear_argument'} = '* E l2|bad name for @ifclear
 bad name for @ifclear

';

$result_nodes_list{'bad_ifclear_argument'} = '';

$result_sections_list{'bad_ifclear_argument'} = '';

$result_sectioning_root{'bad_ifclear_argument'} = '';

$result_headings_list{'bad_ifclear_argument'} = '';

1;
