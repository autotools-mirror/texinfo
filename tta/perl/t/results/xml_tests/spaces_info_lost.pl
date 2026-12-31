use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'spaces_info_lost'} = '*document_root C1
 *before_node_section C4
  *preamble
  *normal_command@display C3 l1
   *arguments_line C1
    *argument C3
     {ignorable_leading_space:  }
     {normal_text:text on display line}
     {ignorable_leading_space: \\n}
   *preformatted C1
    {normal_text:in bad display\\n}
   *normal_command@end C1 l3
   |text_arg:{display}
    *argument C3
     {ignorable_leading_space:  }
     {normal_text:display}
     {ignorable_leading_space: \\n}
  {empty_line:\\n}
  *normal_command@verbatim C3 l5
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:  \\n}
   {raw:in verbatim @g \\n}
   *normal_command@end C1 l7
   |text_arg:{verbatim}
    *argument C3
     {ignorable_leading_space:  }
     {normal_text:verbatim}
     {ignorable_leading_space: \\n}
';


$result_texis{'spaces_info_lost'} = '@display  text on display line 
in bad display
@end  display 

@verbatim  
in verbatim @g 
@end  verbatim 
';


$result_texts{'spaces_info_lost'} = 'in bad display

in verbatim @g 
';

$result_errors{'spaces_info_lost'} = '* W l1|unexpected argument on @display line: text on display line
 warning: unexpected argument on @display line: text on display line

';

$result_nodes_list{'spaces_info_lost'} = '';

$result_sections_list{'spaces_info_lost'} = '';

$result_sectioning_root{'spaces_info_lost'} = '';

$result_headings_list{'spaces_info_lost'} = '';


$result_converted{'xml'}->{'spaces_info_lost'} = '<display endspaces="  "> 
<pre xml:space="preserve">in bad display
</pre></display> 

<verbatim xml:space="preserve" endspaces="  ">  
in verbatim @g 
</verbatim> 
';

1;
