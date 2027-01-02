use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'inter_item_commands_in_def'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@deffn C7 l1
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
   *inter_def_item C2
    *normal_command@c C1
     *argument C3
      {ignorable_space: }
      {raw:comment before first deffnx}
      {ignorable_space:\\n}
    {empty_line:\\n}
   *normal_command@deffnx C1 l4
   |def_command:{deffn}
   |index_entry:I{fn,2}
   |original_def_cmdname:{deffnx}
    *argument C7
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:Command}
     {spaces: }
     *def_name C1
      *bracketed_arg C4 l4
       {ignorable_delimiter:{}
       {ignorable_space: }
       {normal_text:log trap1}
       {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *bracketed_arg C2 l4
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_space:  \\n}
   *inter_def_item C1
    *index_entry_command@cindex C1 l5
    |index_entry:I{cp,1}
     *argument C3
      {ignorable_space: }
      {normal_text:between deffnx}
      {ignorable_space:\\n}
   *normal_command@deffnx C1 l6
   |def_command:{deffn}
   |index_entry:I{fn,3}
   |original_def_cmdname:{deffnx}
    *argument C7
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:cmde2}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@b C1 l6
        *argument C5
         {ignorable_delimiter:{}
         {normal_text:id }
         *normal_command@samp C1 l6
          *argument C3
           {ignorable_delimiter:{}
           {normal_text:i}
           {ignorable_delimiter:}}
         {normal_text: ule}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:truc}
     {ignorable_space:\\n}
   *def_item C3
    *index_entry_command@cindex C1 l7
    |index_entry:I{cp,2}
     *argument C3
      {ignorable_space: }
      {normal_text:cindex in deff item}
      {ignorable_space:\\n}
    {empty_line:\\n}
    *paragraph C1
     {normal_text:In deff item.\\n}
   *normal_command@end C1 l10
   |text_arg:{deffn}
    *argument C3
     {ignorable_space: }
     {normal_text:deffn}
     {ignorable_space:\\n}
';


$result_texis{'inter_item_commands_in_def'} = '@deffn fset @var{i} a g
@c comment before first deffnx

@deffnx Command { log trap1} {}  
@cindex between deffnx
@deffnx cmde2 @b{id @samp{i} ule} truc
@cindex cindex in deff item

In deff item.
@end deffn
';


$result_texts{'inter_item_commands_in_def'} = 'fset: i a g

Command: log trap1 
cmde2: id i ule truc

In deff item.
';

$result_errors{'inter_item_commands_in_def'} = '* W l1|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l4|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l5|entry for index `cp\' outside of any node
 warning: entry for index `cp\' outside of any node

* W l6|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l7|entry for index `cp\' outside of any node
 warning: entry for index `cp\' outside of any node

';

$result_nodes_list{'inter_item_commands_in_def'} = '';

$result_sections_list{'inter_item_commands_in_def'} = '';

$result_sectioning_root{'inter_item_commands_in_def'} = '';

$result_headings_list{'inter_item_commands_in_def'} = '';

$result_indices_sort_strings{'inter_item_commands_in_def'} = 'cp:
 between deffnx
 cindex in deff item
fn:
 i
 id i ule
 log trap1
';


$result_converted{'plaintext'}->{'inter_item_commands_in_def'} = ' -- fset: I a g

 -- Command: log trap1
 -- cmde2: id i ule truc

     In deff item.
';

$result_converted_sort_strings{'plaintext'}->{'inter_item_commands_in_def'} = 'cp:
 between deffnx
 cindex in deff item
fn:
 i
 id i ule
 log trap1
';

1;
