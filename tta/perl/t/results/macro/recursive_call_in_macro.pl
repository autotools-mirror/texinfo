use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'recursive_call_in_macro'} = '*document_root C1
 *before_node_section C1
  *preamble C3
   *normal_command@macro C3 l1
   |formal_args:A{arg}
   |macro_name:{anorecurse}
    *arguments_line C2
     *argument C2
      {ignorable_leading_space: }
      {raw:anorecurse}
     *argument C4
      {ignorable_delimiter:{}
      {raw:arg}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:@anorecurse{arg}\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@anorecurse C1
     >*argument C2
      >{ignorable_delimiter:{}
      >{ignorable_delimiter:}}
   >macro_expansion<2>
    >*macro_call@anorecurse C1
     >*argument C3
      >{ignorable_delimiter:{}
      >{raw:arg}
      >{ignorable_delimiter:}}
   >macro_expansion<end;1>
';


$result_texis{'recursive_call_in_macro'} = '@macro anorecurse{arg}
@anorecurse{arg}
@end macro


';


$result_texts{'recursive_call_in_macro'} = '

';

$result_errors{'recursive_call_in_macro'} = '* E l5:@anorecurse|recursive call of macro anorecurse is not allowed; use @rmacro if needed
 recursive call of macro anorecurse is not allowed; use @rmacro if needed (possibly involving @anorecurse)

';

$result_nodes_list{'recursive_call_in_macro'} = '';

$result_sections_list{'recursive_call_in_macro'} = '';

$result_sectioning_root{'recursive_call_in_macro'} = '';

$result_headings_list{'recursive_call_in_macro'} = '';

1;
