use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'redefine_texinfo_macro'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{arg}
   |macro_name:{code}
    *arguments_line C2
     *argument C2
      {ignorable_leading_space: }
      {raw:code}
     *argument C4
      {ignorable_delimiter:{}
      {raw:arg}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:@emph{\\arg\\}\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >macro_expansion<start;1><p:1>
    >*macro_call@code C1
     >*argument C3
      >{ignorable_delimiter:{}
      >{raw:code}
      >{ignorable_delimiter:}}
  *paragraph C2
   *normal_command@emph C1 l5:@code
   >SOURCEMARKS
   >macro_expansion<end;1>
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:code}
     {ignorable_delimiter:}}
   {normal_text:\\n}
';


$result_texis{'redefine_texinfo_macro'} = '@macro code{arg}
@emph{\\arg\\}
@end macro

@emph{code}
';


$result_texts{'redefine_texinfo_macro'} = '
code
';

$result_errors{'redefine_texinfo_macro'} = '* W l1|redefining Texinfo language command: @code
 warning: redefining Texinfo language command: @code

';

$result_nodes_list{'redefine_texinfo_macro'} = '';

$result_sections_list{'redefine_texinfo_macro'} = '';

$result_sectioning_root{'redefine_texinfo_macro'} = '';

$result_headings_list{'redefine_texinfo_macro'} = '';

1;
