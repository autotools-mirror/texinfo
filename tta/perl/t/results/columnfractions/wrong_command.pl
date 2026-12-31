use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'wrong_command'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@multitable C2 l1
  |max_columns:{0}
   *arguments_line C1
    *argument C2
     {ignorable_leading_space: }
     *normal_command@columnfractions C1 l1
      *argument C3
       {ignorable_leading_space: }
       *normal_command@b C1 l1
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:3.4}
         {ignorable_delimiter:}}
       {ignorable_leading_space: \\n}
   *normal_command@end C1 l2
   |text_arg:{multitable}
    *argument C2
     {ignorable_leading_space: }
     {normal_text:multitable}
';


$result_texis{'wrong_command'} = '@multitable @columnfractions @b{3.4} 
@end multitable';


$result_texts{'wrong_command'} = '';

$result_errors{'wrong_command'} = '* W l1|@b should not appear in @columnfractions
 warning: @b should not appear in @columnfractions

* E l1|superfluous argument to @columnfractions
 superfluous argument to @columnfractions

';

$result_nodes_list{'wrong_command'} = '';

$result_sections_list{'wrong_command'} = '';

$result_sectioning_root{'wrong_command'} = '';

$result_headings_list{'wrong_command'} = '';


$result_converted{'html_text'}->{'wrong_command'} = '';


$result_converted{'xml'}->{'wrong_command'} = '<multitable endspaces=" "><columnfractions line=" @b{3.4} "></columnfractions>
</multitable>';


$result_converted{'latex_text'}->{'wrong_command'} = '\\begin{document}
\\begin{tabular}{}%
\\end{tabular}%
';

1;
