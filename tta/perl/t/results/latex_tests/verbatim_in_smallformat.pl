use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'verbatim_in_smallformat'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@smallformat C3 l1
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *normal_command@verbatim C3 l2
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    {raw:... still verbatim, but in a smaller font ...\\n}
    *normal_command@end C1 l4
    |text_arg:{verbatim}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:verbatim}
      {ignorable_leading_space:\\n}
   *normal_command@end C1 l5
   |text_arg:{smallformat}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:smallformat}
     {ignorable_leading_space:\\n}
';


$result_texis{'verbatim_in_smallformat'} = '@smallformat
@verbatim
... still verbatim, but in a smaller font ...
@end verbatim
@end smallformat
';


$result_texts{'verbatim_in_smallformat'} = '... still verbatim, but in a smaller font ...
';

$result_errors{'verbatim_in_smallformat'} = '';

$result_nodes_list{'verbatim_in_smallformat'} = '';

$result_sections_list{'verbatim_in_smallformat'} = '';

$result_sectioning_root{'verbatim_in_smallformat'} = '';

$result_headings_list{'verbatim_in_smallformat'} = '';


$result_converted{'latex_text'}->{'verbatim_in_smallformat'} = '\\begin{document}
\\begin{verbatim}
... still verbatim, but in a smaller font ...
\\end{verbatim}
';

1;
