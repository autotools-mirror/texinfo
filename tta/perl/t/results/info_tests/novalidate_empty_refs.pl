use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'novalidate_empty_refs'} = '*document_root C5
 *before_node_section C2
  *before_beginning C1
   {empty_line:\\n}
  *preamble C2
   *normal_command@novalidate C1 l2
    *line_following_arg C1
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
 *normal_command@node C4 l4 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C4
   *normal_command@xref C1 l6
    *brace_arg C3
    |node_content:A{1|1}
     {ignorable_delimiter:{}
     *normal_command@:
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@xref C1 l7
    *brace_arg C3
    |node_content:A{1|1}
    |normalized_target:{-}
     {ignorable_delimiter:{}
     *normal_command@asis C1 l7
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text: }
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
 *normal_command@node C1 l9 {@
}
  *arguments_line C1
   *line_arg C2
    {ignorable_leading_space: }
    *normal_command@\\n
 *normal_command@node C1 l10 {@:}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@:
    {ignorable_space_after:\\n}
 *normal_command@node C1 l11 {@asis{ }}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@asis C1 l11
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text: }
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
';


$result_texis{'novalidate_empty_refs'} = '
@novalidate

@node Top

@xref{@:}.
@xref{@asis{ }}.

@node @
@node @:
@node @asis{ }
';


$result_texts{'novalidate_empty_refs'} = '

.
 .

';

$result_errors{'novalidate_empty_refs'} = '* W l9|@ should not occur at end of argument to line command
 warning: @ should not occur at end of argument to line command

* E l9|empty node name after expansion `@
\'
 empty node name after expansion `@
\'

* E l10|empty node name after expansion `@:\'
 empty node name after expansion `@:\'

* E l11|empty node name after expansion `@asis{ }\'
 empty node name after expansion `@asis{ }\'

';

$result_nodes_list{'novalidate_empty_refs'} = '1|Top
';

$result_sections_list{'novalidate_empty_refs'} = '';

$result_sectioning_root{'novalidate_empty_refs'} = '';

$result_headings_list{'novalidate_empty_refs'} = '';


$result_converted{'info'}->{'novalidate_empty_refs'} = Encode::encode('utf-8', 'This is , produced from .


File: ,  Node: Top,  Up: (dir)

*Note ::.  *Note ::.


Tag Table:
Node: Top27

End Tag Table


Local Variables:
coding: utf-8
End:
');

1;
