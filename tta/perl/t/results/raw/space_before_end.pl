use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'space_before_end'} = '*document_root C1
 *before_node_section C4
  *preamble C2
   *normal_command@tex C3 l1
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *rawpreformatted C2
     {normal_text:in tex\\n}
     {normal_text:    }
    *normal_command@end C1 l3
    |text_arg:{tex}
     *argument C3
      {ignorable_leading_space:  }
      {normal_text:tex}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *normal_command@verbatim C4 l5
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   {raw:in verbatim\\n}
   {raw:    }
   *normal_command@end C1 l7
   |text_arg:{verbatim}
    *argument C3
     {ignorable_leading_space:  }
     {normal_text:verbatim}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@html C4 l9
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *elided_rawpreformatted C1
    {raw:in html\\n}
   {normal_text:   }
   *normal_command@end C1 l11
   |text_arg:{html}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:html}
     {ignorable_leading_space:\\n}
';


$result_texis{'space_before_end'} = '@tex
in tex
    @end  tex

@verbatim
in verbatim
    @end  verbatim

@html
in html
   @end html
';


$result_texts{'space_before_end'} = 'in tex
    
in verbatim
    
';

$result_errors{'space_before_end'} = '* W l7|@end verbatim should only appear at the beginning of a line
 warning: @end verbatim should only appear at the beginning of a line

';

$result_nodes_list{'space_before_end'} = '';

$result_sections_list{'space_before_end'} = '';

$result_sectioning_root{'space_before_end'} = '';

$result_headings_list{'space_before_end'} = '';


$result_converted{'plaintext'}->{'space_before_end'} = 'in verbatim
    

';


$result_converted{'xml'}->{'space_before_end'} = '<tex endspaces="  ">
in tex
    </tex>

<verbatim xml:space="preserve" endspaces="  ">
in verbatim
    </verbatim>

<html endspaces=" ">
in html
   </html>
';

1;
