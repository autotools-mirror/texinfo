use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'xref_test'} = '*document_root C2
 *before_node_section C2
  *before_beginning C1
   {empty_line:\\n}
  *preamble
 *normal_command@node C3 l2 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C10
   *normal_command@xref C4 l4
    *brace_arg C2
    |node_content:A{1|1}
     {ignorable_delimiter:{}
     {normal_text:in xref}
    *brace_arg C1
     {ignorable_delimiter:,}
    *brace_arg C1
     {ignorable_delimiter:,}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:m}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@xref C4 l4
    *brace_arg C2
    |node_content:A{1|1}
     {ignorable_delimiter:{}
     {normal_text:bad xref}
    *brace_arg C1
     {ignorable_delimiter:,}
    *brace_arg C1
     {ignorable_delimiter:,}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:m}
     {ignorable_delimiter:}}
   {normal_text: after xref.\\n}
   *normal_command@code C1 l5
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@xref C4 l5
      *brace_arg C2
      |node_content:A{1|1}
       {ignorable_delimiter:{}
       {normal_text:bad nested xref}
      *brace_arg C1
       {ignorable_delimiter:,}
      *brace_arg C1
       {ignorable_delimiter:,}
      *brace_arg C4
       {ignorable_delimiter:,}
       {ignorable_leading_space: }
       {normal_text:m}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@xref C4 l6
    *brace_arg C2
    |node_content:A{1|1}
     {ignorable_delimiter:{}
     {normal_text:in ref ending with a dot.}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:name}
    *brace_arg C1
     {ignorable_delimiter:,}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:m}
     {ignorable_delimiter:}}
   {normal_text: ! after xref and dot inside.\\n}
   *normal_command@xref C3 l7
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{in-ref-followed-by-symbol}
     {ignorable_delimiter:{}
     {normal_text:in ref followed by symbol}
    *brace_arg C1
     {ignorable_delimiter:,}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:m}
     {ignorable_delimiter:}}
   {normal_text:# g.\\n}
';


$result_texis{'xref_test'} = '
@node Top

@xref{in xref,,, m}. @xref{bad xref,,, m} after xref.
@code{@xref{bad nested xref,,, m}}.
@xref{in ref ending with a dot., name,, m} ! after xref and dot inside.
@xref{in ref followed by symbol,, m}# g.
';


$result_texts{'xref_test'} = '
in xref. bad xref after xref.
bad nested xref.
in ref ending with a dot. ! after xref and dot inside.
in ref followed by symbol# g.
';

$result_errors{'xref_test'} = '* E l7|@xref reference to nonexistent node `in ref followed by symbol\'
 @xref reference to nonexistent node `in ref followed by symbol\'

';

$result_nodes_list{'xref_test'} = '1|Top
';

$result_sections_list{'xref_test'} = '';

$result_sectioning_root{'xref_test'} = '';

$result_headings_list{'xref_test'} = '';


$result_converted{'info'}->{'xref_test'} = Encode::encode('utf-8', 'This is , produced from .


File: ,  Node: Top,  Up: (dir)

*Note (m)in xref::.  *Note (m)bad xref:: after xref.  ‘*Note (m)bad
nested xref::’.  *Note name: (m)in ref ending with a dot.. !  after xref
and dot inside.  *Note m: in ref followed by symbol.# g.


Tag Table:
Node: Top27

End Tag Table


Local Variables:
coding: utf-8
End:
');

$result_converted_errors{'info'}->{'xref_test'} = '* W l6|@xref node name should not contain `.\'
 warning: @xref node name should not contain `.\'

* W l6|`.\' or `,\' must follow @xref, not !
 warning: `.\' or `,\' must follow @xref, not !

* W l7|`.\' or `,\' must follow @xref, not #
 warning: `.\' or `,\' must follow @xref, not #

';

1;
