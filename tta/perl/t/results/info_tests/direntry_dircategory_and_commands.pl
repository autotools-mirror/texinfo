use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'direntry_dircategory_and_commands'} = '*document_root C3
 *before_node_section C1
  *preamble C7
   *normal_command@dircategory C1 l1
    *argument C5
     {ignorable_leading_space: }
     {normal_text:``category---}
     *normal_command@var C1 l1
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:th  ere}
       {ignorable_delimiter:}}
     {normal_text:?\'\'}
     {ignorable_leading_space:\\n}
   *normal_command@direntry C3 l2
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *menu_entry C6 l3
     {normal_text:* }
     *menu_entry_name C1
      {normal_text:foo}
     {normal_text:: }
     *menu_entry_node C3
     |manual_content:A{1|1}
      {normal_text:(}
      {normal_text:foo}
      {normal_text:)}
     {normal_text:.   }
     *menu_entry_description C1
      *preformatted C3
       {normal_text:``hello---}
       *normal_command@var C1 l3
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:there}
         {ignorable_delimiter:}}
       {normal_text:?\'\'\\n}
    *normal_command@end C1 l4
    |text_arg:{direntry}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:direntry}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@dircategory C1 l6
    *argument C3
     {ignorable_leading_space: }
     {normal_text:cat2}
     {ignorable_leading_space:\\n}
   *normal_command@direntry C4 l7
    *arguments_line C1
     *argument C1
      {ignorable_leading_space:\\n}
    *menu_entry C4 l8
     {normal_text:* }
     *menu_entry_node C1
     |node_content:A{0|0}
     |normalized_target:{aaa}
      {normal_text:aaa}
     {normal_text: ::               }
     *menu_entry_description C1
      *preformatted C2
       {normal_text:aaaa\\n}
       {normal_text:                   bbbbb\\n}
    *menu_comment C1
     *preformatted C2
      {empty_line:\\n}
      {normal_text:menutitle\\n}
    *normal_command@end C1 l12
    |text_arg:{direntry}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:direntry}
      {ignorable_leading_space:\\n}
   {empty_line:\\n}
   {empty_line:\\n}
 *normal_command@node C1 l15 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C3 l16 {Test dircategory and direntry}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Test dircategory and direntry}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:Text\\n}
';


$result_texis{'direntry_dircategory_and_commands'} = '@dircategory ``category---@var{th  ere}?\'\'
@direntry
* foo: (foo).   ``hello---@var{there}?\'\'
@end direntry

@dircategory cat2
@direntry
* aaa ::               aaaa
                   bbbbb

menutitle
@end direntry


@node Top
@top Test dircategory and direntry

Text
';


$result_texts{'direntry_dircategory_and_commands'} = '* foo: (foo).   "hello--there?"

* aaa ::               aaaa
                   bbbbb

menutitle


Test dircategory and direntry
*****************************

Text
';

$result_errors{'direntry_dircategory_and_commands'} = '';

$result_nodes_list{'direntry_dircategory_and_commands'} = '1|Top
 associated_section: Test dircategory and direntry
 associated_title_command: Test dircategory and direntry
';

$result_sections_list{'direntry_dircategory_and_commands'} = '1|Test dircategory and direntry
 associated_anchor_command: Top
 associated_node: Top
';

$result_sectioning_root{'direntry_dircategory_and_commands'} = 'level: -1
list:
 1|Test dircategory and direntry
';

$result_headings_list{'direntry_dircategory_and_commands'} = '';


$result_converted{'info'}->{'direntry_dircategory_and_commands'} = Encode::encode('utf-8', 'This is , produced from .

INFO-DIR-SECTION "category--TH ERE?"
START-INFO-DIR-ENTRY
* foo: (foo).   "hello--THERE?"
END-INFO-DIR-ENTRY

INFO-DIR-SECTION cat2
START-INFO-DIR-ENTRY
* aaa ::               aaaa
                   bbbbb

menutitle
END-INFO-DIR-ENTRY


File: ,  Node: Top,  Up: (dir)

Test dircategory and direntry
*****************************

Text


Tag Table:
Node: Top264

End Tag Table


Local Variables:
coding: utf-8
End:
');

1;
