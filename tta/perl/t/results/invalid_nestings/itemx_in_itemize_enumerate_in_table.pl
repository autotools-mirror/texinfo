use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'itemx_in_itemize_enumerate_in_table'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@table C3 l1
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@strong l1
     {ignorable_leading_space:\\n}
   *table_entry C2
    *table_term C1
     *normal_command@item C1 l2
      *argument C3
       {ignorable_leading_space: }
       {normal_text:item}
       {ignorable_leading_space:\\n}
    *table_definition C6
     {empty_line:\\n}
     *paragraph C1
      {normal_text:In item, nested itemize\\n}
     *normal_command@itemize C3 l5
      *arguments_line C1
       *argument C1
        {ignorable_leading_space:\\n}
      *before_item C1
       *normal_command@itemx C1 l6
        *argument C3
         {ignorable_leading_space: }
         {normal_text:in nested itemize itemx}
         {ignorable_leading_space:\\n}
      *normal_command@end C1 l7
      |text_arg:{itemize}
       *argument C3
        {ignorable_leading_space: }
        {normal_text:itemize}
        {ignorable_leading_space:\\n}
     {empty_line:\\n}
     *normal_command@enumerate C3 l9
      *arguments_line C1
       *argument C1
        {ignorable_leading_space:\\n}
      *before_item C1
       *normal_command@itemx C1 l10
        *argument C3
         {ignorable_leading_space: }
         {normal_text:in nested enumerate itemx}
         {ignorable_leading_space:\\n}
      *normal_command@end C1 l11
      |text_arg:{enumerate}
       *argument C3
        {ignorable_leading_space: }
        {normal_text:enumerate}
        {ignorable_leading_space:\\n}
     {empty_line:\\n}
   *normal_command@end C1 l13
   |text_arg:{table}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:table}
     {ignorable_leading_space:\\n}
';


$result_texis{'itemx_in_itemize_enumerate_in_table'} = '@table @strong
@item item

In item, nested itemize
@itemize
@itemx in nested itemize itemx
@end itemize

@enumerate
@itemx in nested enumerate itemx
@end enumerate

@end table
';


$result_texts{'itemx_in_itemize_enumerate_in_table'} = 'item

In item, nested itemize
in nested itemize itemx

in nested enumerate itemx

';

$result_errors{'itemx_in_itemize_enumerate_in_table'} = '* E l6|@itemx outside of table or list
 @itemx outside of table or list

* W l5|@itemize has text but no @item
 warning: @itemize has text but no @item

* E l10|@itemx outside of table or list
 @itemx outside of table or list

* W l9|@enumerate has text but no @item
 warning: @enumerate has text but no @item

';

$result_nodes_list{'itemx_in_itemize_enumerate_in_table'} = '';

$result_sections_list{'itemx_in_itemize_enumerate_in_table'} = '';

$result_sectioning_root{'itemx_in_itemize_enumerate_in_table'} = '';

$result_headings_list{'itemx_in_itemize_enumerate_in_table'} = '';


$result_converted{'plaintext'}->{'itemx_in_itemize_enumerate_in_table'} = '*item*

     In item, nested itemize

';


$result_converted{'xml'}->{'itemx_in_itemize_enumerate_in_table'} = '<table commandarg="strong" endspaces=" ">
<tableentry><tableterm><item><itemformat command="strong"> item</itemformat></item>
</tableterm><tableitem>
<para>In item, nested itemize
</para><itemize endspaces=" ">
<beforefirstitem><itemx> in nested itemize itemx</itemx>
</beforefirstitem></itemize>

<enumerate first="1" endspaces=" ">
<beforefirstitem><itemx> in nested enumerate itemx</itemx>
</beforefirstitem></enumerate>

</tableitem></tableentry></table>
';

1;
