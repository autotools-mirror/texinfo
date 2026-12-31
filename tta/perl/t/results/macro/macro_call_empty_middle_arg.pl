use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_call_empty_middle_arg'} = '*document_root C1
 *before_node_section C6
  *preamble C2
   *normal_command@macro C5 l1
   |formal_args:A{aa|bb|cc}
   |macro_name:{threea}
    *arguments_line C4
     *argument C3
      {ignorable_leading_space: }
      {raw:threea}
      {ignorable_leading_space: }
     *argument C2
      {ignorable_delimiter:{}
      {raw:aa}
     *argument C3
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:bb}
     *argument C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:cc}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:first \\aa\\,\\n}
    {raw:second \\bb\\,\\n}
    {raw:third \\cc\\,\\n}
    *normal_command@end C1 l5
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C3
   {normal_text:first j,\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@threea C3
     >*argument C2
      >{ignorable_delimiter:{}
      >{raw:j}
     >*argument C3
      >{ignorable_delimiter:,}
      >{ignorable_leading_space: }
      >{raw:k}
     >*argument C4
      >{ignorable_delimiter:,}
      >{ignorable_leading_space: }
      >{raw:l}
      >{ignorable_delimiter:}}
   {normal_text:second k,\\n}
   {normal_text:third l,\\n}
   >SOURCEMARKS
   >macro_expansion<end;1><p:8>
  {empty_line:\\n}
  *paragraph C3
   {normal_text:first m,\\n}
   >SOURCEMARKS
   >macro_expansion<start;2>
    >*macro_call@threea C3
     >*argument C2
      >{ignorable_delimiter:{}
      >{raw:m}
     >*argument C2
      >{ignorable_delimiter:,}
      >{ignorable_leading_space: }
     >*argument C4
      >{ignorable_delimiter:,}
      >{ignorable_leading_space: }
      >{raw:n}
      >{ignorable_delimiter:}}
   {normal_text:second ,\\n}
   {normal_text:third n,\\n}
   >SOURCEMARKS
   >macro_expansion<end;2><p:8>
  {empty_line:\\n}
  *paragraph C3
   {normal_text:first o,\\n}
   >SOURCEMARKS
   >macro_expansion<start;3>
    >*macro_call@threea C3
     >*argument C2
      >{ignorable_delimiter:{}
      >{raw:o}
     >*argument C1
      >{ignorable_delimiter:,}
     >*argument C3
      >{ignorable_delimiter:,}
      >{raw:p}
      >{ignorable_delimiter:}}
   {normal_text:second ,\\n}
   {normal_text:third p,\\n}
   >SOURCEMARKS
   >macro_expansion<end;3><p:8>
';


$result_texis{'macro_call_empty_middle_arg'} = '@macro threea {aa, bb, cc}
first \\aa\\,
second \\bb\\,
third \\cc\\,
@end macro

first j,
second k,
third l,

first m,
second ,
third n,

first o,
second ,
third p,
';


$result_texts{'macro_call_empty_middle_arg'} = '
first j,
second k,
third l,

first m,
second ,
third n,

first o,
second ,
third p,
';

$result_errors{'macro_call_empty_middle_arg'} = '';

$result_nodes_list{'macro_call_empty_middle_arg'} = '';

$result_sections_list{'macro_call_empty_middle_arg'} = '';

$result_sectioning_root{'macro_call_empty_middle_arg'} = '';

$result_headings_list{'macro_call_empty_middle_arg'} = '';

1;
