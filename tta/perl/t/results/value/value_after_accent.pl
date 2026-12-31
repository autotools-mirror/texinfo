use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'value_after_accent'} = '*document_root C1
 *before_node_section C2
  *preamble C1
   *normal_command@set C2
    *line_following_arg C2
     {ignorable_leading_space: }
     {raw:a_letter}
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:a}
     {ignorable_space_after:\\n}
  *paragraph C3
   *normal_command@ringaccent C2 l2
   >SOURCEMARKS
   >value_expansion<end;1>
    {space_after_cmd_before_arg: }
    >SOURCEMARKS
    >value_expansion<start;1><p:1>{a}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:a_letter}
       >{ignorable_delimiter:}}
    *following_arg C1
     {normal_text:a}
   {normal_text:\\n}
   *normal_command@~ C2 l3
   >SOURCEMARKS
   >value_expansion<end;2>
    {space_after_cmd_before_arg:}
    >SOURCEMARKS
    >value_expansion<start;2>{a}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:a_letter}
       >{ignorable_delimiter:}}
    *following_arg C1
     {normal_text:a}
';


$result_texis{'value_after_accent'} = '@set a_letter a
@ringaccent a
@~a';


$result_texts{'value_after_accent'} = 'a*
a~';

$result_errors{'value_after_accent'} = '';

$result_nodes_list{'value_after_accent'} = '';

$result_sections_list{'value_after_accent'} = '';

$result_sectioning_root{'value_after_accent'} = '';

$result_headings_list{'value_after_accent'} = '';

1;
