use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'protection_of_end_of_line_by_command'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@linemacro C3 l1
   |formal_args:A{one}
   |macro_name:{lm}
    *arguments_line C2
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:lm}
      {ignorable_space_after: }
     *line_following_arg C4
      {ignorable_delimiter:{}
      {raw:one}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:\\one\\bullet{}\\n}
    *normal_command@end C1 l3
    |text_arg:{linemacro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:linemacro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >linemacro_expansion<start;1><p:1>
    >*linemacro_call@lm C1
     >*line_following_arg C2
      >{ignorable_leading_space: }
      >{raw:@\\n}
  *paragraph C2
   *normal_command@\\n
   {normal_text:bullet\\n}
   >SOURCEMARKS
   >linemacro_expansion<end;1><p:6>
';


$result_texis{'protection_of_end_of_line_by_command'} = '@linemacro lm {one}
\\one\\bullet{}
@end linemacro

@
bullet
';


$result_texts{'protection_of_end_of_line_by_command'} = '
 bullet
';

$result_errors{'protection_of_end_of_line_by_command'} = '* E l6:@lm|misplaced {
 misplaced { (possibly involving @lm)

* E l6:@lm|misplaced }
 misplaced } (possibly involving @lm)

';

$result_nodes_list{'protection_of_end_of_line_by_command'} = '';

$result_sections_list{'protection_of_end_of_line_by_command'} = '';

$result_sectioning_root{'protection_of_end_of_line_by_command'} = '';

$result_headings_list{'protection_of_end_of_line_by_command'} = '';

1;
