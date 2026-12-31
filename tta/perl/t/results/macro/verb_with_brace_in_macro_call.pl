use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'verb_with_brace_in_macro_call'} = '*document_root C1
 *before_node_section C3
  *before_beginning C1
   {empty_line:\\n}
  *preamble C2
   *normal_command@macro C3 l2
   |formal_args:A{a|b|c}
   |macro_name:{mycommand}
    *arguments_line C4
     *argument C3
      {ignorable_leading_space: }
      {raw:mycommand}
      {ignorable_leading_space: }
     *argument C2
      {ignorable_delimiter:{}
      {raw:a}
     *argument C3
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:b}
     *argument C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:c}
      {ignorable_delimiter:}}
      {ignorable_leading_space:\\n}
    {raw:\\a\\|\\b\\|\\c\\\\n}
    *normal_command@end C1 l4
    |text_arg:{macro}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >macro_expansion<start;1><p:1>
    >*macro_call@mycommand C3
     >{space_after_cmd_before_arg: }
     >*argument C2
      >{ignorable_delimiter:{}
      >{raw:@verb{: in }}
     >*argument C4
      >{ignorable_delimiter:,}
      >{ignorable_leading_space: }
      >{raw:verb :}
      >{ignorable_delimiter:}}
  *paragraph C1
   *normal_command@verb C1 l6:@mycommand
    *argument C6
     {ignorable_delimiter:{}
     {ignorable_delimiter::}
     {raw: in }|verb :|}
     >SOURCEMARKS
     >macro_expansion<end;1><p:13>
     {raw:, other, last}\\n}
     {raw:\\n}
     {ignorable_delimiter::}
';


$result_texis{'verb_with_brace_in_macro_call'} = '
@macro mycommand {a, b, c}
\\a\\|\\b\\|\\c\\
@end macro

@verb{: in }|verb :|, other, last}

:';


$result_texts{'verb_with_brace_in_macro_call'} = '
 in }|verb :|, other, last}

';

$result_errors{'verb_with_brace_in_macro_call'} = '* E l6:@mycommand|@verb missing closing delimiter sequence: :}
 @verb missing closing delimiter sequence: :} (possibly involving @mycommand)

';

$result_nodes_list{'verb_with_brace_in_macro_call'} = '';

$result_sections_list{'verb_with_brace_in_macro_call'} = '';

$result_sectioning_root{'verb_with_brace_in_macro_call'} = '';

$result_headings_list{'verb_with_brace_in_macro_call'} = '';

1;
