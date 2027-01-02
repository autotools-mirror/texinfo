use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'empty_deftypeop_name'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@deftypeop C2 l1
   *arguments_line C1 l1
   |def_command:{deftypeop}
   |original_def_cmdname:{deftypeop}
    *argument C7
     {ignorable_space: }
     *def_category C1
      *def_line_arg C2
       {normal_text:Command}
       *normal_command@code C1 l1
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:com}
         {ignorable_delimiter:}}
     {spaces: }
     *def_class C1
      *bracketed_arg C4 l1
       {ignorable_delimiter:{}
       {normal_text:Window}
       *normal_command@code C1 l1
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:int}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *def_line_arg C2
       {normal_text:expose}
       *normal_command@var C1 l1
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:exp}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l2
   |text_arg:{deftypeop}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypeop}
     {ignorable_space:\\n}
';


$result_texis{'empty_deftypeop_name'} = '@deftypeop Command@code{com} {Window@code{int}} expose@var{exp}
@end deftypeop
';


$result_texts{'empty_deftypeop_name'} = 'Commandcom on Windowint: exposeexp 
';

$result_errors{'empty_deftypeop_name'} = '* W l1|missing name for @deftypeop
 warning: missing name for @deftypeop

';

$result_nodes_list{'empty_deftypeop_name'} = '';

$result_sections_list{'empty_deftypeop_name'} = '';

$result_sectioning_root{'empty_deftypeop_name'} = '';

$result_headings_list{'empty_deftypeop_name'} = '';

1;
