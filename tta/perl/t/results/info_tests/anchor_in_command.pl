use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'anchor_in_command'} = '*document_root C2
 *before_node_section C1
  *preamble
 *normal_command@node C3 l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@strong C1 l3
    *brace_arg C10
     {ignorable_delimiter:{}
     {normal_text:aaa }
     *normal_command@TeX C1 l3
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@emph C1 l3
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:in emph}
       {ignorable_delimiter:}}
     {normal_text: after \\n}
     *normal_command@c C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:emph @emph{emph2 @anchor{anchor in emph} }}.}
       {ignorable_space_after:\\n}
     {normal_text:emph }
     *normal_command@emph C1 l5
      *brace_arg C4
       {ignorable_delimiter:{}
       {normal_text:emph2 }
       *normal_command@anchor C1 l5
       |target_identifier:{anchor-in-emph}
        *brace_arg C3
         {ignorable_delimiter:{}
         {normal_text:anchor in emph}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'anchor_in_command'} = '@node Top

@strong{aaa @TeX{} @emph{in emph} after 
@c emph @emph{emph2 @anchor{anchor in emph} }}.
emph @emph{emph2 @anchor{anchor in emph}}}.
';


$result_texts{'anchor_in_command'} = '
aaa TeX in emph after 
emph emph2 .
';

$result_errors{'anchor_in_command'} = '';

$result_nodes_list{'anchor_in_command'} = '1|Top
';

$result_sections_list{'anchor_in_command'} = '';

$result_sectioning_root{'anchor_in_command'} = '';

$result_headings_list{'anchor_in_command'} = '';


$result_converted{'info'}->{'anchor_in_command'} = Encode::encode('utf-8', 'This is , produced from .


File: ,  Node: Top,  Up: (dir)

*aaa TeX _in emph_ after emph _emph2 _*.


Tag Table:
Node: Top27
Ref: anchor in emph97

End Tag Table


Local Variables:
coding: utf-8
End:
');

1;
