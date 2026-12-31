use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'punctuation_abbr_acronym'} = '*document_root C1
 *before_node_section C2
  *preamble
  *paragraph C16
   *normal_command@abbr C1 l1
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:AAA}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@acronym C1 l1
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:BBB}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@abbr C1 l1
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:aaa}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@acronym C1 l1
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:bbb}
     {ignorable_delimiter:}}
   {normal_text:. Next.\\n}
   *normal_command@abbr C2 l2
    *brace_arg C2
     {ignorable_delimiter:{}
     {normal_text:AAA}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:expL}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@acronym C2 l2
    *brace_arg C2
     {ignorable_delimiter:{}
     {normal_text:BBB}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:explA}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@abbr C2 l2
    *brace_arg C2
     {ignorable_delimiter:{}
     {normal_text:aaa}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:expl}
     {ignorable_delimiter:}}
   {normal_text:. \\n}
   *normal_command@acronym C2 l3
    *brace_arg C2
     {ignorable_delimiter:{}
     {normal_text:bbb}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:expla}
     {ignorable_delimiter:}}
   {normal_text:. Last.\\n}
';


$result_texis{'punctuation_abbr_acronym'} = '@abbr{AAA}. @acronym{BBB}. @abbr{aaa}. @acronym{bbb}. Next.
@abbr{AAA, expL}. @acronym{BBB, explA}. @abbr{aaa, expl}. 
@acronym{bbb, expla}. Last.
';


$result_texts{'punctuation_abbr_acronym'} = 'AAA. BBB. aaa. bbb. Next.
AAA (expL). BBB (explA). aaa (expl). 
bbb (expla). Last.
';

$result_errors{'punctuation_abbr_acronym'} = '';

$result_nodes_list{'punctuation_abbr_acronym'} = '';

$result_sections_list{'punctuation_abbr_acronym'} = '';

$result_sectioning_root{'punctuation_abbr_acronym'} = '';

$result_headings_list{'punctuation_abbr_acronym'} = '';


$result_converted{'plaintext'}->{'punctuation_abbr_acronym'} = 'AAA.  BBB.  aaa.  bbb.  Next.  AAA (expL). BBB (explA). aaa (expl).  bbb
(expla).  Last.
';

1;
