use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'macro_replaced_by_definfoenclose'} = '*document_root C1
 *before_node_section C2
  *preamble C4
   *normal_command@macro C3 l1
   |formal_args:A{arg}
   |macro_name:{phoo}
    *arguments_line C2
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:phoo}
      {ignorable_space_after: }
     *line_following_arg C4
      {ignorable_delimiter:{}
      {raw:arg}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:||\\arg\\||\\n}
    *normal_command@end C1 l3
    |text_arg:{macro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@definfoenclose C1 l5
   |misc_args:A{phoo|;|:}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:phoo,;,:}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C2
   *definfoenclose_command@phoo C1 l7
   |infoenclose_begin:{;}
   |infoenclose_end:{:}
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:aa}
     {ignorable_delimiter:}}
   {normal_text:\\n}
';


$result_texis{'macro_replaced_by_definfoenclose'} = '@macro phoo {arg}
||\\arg\\||
@end macro

@definfoenclose phoo,;,:

@phoo{aa}
';


$result_texts{'macro_replaced_by_definfoenclose'} = '

aa
';

$result_errors{'macro_replaced_by_definfoenclose'} = '* W l5|@definfoenclose is obsolete
 warning: @definfoenclose is obsolete

';

$result_nodes_list{'macro_replaced_by_definfoenclose'} = '';

$result_sections_list{'macro_replaced_by_definfoenclose'} = '';

$result_sectioning_root{'macro_replaced_by_definfoenclose'} = '';

$result_headings_list{'macro_replaced_by_definfoenclose'} = '';


$result_converted{'plaintext'}->{'macro_replaced_by_definfoenclose'} = ';aa:
';

1;
