use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'documentlanguagevariant_arguments'} = '*document_root C1
 *before_node_section C1
  *preamble C7
   *normal_command@documentlanguagevariant C1 l1
   |global_command_number:{1}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:arg}
     {ignorable_leading_space:\\n}
   *normal_command@documentlanguagevariant C2 l2
   |global_command_number:{2}
    *argument C2
     {ignorable_leading_space: }
     {normal_text:one}
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:two}
     {ignorable_leading_space:\\n}
   *normal_command@documentlanguagevariant C2 l3
   |global_command_number:{3}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:before comma}
     {ignorable_leading_space: }
    *argument C2
     {ignorable_delimiter:,}
     {ignorable_leading_space:\\n}
   *normal_command@documentlanguagevariant C1 l4
   |global_command_number:{4}
    *argument C1
     {ignorable_leading_space:    \\n}
   *normal_command@documentlanguagevariant C5 l5
   |global_command_number:{5}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:first}
     {ignorable_leading_space: }
    *argument C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:second}
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:third}
     {ignorable_leading_space: }
    *argument C2
     {ignorable_delimiter:,}
     {normal_text:fourth}
    *argument C2
     {ignorable_delimiter:,}
     {ignorable_leading_space:   \\n}
   *normal_command@documentlanguagevariant C1 l6
   |global_command_number:{6}
    *argument C1
     {ignorable_leading_space:\\n}
   *normal_command@documentlanguagevariant C2 l7
   |global_command_number:{7}
    *argument C1
     {ignorable_leading_space:   }
    *argument C2
     {ignorable_delimiter:,}
     {ignorable_leading_space:  \\n}
';


$result_texis{'documentlanguagevariant_arguments'} = '@documentlanguagevariant arg
@documentlanguagevariant one, two
@documentlanguagevariant before comma ,
@documentlanguagevariant    
@documentlanguagevariant first , second, third ,fourth,   
@documentlanguagevariant
@documentlanguagevariant   ,  
';


$result_texts{'documentlanguagevariant_arguments'} = '';

$result_errors{'documentlanguagevariant_arguments'} = '* W l1|unknown language variant: `arg\'
 warning: unknown language variant: `arg\'

* W l2|unknown language variant: `one\'
 warning: unknown language variant: `one\'

* W l2|unknown language variant: `two\'
 warning: unknown language variant: `two\'

* W l3|bad number 1 argument to @documentlanguagevariant
 warning: bad number 1 argument to @documentlanguagevariant

* W l5|unknown language variant: `first\'
 warning: unknown language variant: `first\'

* W l5|unknown language variant: `second\'
 warning: unknown language variant: `second\'

* W l5|unknown language variant: `third\'
 warning: unknown language variant: `third\'

* W l5|unknown language variant: `fourth\'
 warning: unknown language variant: `fourth\'

';

$result_nodes_list{'documentlanguagevariant_arguments'} = '';

$result_sections_list{'documentlanguagevariant_arguments'} = '';

$result_sectioning_root{'documentlanguagevariant_arguments'} = '';

$result_headings_list{'documentlanguagevariant_arguments'} = '';

1;
