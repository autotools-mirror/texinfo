use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'recursive_linemacro_in_body'} = '*document_root C1
 *before_node_section C1
  *preamble C3
   *normal_command@linemacro C3 l1
   |formal_args:A{arg|other}
   |macro_name:{anorecurse}
    *arguments_line C3
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:anorecurse}
      {ignorable_space_after: }
     *line_following_arg C2
      {ignorable_delimiter:{}
      {raw:arg}
     *line_following_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:other}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:@anorecurse {\\arg\\} d \\other\\\\n}
    *normal_command@end C1 l3
    |text_arg:{linemacro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:linemacro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >linemacro_expansion<start;1>
    >*linemacro_call@anorecurse C2
     >*line_following_arg C4
      >{ignorable_leading_space: }
      >{ignorable_delimiter:{}
      >{raw:aa}
      >{ignorable_delimiter:}}
     >*line_following_arg C2
      >{ignorable_leading_space: }
      >{raw:b c}
   >linemacro_expansion<2>
    >*linemacro_call@anorecurse C2
     >*line_following_arg C4
      >{ignorable_leading_space: }
      >{ignorable_delimiter:{}
      >{raw:aa}
      >{ignorable_delimiter:}}
     >*line_following_arg C2
      >{ignorable_leading_space: }
      >{raw:d b c}
      >>SOURCEMARKS
      >>linemacro_expansion<end;1><p:5>
';


$result_texis{'recursive_linemacro_in_body'} = '@linemacro anorecurse {arg, other}
@anorecurse {\\arg\\} d \\other\\
@end linemacro


';


$result_texts{'recursive_linemacro_in_body'} = '

';

$result_errors{'recursive_linemacro_in_body'} = '* E l5:@anorecurse|recursive call of macro anorecurse is not allowed; use @rmacro if needed
 recursive call of macro anorecurse is not allowed; use @rmacro if needed (possibly involving @anorecurse)

';

$result_nodes_list{'recursive_linemacro_in_body'} = '';

$result_sections_list{'recursive_linemacro_in_body'} = '';

$result_sectioning_root{'recursive_linemacro_in_body'} = '';

$result_headings_list{'recursive_linemacro_in_body'} = '';

1;
