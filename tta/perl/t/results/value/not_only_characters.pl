use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'not_only_characters'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@set C2
    *line_following_arg C2
     {ignorable_leading_space: }
     {raw:-e_\'::;}
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:hh}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:Say hh.\\n}
   >SOURCEMARKS
   >value_expansion<start;1><p:4>{hh}
    >*normal_command@value C1
     >*brace_arg C3
      >{ignorable_delimiter:{}
      >{normal_text:-e_\'::;}
      >{ignorable_delimiter:}}
   >value_expansion<end;1><p:6>
';


$result_texis{'not_only_characters'} = '@set -e_\'::; hh

Say hh.
';


$result_texts{'not_only_characters'} = '
Say hh.
';

$result_errors{'not_only_characters'} = '';

$result_nodes_list{'not_only_characters'} = '';

$result_sections_list{'not_only_characters'} = '';

$result_sectioning_root{'not_only_characters'} = '';

$result_headings_list{'not_only_characters'} = '';

1;
