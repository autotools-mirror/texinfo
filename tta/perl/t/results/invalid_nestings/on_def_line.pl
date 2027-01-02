use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'on_def_line'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@deffn C3 l1
   *arguments_line C1 l1
   |def_command:{deffn}
   |index_entry:I{fn,1}
   |original_def_cmdname:{deffn}
    *argument C8
     {ignorable_space: }
     *def_category C1
      *bracketed_arg C3 l1
       {ignorable_delimiter:{}
       *normal_command@anchor C1 l1
       |target_identifier:{in-anchor}
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in anchor}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@titlefont C1 l1
       |global_command_number:{1}
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in titlefont}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@footnote C1 l1
       |global_command_number:{1}
        *argument C3
         {ignorable_delimiter:{}
         *paragraph C1
          {normal_text:footnote}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@exdent C1 l1
        *argument C3
         {ignorable_space: }
         {normal_text:exdent}
         {ignorable_space:\\n}
   *normal_command@deffnx C1 l2
   |def_command:{deffn}
   |index_entry:I{fn,2}
   |original_def_cmdname:{deffnx}
    *argument C8
     {ignorable_space: }
     *def_category C1
      *bracketed_arg C3 l2
       {ignorable_delimiter:{}
       *normal_command@anchor C1 l2
       |target_identifier:{in-anchorx}
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in anchorx}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@titlefont C1 l2
       |global_command_number:{2}
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in titlefontx}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@footnote C1 l2
       |global_command_number:{2}
        *argument C3
         {ignorable_delimiter:{}
         *paragraph C1
          {normal_text:footnotex}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@exdent C1 l2
        *argument C3
         {ignorable_space: }
         {normal_text:exdentx}
         {ignorable_space:\\n}
   *normal_command@end C1 l3
   |text_arg:{deffn}
    *argument C3
     {ignorable_space: }
     {normal_text:deffn}
     {ignorable_space:\\n}
';


$result_texis{'on_def_line'} = '@deffn {@anchor{in anchor}} @titlefont{in titlefont} @footnote{footnote} @exdent exdent
@deffnx {@anchor{in anchorx}} @titlefont{in titlefontx} @footnote{footnotex} @exdent exdentx
@end deffn
';


$result_texts{'on_def_line'} = ': in titlefont  exdent

: in titlefontx  exdentx

';

$result_errors{'on_def_line'} = '* W l1|@anchor should not appear on @deffn line
 warning: @anchor should not appear on @deffn line

* W l1|@titlefont should not appear on @deffn line
 warning: @titlefont should not appear on @deffn line

* W l1|@footnote should not appear on @deffn line
 warning: @footnote should not appear on @deffn line

* W l1|@exdent should only appear at the beginning of a line
 warning: @exdent should only appear at the beginning of a line

* W l1|@exdent should not appear on @deffn line
 warning: @exdent should not appear on @deffn line

* W l1|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l2|@anchor should not appear on @deffnx line
 warning: @anchor should not appear on @deffnx line

* W l2|@titlefont should not appear on @deffnx line
 warning: @titlefont should not appear on @deffnx line

* W l2|@footnote should not appear on @deffnx line
 warning: @footnote should not appear on @deffnx line

* W l2|@exdent should only appear at the beginning of a line
 warning: @exdent should only appear at the beginning of a line

* W l2|@exdent should not appear on @deffnx line
 warning: @exdent should not appear on @deffnx line

* W l2|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

';

$result_nodes_list{'on_def_line'} = '';

$result_sections_list{'on_def_line'} = '';

$result_sectioning_root{'on_def_line'} = '';

$result_headings_list{'on_def_line'} = '';

$result_indices_sort_strings{'on_def_line'} = 'fn:
 in titlefont
 in titlefontx
';

1;
