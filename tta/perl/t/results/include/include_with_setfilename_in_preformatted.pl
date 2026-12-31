use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'include_with_setfilename_in_preformatted'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@example C4 l1
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted
   >SOURCEMARKS
   >include<start;1>
    >*normal_command@include C1 l2
    >|text_arg:{included_file_with_setfilename.texi}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:included_file_with_setfilename.texi}
      >{ignorable_leading_space:\\n}
   >setfilename<1>
    >*normal_command@setfilename C1 included_file_with_setfilename.texi:l1
    >|text_arg:{included_file.info}
     >*argument C3
      >{ignorable_leading_space: }
      >{normal_text:included_file.info}
      >{ignorable_leading_space:\\n}
   *preformatted C3
    {empty_line:\\n}
    {normal_text:In included file.\\n}
    >SOURCEMARKS
    >include<end;1><p:18>
    {normal_text:after include\\n}
   *normal_command@end C1 l4
   |text_arg:{example}
    *argument C2
     {ignorable_leading_space: }
     {normal_text:example}
';


$result_texis{'include_with_setfilename_in_preformatted'} = '@example

In included file.
after include
@end example';


$result_texts{'include_with_setfilename_in_preformatted'} = '
In included file.
after include
';

$result_errors{'include_with_setfilename_in_preformatted'} = '';

$result_nodes_list{'include_with_setfilename_in_preformatted'} = '';

$result_sections_list{'include_with_setfilename_in_preformatted'} = '';

$result_sectioning_root{'include_with_setfilename_in_preformatted'} = '';

$result_headings_list{'include_with_setfilename_in_preformatted'} = '';


$result_converted{'info'}->{'include_with_setfilename_in_preformatted'} = Encode::encode('utf-8', 'This is , produced from .


     In included file.
     after include

Tag Table:

End Tag Table


Local Variables:
coding: utf-8
End:
');

$result_converted_errors{'info'}->{'include_with_setfilename_in_preformatted'} = '* W |document without nodes
 warning: document without nodes

';

1;
