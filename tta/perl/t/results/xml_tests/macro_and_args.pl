use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_and_args'} = '*document_root C1
 *before_node_section C1
  *preamble C3
   *normal_command@macro C2 l1
   |formal_args:A{aaa|2b-bb}
   |macro_name:{good}
    *arguments_line C3
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:good}
      {ignorable_space_after: }
     *line_following_arg C3
      {ignorable_delimiter:{}
      {ignorable_leading_space: }
      {raw:aaa}
     *line_following_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:2b-bb}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    *normal_command@end C1 l2
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@macro C2 l4
   |macro_name:{bad}
    *arguments_line C4
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:bad}
      {ignorable_space_after: }
     *line_following_arg C3
      {ignorable_delimiter:{}
      {ignorable_leading_space: }
      {raw:ggg"@@^_ ff}
     *line_following_arg C3
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:nnn_b}
     *line_following_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:ccc v}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    *normal_command@end C1 l5
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
';


$result_texis{'macro_and_args'} = '@macro good { aaa, 2b-bb}
@end macro

@macro bad { ggg"@@^_ ff, nnn_b, ccc v}
@end macro
';


$result_texts{'macro_and_args'} = '
';

$result_errors{'macro_and_args'} = '* E l4|bad or empty @macro formal argument: ggg"@@^_ ff
 bad or empty @macro formal argument: ggg"@@^_ ff

* E l4|bad or empty @macro formal argument: ccc v
 bad or empty @macro formal argument: ccc v

';

$result_nodes_list{'macro_and_args'} = '';

$result_sections_list{'macro_and_args'} = '';

$result_sectioning_root{'macro_and_args'} = '';

$result_headings_list{'macro_and_args'} = '';


$result_converted{'xml'}->{'macro_and_args'} = '<macro name="good" line=" good { aaa, 2b-bb}" endspaces=" "><formalarg>aaa</formalarg><formalarg>2b-bb</formalarg> 
</macro>

<macro name="bad" line=" bad { ggg&quot;@@^_ ff, nnn_b, ccc v}" endspaces=" "> 
</macro>
';

1;
