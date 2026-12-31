use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'empty_ref'} = '*document_root C1
 *before_node_section C3
  *before_beginning C1
   {empty_line:\\n}
  *preamble
  *paragraph C9
   *normal_command@ref C1 l2
    *brace_arg C2
     {ignorable_delimiter:{}
     {ignorable_delimiter:}}
   {normal_text: }
   *normal_command@xref C3 l2
    *brace_arg C1
     {ignorable_delimiter:{}
    *brace_arg C1
     {ignorable_delimiter:,}
    *brace_arg C3
     {ignorable_delimiter:,}
     {normal_text:something}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@inforef C1 l2
    *brace_arg C3
     {ignorable_delimiter:{}
     {ignorable_leading_space: }
     {ignorable_delimiter:}}
   {normal_text:\\n}
   {normal_text: }
   *normal_command@inforef C2 l3
    *brace_arg C2
     {ignorable_delimiter:{}
     {ignorable_leading_space: }
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:arg}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'empty_ref'} = '
@ref{} @xref{,,something}. @inforef{ }
 @inforef{ , arg}.
';


$result_texts{'empty_ref'} = ' . 
 .
';

$result_errors{'empty_ref'} = '* W l2|command @ref missing a node or external manual argument
 warning: command @ref missing a node or external manual argument

* W l2|command @xref missing a node or external manual argument
 warning: command @xref missing a node or external manual argument

* W l2|@inforef is obsolete
 warning: @inforef is obsolete

* W l2|command @inforef missing a node or external manual argument
 warning: command @inforef missing a node or external manual argument

* W l3|@inforef is obsolete
 warning: @inforef is obsolete

* WC l3|further warnings for @inforef suppressed
 warning: further warnings for @inforef suppressed

* W l3|command @inforef missing a node or external manual argument
 warning: command @inforef missing a node or external manual argument

';

$result_nodes_list{'empty_ref'} = '';

$result_sections_list{'empty_ref'} = '';

$result_sectioning_root{'empty_ref'} = '';

$result_headings_list{'empty_ref'} = '';

1;
