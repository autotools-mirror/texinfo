use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'on_subheading_line'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@subheading C1 l1
  |global_command_number:{1}
  |heading_number:{1}
   *line_arg C10
    {ignorable_leading_space: }
    *normal_command@noindent l1
    {ignorable_leading_space: }
    {normal_text:Text }
    *normal_command@titlefont C1 l1
    |global_command_number:{1}
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:in titlefont}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@anchor C1 l1
    |target_identifier:{in-anchor}
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:in anchor}
      {ignorable_delimiter:}}
    *normal_command@footnote C1 l1
    |global_command_number:{1}
     *brace_arg C3
      {ignorable_delimiter:{}
      *paragraph C1
       {normal_text:footnote}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@exdent C1 l1
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:exdent}
      {ignorable_space_after:\\n}
';


$result_texis{'on_subheading_line'} = '@subheading @noindent Text @titlefont{in titlefont} @anchor{in anchor}@footnote{footnote} @exdent exdent
';


$result_texts{'on_subheading_line'} = 'Text in titlefont  exdent
-------------------------
';

$result_errors{'on_subheading_line'} = '* W l1|@noindent should not appear on @subheading line
 warning: @noindent should not appear on @subheading line

* W l1|@titlefont should not appear on @subheading line
 warning: @titlefont should not appear on @subheading line

* W l1|@anchor should not appear on @subheading line
 warning: @anchor should not appear on @subheading line

* W l1|@footnote should not appear on @subheading line
 warning: @footnote should not appear on @subheading line

* W l1|@exdent should only appear at the beginning of a line
 warning: @exdent should only appear at the beginning of a line

* W l1|@exdent should not appear on @subheading line
 warning: @exdent should not appear on @subheading line

';

$result_nodes_list{'on_subheading_line'} = '';

$result_sections_list{'on_subheading_line'} = '';

$result_sectioning_root{'on_subheading_line'} = '';

$result_headings_list{'on_subheading_line'} = '1|@noindent Text @titlefont{in titlefont} @anchor{in anchor}@footnote{footnote} @exdent exdent

';

1;
