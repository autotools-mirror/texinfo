use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'empty_def_arguments'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@deffn C10 l1
   *arguments_line C1 l1
   |def_command:{deffn}
   |index_entry:I{fn,1}
   |original_def_cmdname:{deffn}
    *argument C9
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:fset}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@var C1 l1
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:i}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:g}
     {ignorable_space:\\n}
   *normal_command@deffnx C1 l2
   |def_command:{deffn}
   |original_def_cmdname:{deffnx}
    *argument C3
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       *normal_command@b C1 l2
        *argument C5
         {ignorable_delimiter:{}
         {normal_text:id }
         *normal_command@samp C1 l2
          *argument C3
           {ignorable_delimiter:{}
           {normal_text:i}
           {ignorable_delimiter:}}
         {normal_text: ule}
         {ignorable_delimiter:}}
     {ignorable_space:    \\n}
   *normal_command@deffnx C1 l3
   |def_command:{deffn}
   |original_def_cmdname:{deffnx}
    *argument C1
     {ignorable_space: \\n}
   *normal_command@deffnx C1 l4
   |def_command:{deffn}
   |original_def_cmdname:{deffnx}
    *argument C3
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:aaa}
     {ignorable_space:\\n}
   *normal_command@deffnx C1 l5
   |def_command:{deffn}
   |original_def_cmdname:{deffnx}
    *argument C5
     {ignorable_space: }
     *def_category C1
      *bracketed_arg C2 l5
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *bracketed_arg C2 l5
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@deffnx C1 l6
   |def_command:{deffn}
   |original_def_cmdname:{deffnx}
    *argument C2
     *def_category C1
      *bracketed_arg C2 l6
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@deffnx C1 l7
   |def_command:{deffn}
   |original_def_cmdname:{deffnx}
    *argument C4
     *def_category C1
      *bracketed_arg C3 l7
       {ignorable_delimiter:{}
       {normal_text:truc}
       {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *bracketed_arg C3 l7
       {ignorable_delimiter:{}
       {ignorable_space: }
       {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@deffnx C1 l8
   |def_command:{deffn}
   |original_def_cmdname:{deffnx}
    *argument C2
     *def_category C1
      *bracketed_arg C3 l8
       {ignorable_delimiter:{}
       {normal_text:truc}
       {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@deffnx C1 l9
   |def_command:{deffn}
   |original_def_cmdname:{deffnx}
    *argument C4
     *def_category C1
      *bracketed_arg C2 l9
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *bracketed_arg C2 l9
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l10
   |text_arg:{deffn}
    *argument C3
     {ignorable_space: }
     {normal_text:deffn}
     {ignorable_space:\\n}
';


$result_texis{'empty_def_arguments'} = '@deffn fset @var{i} a g
@deffnx @b{id @samp{i} ule}    
@deffnx 
@deffnx aaa
@deffnx {} {}
@deffnx{}
@deffnx{truc} { }
@deffnx{truc}
@deffnx{} {}
@end deffn
';


$result_texts{'empty_def_arguments'} = 'fset: i a g
id i ule: 
aaa: 
: 
: 
truc: 
truc: 
: 
';

$result_errors{'empty_def_arguments'} = '* W l1|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l2|missing name for @deffnx
 warning: missing name for @deffnx

* W l3|missing category for @deffnx
 warning: missing category for @deffnx

* W l4|missing name for @deffnx
 warning: missing name for @deffnx

* W l5|missing name for @deffnx
 warning: missing name for @deffnx

* W l6|missing name for @deffnx
 warning: missing name for @deffnx

* W l7|missing name for @deffnx
 warning: missing name for @deffnx

* W l8|missing name for @deffnx
 warning: missing name for @deffnx

* W l9|missing name for @deffnx
 warning: missing name for @deffnx

';

$result_nodes_list{'empty_def_arguments'} = '';

$result_sections_list{'empty_def_arguments'} = '';

$result_sectioning_root{'empty_def_arguments'} = '';

$result_headings_list{'empty_def_arguments'} = '';

$result_indices_sort_strings{'empty_def_arguments'} = 'fn:
 i
';

1;
