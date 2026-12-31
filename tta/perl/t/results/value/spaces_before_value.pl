use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'spaces_before_value'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@set C2
    *line_following_arg C2
     {ignorable_leading_space: }
     {raw:var}
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:val}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:val\\n}
   >SOURCEMARKS
   >value_expansion<start;1>{val}
    >*normal_command@value C2
     >{space_after_cmd_before_arg:  }
     >*brace_arg C3
      >{ignorable_delimiter:{}
      >{normal_text:var}
      >{ignorable_delimiter:}}
   >value_expansion<end;1><p:3>
';


$result_texis{'spaces_before_value'} = '@set var val

val
';


$result_texts{'spaces_before_value'} = '
val
';

$result_errors{'spaces_before_value'} = '';

$result_nodes_list{'spaces_before_value'} = '';

$result_sections_list{'spaces_before_value'} = '';

$result_sectioning_root{'spaces_before_value'} = '';

$result_headings_list{'spaces_before_value'} = '';

1;
