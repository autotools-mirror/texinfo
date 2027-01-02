use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'tab_in_index'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@multitable C3 l1
  |max_columns:{2}
   *arguments_line C3
    *argument C4 l1
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:one nonlettered character}
     {ignorable_delimiter:}}
    *argument C4 l1
    |bracketed_prototype:{1}
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:normal text}
     {ignorable_delimiter:}}
    *argument C1
     {ignorable_space:\\n}
   *multitable_body C1
    *row C2
    |row_number:{1}
     *normal_command@item C2 l2
     |cell_number:{1}
      {ignorable_space: }
      *paragraph C1
       {normal_text:one nonlettered character }
     *normal_command@tab C2 l2
     |cell_number:{2}
      {ignorable_space: }
      *paragraph C2
       {normal_text:aaa\\n}
       *index_entry_command@vindex C1 l3
       |index_entry:I{vr,1}
        *argument C5
         {ignorable_space: }
         {normal_text:in index entry }
         {ignorable_space: }
         {normal_text:in tab}
         {ignorable_space:\\n}
   *normal_command@end C1 l4
   |text_arg:{multitable}
    *argument C3
     {ignorable_space: }
     {normal_text:multitable}
     {ignorable_space:\\n}
';


$result_texis{'tab_in_index'} = '@multitable {one nonlettered character} {normal text}
@item one nonlettered character @tab aaa
@vindex in index entry  in tab
@end multitable
';


$result_texts{'tab_in_index'} = 'one nonlettered character aaa
';

$result_errors{'tab_in_index'} = '* W l3|@tab should not appear on @vindex line
 warning: @tab should not appear on @vindex line

* E l3|ignoring @tab outside of multitable
 ignoring @tab outside of multitable

* W l3|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

';

$result_nodes_list{'tab_in_index'} = '';

$result_sections_list{'tab_in_index'} = '';

$result_sectioning_root{'tab_in_index'} = '';

$result_headings_list{'tab_in_index'} = '';

$result_indices_sort_strings{'tab_in_index'} = 'vr:
 in index entry in tab
';

1;
