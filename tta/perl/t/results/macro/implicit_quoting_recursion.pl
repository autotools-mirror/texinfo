use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'implicit_quoting_recursion'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@rmacro C3 l1
   |formal_args:A{a|b}
   |macro_name:{cat}
    *arguments_line C3
     *line_following_arg C2
      {ignorable_leading_space: }
      {raw:cat}
     *line_following_arg C2
      {ignorable_delimiter:{}
      {raw:a}
     *line_following_arg C4
      {ignorable_delimiter:,}
      {raw:b}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:\\a\\\\b\\\\n}
    *normal_command@end C1 l3
    |text_arg:{rmacro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:rmacro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C1
   {normal_text:natopocotuototam\\n}
   >SOURCEMARKS
   >macro_expansion<start;1>
    >*rmacro_call@cat C2
     >*brace_arg C1
      >{raw:@cat{@cat{@cat{@cat{@cat{na, to}, po}, co}, tu}, oto}}
     >*brace_arg C1
      >{raw:tam}
   >macro_expansion<start;2>
    >*rmacro_call@cat C2
     >*brace_arg C1
      >{raw:@cat{@cat{@cat{@cat{na, to}, po}, co}, tu}}
     >*brace_arg C2
      >{ignorable_leading_space: }
      >{raw:oto}
   >macro_expansion<start;3>
    >*rmacro_call@cat C2
     >*brace_arg C1
      >{raw:@cat{@cat{@cat{na, to}, po}, co}}
     >*brace_arg C2
      >{ignorable_leading_space: }
      >{raw:tu}
   >macro_expansion<start;4>
    >*rmacro_call@cat C2
     >*brace_arg C1
      >{raw:@cat{@cat{na, to}, po}}
     >*brace_arg C2
      >{ignorable_leading_space: }
      >{raw:co}
   >macro_expansion<start;5>
    >*rmacro_call@cat C2
     >*brace_arg C1
      >{raw:@cat{na, to}}
     >*brace_arg C2
      >{ignorable_leading_space: }
      >{raw:po}
   >macro_expansion<start;6>
    >*rmacro_call@cat C2
     >*brace_arg C1
      >{raw:na}
     >*brace_arg C2
      >{ignorable_leading_space: }
      >{raw:to}
   >macro_expansion<end;6><p:4>
   >macro_expansion<end;5><p:6>
   >macro_expansion<end;4><p:8>
   >macro_expansion<end;3><p:10>
   >macro_expansion<end;2><p:13>
   >macro_expansion<end;1><p:16>
';


$result_texis{'implicit_quoting_recursion'} = '@rmacro cat{a,b}
\\a\\\\b\\
@end rmacro

natopocotuototam
';


$result_texts{'implicit_quoting_recursion'} = '
natopocotuototam
';

$result_errors{'implicit_quoting_recursion'} = '';

$result_nodes_list{'implicit_quoting_recursion'} = '';

$result_sections_list{'implicit_quoting_recursion'} = '';

$result_sectioning_root{'implicit_quoting_recursion'} = '';

$result_headings_list{'implicit_quoting_recursion'} = '';

1;
