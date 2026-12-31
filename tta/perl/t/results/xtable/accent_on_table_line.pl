use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'accent_on_table_line'} = '*document_root C1
 *before_node_section C14
  *preamble
  *normal_command@table C4 l1
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@~ l1
     {ignorable_leading_space:\\n}
   *table_entry C1
    *table_term C1
     *normal_command@item C1 l2
      *argument C3
       {ignorable_leading_space: }
       {normal_text:first item}
       {ignorable_leading_space:\\n}
   *table_entry C1
    *table_term C1
     *normal_command@item C1 l3
      *argument C4
       {ignorable_leading_space: }
       {normal_text:no at-command }
       *normal_command@code C1 l3
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:code}
         {ignorable_delimiter:}}
       {ignorable_leading_space:\\n}
   *normal_command@end C1 l4
   |text_arg:{table}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:table}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@table C4 l6
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@~ C1 l6
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *table_entry C1
    *table_term C1
     *normal_command@item C1 l7
      *argument C3
       {ignorable_leading_space: }
       {normal_text:acc brace first item}
       {ignorable_leading_space:\\n}
   *table_entry C1
    *table_term C1
     *normal_command@item C1 l8
      *argument C4
       {ignorable_leading_space: }
       {normal_text:no at-command }
       *normal_command@code C1 l8
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:code acc brace}
         {ignorable_delimiter:}}
       {ignorable_leading_space:\\n}
   *normal_command@end C1 l9
   |text_arg:{table}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:table}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@table C3 l11
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@~ l11
     *normal_command@comment C1
      *argument C1
       {ignorable_leading_space:\\n}
   *table_entry C1
    *table_term C1
     *normal_command@item C1 l12
      *argument C3
       {ignorable_leading_space: }
       {normal_text:acc comment first item}
       {ignorable_leading_space:\\n}
   *normal_command@end C1 l13
   |text_arg:{table}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:table}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@table C3 l15
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@~ l15
     {ignorable_leading_space: \\n}
   *table_entry C1
    *table_term C1
     *normal_command@item C1 l16
      *argument C3
       {ignorable_leading_space: }
       {normal_text:acc space first item}
       {ignorable_leading_space:\\n}
   *normal_command@end C1 l17
   |text_arg:{table}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:table}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@table C3 l19
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@ringaccent l19
     {ignorable_leading_space:\\n}
   *table_entry C1
    *table_term C1
     *normal_command@item C1 l20
      *argument C3
       {ignorable_leading_space: }
       {normal_text:cmdacc first item}
       {ignorable_leading_space:\\n}
   *normal_command@end C1 l21
   |text_arg:{table}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:table}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@table C3 l23
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@ringaccent C1 l23
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *table_entry C1
    *table_term C1
     *normal_command@item C1 l24
      *argument C3
       {ignorable_leading_space: }
       {normal_text:cmdacc braces first item}
       {ignorable_leading_space:\\n}
   *normal_command@end C1 l25
   |text_arg:{table}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:table}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@table C3 l27
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@ringaccent C1 l27
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:a}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *table_entry C1
    *table_term C1
     *normal_command@item C1 l28
      *argument C3
       {ignorable_leading_space: }
       {normal_text:cmdacc braces arg first item}
       {ignorable_leading_space:\\n}
   *normal_command@end C1 l29
   |text_arg:{table}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:table}
     {ignorable_leading_space:\\n}
';


$result_texis{'accent_on_table_line'} = '@table @~
@item first item
@item no at-command @code{code}
@end table

@table @~{}
@item acc brace first item
@item no at-command @code{code acc brace}
@end table

@table @~@comment
@item acc comment first item
@end table

@table @~ 
@item acc space first item
@end table

@table @ringaccent
@item cmdacc first item
@end table

@table @ringaccent{}
@item cmdacc braces first item
@end table

@table @ringaccent{a}
@item cmdacc braces arg first item
@end table
';


$result_texts{'accent_on_table_line'} = 'first item
no at-command code

acc brace first item
no at-command code acc brace

acc comment first item

acc space first item

cmdacc first item

cmdacc braces first item

cmdacc braces arg first item
';

