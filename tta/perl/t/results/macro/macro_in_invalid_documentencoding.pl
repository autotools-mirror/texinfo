use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_in_invalid_documentencoding'} = '*document_root C1
 *before_node_section C1
  *preamble C2
   *normal_command@macro C3 l1
   |formal_args:A{}
   |macro_name:{badmacro}
    *arguments_line C1
     *argument C3
      {ignorable_leading_space: }
      {raw:badmacro}
      {ignorable_leading_space:\\n}
    {raw:badm\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   *normal_command@documentencoding C1 l4
   |global_command_number:{1}
   |text_arg:{badm}
    *argument C3
     {ignorable_leading_space: }
     >SOURCEMARKS
     >macro_expansion<start;1><p:1>
      >*macro_call@badmacro C1
       >*argument C2
        >{ignorable_delimiter:{}
        >{ignorable_delimiter:}}
     {normal_text:badm}
     >SOURCEMARKS
     >macro_expansion<end;1><p:4>
     {ignorable_leading_space:\\n}
';


$result_texis{'macro_in_invalid_documentencoding'} = '@macro badmacro
badm
@end macro
@documentencoding badm
';


$result_texts{'macro_in_invalid_documentencoding'} = '';

$result_errors{'macro_in_invalid_documentencoding'} = '* W l4|encoding `badm\' is not a canonical texinfo encoding
 warning: encoding `badm\' is not a canonical texinfo encoding

* W l4|unhandled encoding name `badm\'
 warning: unhandled encoding name `badm\'

';

$result_nodes_list{'macro_in_invalid_documentencoding'} = '';

$result_sections_list{'macro_in_invalid_documentencoding'} = '';

$result_sectioning_root{'macro_in_invalid_documentencoding'} = '';

$result_headings_list{'macro_in_invalid_documentencoding'} = '';

1;
