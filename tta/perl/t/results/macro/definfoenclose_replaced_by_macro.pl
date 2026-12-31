use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'definfoenclose_replaced_by_macro'} = '*document_root C1
 *before_node_section C2
  *preamble C4
   *normal_command@definfoenclose C1 l1
   |misc_args:A{phoo|;|:}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:phoo,;,:}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 l3
   |formal_args:A{arg}
   |macro_name:{phoo}
    *arguments_line C2
     *argument C3
      {ignorable_leading_space: }
      {raw:phoo}
      {ignorable_leading_space: }
     *argument C4
      {ignorable_delimiter:{}
      {raw:arg}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:||\\arg\\||\\n}
    *normal_command@end C1 l5
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:||aa||\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*macro_call@phoo C1
     >*argument C3
      >{ignorable_delimiter:{}
      >{raw:aa}
      >{ignorable_delimiter:}}
   >macro_expansion<end;1><p:6>
';


$result_texis{'definfoenclose_replaced_by_macro'} = '@definfoenclose phoo,;,:

@macro phoo {arg}
||\\arg\\||
@end macro

||aa||
';


$result_texts{'definfoenclose_replaced_by_macro'} = '

||aa||
';

$result_errors{'definfoenclose_replaced_by_macro'} = '* W l1|@definfoenclose is obsolete
 warning: @definfoenclose is obsolete

';

$result_nodes_list{'definfoenclose_replaced_by_macro'} = '';

$result_sections_list{'definfoenclose_replaced_by_macro'} = '';

$result_sectioning_root{'definfoenclose_replaced_by_macro'} = '';

$result_headings_list{'definfoenclose_replaced_by_macro'} = '';


$result_converted{'plaintext'}->{'definfoenclose_replaced_by_macro'} = '||aa||
';

1;