$result_errors{'accent_on_table_line'} = '* W l1|command `@~\' must not be followed by new line
 warning: command `@~\' must not be followed by new line

* E l1|bad argument to @table: @~
 bad argument to @table: @~

* E l6|bad argument to @table: @~{}
 bad argument to @table: @~{}

* E l11|@~ expected braces
 @~ expected braces

* E l11|bad argument to @table: @~
 bad argument to @table: @~

* W l15|command `@~\' must not be followed by new line
 warning: command `@~\' must not be followed by new line

* E l15|bad argument to @table: @~
 bad argument to @table: @~

* W l19|command `@ringaccent\' must not be followed by new line
 warning: command `@ringaccent\' must not be followed by new line

* E l19|bad argument to @table: @ringaccent
 bad argument to @table: @ringaccent

* E l23|bad argument to @table: @ringaccent{}
 bad argument to @table: @ringaccent{}

* E l27|bad argument to @table: @ringaccent{a}
 bad argument to @table: @ringaccent{a}

';

$result_nodes_list{'accent_on_table_line'} = '';

$result_sections_list{'accent_on_table_line'} = '';

$result_sectioning_root{'accent_on_table_line'} = '';

$result_headings_list{'accent_on_table_line'} = '';


$result_converted{'plaintext'}->{'accent_on_table_line'} = 'first item
no at-command ‘code’

acc brace first item
no at-command ‘code acc brace’

acc comment first item

acc space first item

cmdacc first item

cmdacc braces first item

cmdacc braces arg first item
';


$result_converted{'html_text'}->{'accent_on_table_line'} = '<dl class="table">
<dt>first item</dt>
<dt>no at-command <code class="code">code</code></dt>
</dl>

<dl class="table">
<dt>acc brace first item</dt>
<dt>no at-command <code class="code">code acc brace</code></dt>
</dl>

<dl class="table">
<dt>acc comment first item</dt>
</dl>

<dl class="table">
<dt>acc space first item</dt>
</dl>

<dl class="table">
<dt>cmdacc first item</dt>
</dl>

<dl class="table">
<dt>cmdacc braces first item</dt>
</dl>

<dl class="table">
<dt>cmdacc braces arg first item</dt>
</dl>
';


$result_converted{'xml'}->{'accent_on_table_line'} = '<table endspaces=" ">
<tableentry><tableterm><item><itemformat command="asis"> first item</itemformat></item>
</tableterm></tableentry><tableentry><tableterm><item><itemformat command="asis"> no at-command <code>code</code></itemformat></item>
</tableterm></tableentry></table>

<table endspaces=" ">
<tableentry><tableterm><item><itemformat command="asis"> acc brace first item</itemformat></item>
</tableterm></tableentry><tableentry><tableterm><item><itemformat command="asis"> no at-command <code>code acc brace</code></itemformat></item>
</tableterm></tableentry></table>

<table endspaces=" "><!-- comment -->
<tableentry><tableterm><item><itemformat command="asis"> acc comment first item</itemformat></item>
</tableterm></tableentry></table>

<table endspaces=" "> 
<tableentry><tableterm><item><itemformat command="asis"> acc space first item</itemformat></item>
</tableterm></tableentry></table>

<table endspaces=" ">
<tableentry><tableterm><item><itemformat command="asis"> cmdacc first item</itemformat></item>
</tableterm></tableentry></table>

<table endspaces=" ">
<tableentry><tableterm><item><itemformat command="asis"> cmdacc braces first item</itemformat></item>
</tableterm></tableentry></table>

<table endspaces=" ">
<tableentry><tableterm><item><itemformat command="asis"> cmdacc braces arg first item</itemformat></item>
</tableterm></tableentry></table>
';


$result_converted{'docbook'}->{'accent_on_table_line'} = '<variablelist><varlistentry><term>first item
</term></varlistentry><varlistentry><term>no at-command <literal>code</literal>
</term></varlistentry></variablelist>
<variablelist><varlistentry><term>acc brace first item
</term></varlistentry><varlistentry><term>no at-command <literal>code acc brace</literal>
</term></varlistentry></variablelist>
<variablelist><varlistentry><term>acc comment first item
</term></varlistentry></variablelist>
<variablelist><varlistentry><term>acc space first item
</term></varlistentry></variablelist>
<variablelist><varlistentry><term>cmdacc first item
</term></varlistentry></variablelist>
<variablelist><varlistentry><term>cmdacc braces first item
</term></varlistentry></variablelist>
<variablelist><varlistentry><term>cmdacc braces arg first item
</term></varlistentry></variablelist>';

1;
