use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'value_after_brace_command'} = '*document_root C1
 *before_node_section C2
  *preamble C3
   *normal_command@set C2
    *line_following_arg C2
     {ignorable_leading_space: }
     {raw:bracedletter}
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:{a}}
     {ignorable_space_after:\\n}
   *normal_command@set C2
    *line_following_arg C2
     {ignorable_leading_space: }
     {raw:unknowncmd}
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:@unknown}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C12
   *normal_command@ringaccent C2 l4
   >SOURCEMARKS
   >value_expansion<end;1>
    {space_after_cmd_before_arg: }
    >SOURCEMARKS
    >value_expansion<start;1><p:1>{{a}}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:bracedletter}
       >{ignorable_delimiter:}}
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:a}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@ringaccent C1 l5
   >SOURCEMARKS
   >value_expansion<end;2>
    {space_after_cmd_before_arg: }
    >SOURCEMARKS
    >value_expansion<start;2><p:1>{@unknown}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:unknowncmd}
       >{ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@^ C2 l6
   >SOURCEMARKS
   >value_expansion<end;3>
    {space_after_cmd_before_arg: }
    >SOURCEMARKS
    >value_expansion<start;3><p:1>{{a}}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:bracedletter}
       >{ignorable_delimiter:}}
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:a}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@^ C1 l7
   >SOURCEMARKS
   >value_expansion<end;4>
    {space_after_cmd_before_arg: }
    >SOURCEMARKS
    >value_expansion<start;4><p:1>{@unknown}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:unknowncmd}
       >{ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@code C2 l8
   >SOURCEMARKS
   >value_expansion<end;5>
    {space_after_cmd_before_arg: }
    >SOURCEMARKS
    >value_expansion<start;5><p:1>{{a}}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:bracedletter}
       >{ignorable_delimiter:}}
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:a}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@code C1 l9
   >SOURCEMARKS
   >value_expansion<end;6>
    {space_after_cmd_before_arg: }
    >SOURCEMARKS
    >value_expansion<start;6><p:1>{@unknown}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:unknowncmd}
       >{ignorable_delimiter:}}
   {normal_text:\\n}
';


$result_texis{'value_after_brace_command'} = '@set bracedletter {a}
@set unknowncmd @unknown

@ringaccent {a}
@ringaccent 
@^ {a}
@^ 
@code {a}
@code 
';


$result_texts{'value_after_brace_command'} = '
a*
*
a^
^
a

';

$result_errors{'value_after_brace_command'} = '* E l5|@ringaccent expected braces
 @ringaccent expected braces

* E l5|unknown command `unknown\'
 unknown command `unknown\'

* E l7|@^ expected braces
 @^ expected braces

* E l7|unknown command `unknown\'
 unknown command `unknown\'

* E l9|@code expected braces
 @code expected braces

* E l9|unknown command `unknown\'
 unknown command `unknown\'

';

$result_nodes_list{'value_after_brace_command'} = '';

$result_sections_list{'value_after_brace_command'} = '';

$result_sectioning_root{'value_after_brace_command'} = '';

$result_headings_list{'value_after_brace_command'} = '';

1;
