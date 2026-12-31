use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'accents'} = '*document_root C1
 *before_node_section C4
  *preamble
  *paragraph C5
   {normal_text:Valid\\n}
   *normal_command@~ C1 l2
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@TeX C1 l2
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@~ C1 l2
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@@
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *paragraph C5
   {normal_text:Invalid\\n}
   *normal_command@~ C1 l5
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@code C1 l5
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:a}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:.  }
   *normal_command@^ C1 l5
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@anchor C1 l5
     |target_identifier:{truc}
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:truc}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'accents'} = 'Valid
@~{@TeX{}}. @~{@@}.

Invalid
@~{@code{a}}.  @^{@anchor{truc}}.
';


$result_texts{'accents'} = 'Valid
TeX~. @~.

Invalid
a~.  ^.
';

$result_errors{'accents'} = '* W l5|@code should not appear in @~
 warning: @code should not appear in @~

* W l5|@anchor should not appear in @^
 warning: @anchor should not appear in @^

';

$result_nodes_list{'accents'} = '';

$result_sections_list{'accents'} = '';

$result_sectioning_root{'accents'} = '';

$result_headings_list{'accents'} = '';

1;
