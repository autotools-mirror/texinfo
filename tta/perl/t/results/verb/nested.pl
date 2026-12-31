use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'nested'} = '*document_root C1
 *before_node_section C2
  *preamble
  *paragraph C1
   *normal_command@b C1 l1
    *brace_arg C5
     {ignorable_delimiter:{}
     {normal_text:in b }
     *normal_command@verb C1 l1
      *brace_arg C5
       {ignorable_delimiter:{}
       {ignorable_delimiter:/}
       {raw: in verb { } }
       {ignorable_delimiter:/}
       {ignorable_delimiter:}}
     {normal_text: in b end}
     {ignorable_delimiter:}}
';


$result_texis{'nested'} = '@b{in b @verb{/ in verb { } /} in b end}';


$result_texts{'nested'} = 'in b  in verb { }  in b end';

$result_errors{'nested'} = '';

$result_nodes_list{'nested'} = '';

$result_sections_list{'nested'} = '';

$result_sectioning_root{'nested'} = '';

$result_headings_list{'nested'} = '';

1;
