use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'center'} = '*document_root C1
 *before_node_section C42
  *preamble
  *normal_command@center C1 l1
   *argument C8
    {ignorable_leading_space: }
    *normal_command@indent l1
    {ignorable_leading_space: }
    *normal_command@titlefont C1 l1
    |global_command_number:{1}
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:in titlefont}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@anchor C1 l1
    |target_identifier:{in-anchor}
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:in anchor}
      {ignorable_delimiter:}}
    *normal_command@footnote C1 l1
    |global_command_number:{1}
     *argument C3
      {ignorable_delimiter:{}
      *paragraph C1
       {normal_text:footnote}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@center C1 l3
   *argument C3
    {ignorable_leading_space: }
    {normal_text:center }
    *index_entry_command@cindex C1 l3
    |index_entry:I{cp,1}
     *argument C3
      {ignorable_leading_space: }
      {normal_text:cindex}
      {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@center C1 l5
   *argument C2
    {ignorable_leading_space: }
    *normal_command@quotation C1 l5
     *arguments_line C1
      *argument C1
       {ignorable_leading_space:\\n}
  *paragraph C1
   {normal_text:in quotation\\n}
  {empty_line:\\n}
  *normal_command@center C1 l9
   *argument C3
    {ignorable_leading_space: }
    {normal_text:center }
    *normal_command@center C1 l9
     *argument C3
      {ignorable_leading_space: }
      {normal_text:second center}
      {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@center C1 l11
   *argument C2
    {ignorable_leading_space: }
    *normal_command@code C1 l11
     *argument C2
      {ignorable_delimiter:{}
      {normal_text:in code in center\\n}
  {empty_line:\\n}
  {empty_line:\\n}
  {empty_line:\\n}
  *normal_command@center C1 l15
   *argument C3
    {ignorable_leading_space: }
    *normal_command@code C1 l15
     *argument C2
      {ignorable_delimiter:{}
      {normal_text:in code in center }
    *normal_command@center C1 l15
     *argument C3
      {ignorable_leading_space: }
      {normal_text:center in code in center}
      {ignorable_leading_space:\\n}
  {empty_line:\\n}
  {empty_line:\\n}
  {empty_line:\\n}
  *paragraph C1
   *normal_command@code C1 l19
    *argument C1
     {ignorable_delimiter:{}
  *normal_command@center C1 l19
   *argument C3
    {ignorable_leading_space: }
    {normal_text:in center in code}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@table C3 l21
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@asis l21
     {ignorable_leading_space:\\n}
   *before_item C1
    *normal_command@center C1 l22
     *argument C5
      {ignorable_leading_space: }
      {normal_text:centered line with item }
      {ignorable_leading_space: }
      {normal_text:first item on center line}
      {ignorable_leading_space:\\n}
   *normal_command@end C1 l23
   |text_arg:{table}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:table}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@table C3 l25
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@emph l25
     {ignorable_leading_space:\\n}
   *table_entry C2
    *table_term C1
     *normal_command@item C1 l26
      *argument C3
       {ignorable_leading_space: }
       {normal_text:item}
       {ignorable_leading_space:\\n}
    *table_definition C1
     *normal_command@center C1 l27
      *argument C5
       {ignorable_leading_space: }
       {normal_text:centered line with item }
       {ignorable_leading_space: }
       {normal_text:second item on center line}
       {ignorable_leading_space:\\n}
   *normal_command@end C1 l28
   |text_arg:{table}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:table}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:Empty double center:\\n}
  *normal_command@center C1 l31
   *argument C2
    {ignorable_leading_space: }
    *normal_command@center C1 l31
     *argument C1
      {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@center C1 l33
   *argument C3
    {ignorable_leading_space: }
    *normal_command@samp C1 l33
     *argument C2
      {ignorable_delimiter:{}
      {normal_text:something }
    *normal_command@center C1 l33
     *argument C3
      {ignorable_leading_space: }
      {normal_text:end of samp}
      {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@center C1 l35
   *argument C4
    {ignorable_leading_space: }
    {normal_text:after first center }
    *normal_command@samp C1 l35
     *argument C1
      {ignorable_delimiter:{}
    *normal_command@center C1 l35
     *argument C3
      {ignorable_leading_space: }
      {normal_text:after second center}
      {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:End of samp\\n}
  {empty_line:\\n}
  *normal_command@multitable C3 l39
  |max_columns:{2}
   *arguments_line C1
    *argument C5
     {ignorable_leading_space: }
     *bracketed_arg C1 l39
      {normal_text:AAA}
     {normal_text:  }
     *bracketed_arg C1 l39
      {normal_text:BBB}
     {ignorable_leading_space:\\n}
   *multitable_body C1
    *row C2
    |row_number:{1}
     *normal_command@item C2 l40
     |cell_number:{1}
      {ignorable_leading_space: }
      *paragraph C1
       {normal_text:truc }
     *normal_command@tab C4 l40
     |cell_number:{2}
      {ignorable_leading_space: }
      *paragraph C1
       {normal_text:bidule\\n}
      *normal_command@center C1 l41
       *argument C6
        {ignorable_leading_space: }
        {ignorable_leading_space: }
        {normal_text:ctruc }
        {ignorable_leading_space: }
        {normal_text:cbidule}
        {ignorable_leading_space:\\n}
      *normal_command@center C1 l42
       *argument C4
        {ignorable_leading_space: }
        {ignorable_leading_space: }
        {normal_text:cstruc}
        {ignorable_leading_space:\\n}
   *normal_command@end C1 l43
   |text_arg:{multitable}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:multitable}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@center C1 l45
   *argument C3
    {ignorable_leading_space: }
    {normal_text:before the table }
    *normal_command@table C1 l45
     *arguments_line C1
      *argument C3
       {ignorable_leading_space: }
       *normal_command@asis l45
       {ignorable_leading_space:\\n}
  {ignorable_leading_space: }
  *paragraph C2
   {normal_text:item in center\\n}
   {normal_text:Line in center\\n}
  {ignorable_leading_space: }
  *paragraph C1
   {normal_text:second item\\n}
  {empty_line:\\n}
';


$result_texis{'center'} = '@center @indent @titlefont{in titlefont} @anchor{in anchor}@footnote{footnote}

@center center @cindex cindex

@center @quotation
in quotation

@center center @center second center

@center @code{in code in center



@center @code{in code in center @center center in code in center



@code{@center in center in code

@table @asis
@center centered line with item  first item on center line
@end table

@table @emph
@item item
@center centered line with item  second item on center line
@end table

Empty double center:
@center @center

@center @samp{something @center end of samp

@center after first center @samp{@center after second center

End of samp

@multitable {AAA}  {BBB}
@item truc @tab bidule
@center  ctruc  cbidule
@center  cstruc
@end multitable

@center before the table @table @asis
 item in center
Line in center
 second item

';


$result_texts{'center'} = 'in titlefont 

center 


in quotation

center second center

in code in center



in code in center center in code in center



in center in code

centered line with item first item on center line

item
centered line with item second item on center line

Empty double center:


something end of samp

after first center after second center

End of samp

truc bidule
ctruc cbidule
cstruc

before the table 
item in center
Line in center
second item

';

$result_errors{'center'} = '* W l1|@indent should not appear in @center
 warning: @indent should not appear in @center

* W l3|@cindex should only appear at the beginning of a line
 warning: @cindex should only appear at the beginning of a line

* W l3|@cindex should not appear in @center
 warning: @cindex should not appear in @center

* W l3|entry for index `cp\' outside of any node
 warning: entry for index `cp\' outside of any node

* W l5|@quotation should only appear at the beginning of a line
 warning: @quotation should only appear at the beginning of a line

* W l5|@quotation should not appear in @center
 warning: @quotation should not appear in @center

* E l5|no matching `@end quotation\'
 no matching `@end quotation\'

* E l7|unmatched `@end quotation\'
 unmatched `@end quotation\'

* W l9|@center should only appear at the beginning of a line
 warning: @center should only appear at the beginning of a line

* W l9|@center should not appear in @center
 warning: @center should not appear in @center

* E l11|@code missing closing brace
 @code missing closing brace

* E l13|misplaced }
 misplaced }

* W l15|@center should only appear at the beginning of a line
 warning: @center should only appear at the beginning of a line

* E l15|@code missing closing brace
 @code missing closing brace

* W l15|@center should not appear in @center
 warning: @center should not appear in @center

* E l17|misplaced }
 misplaced }

* W l19|@center should only appear at the beginning of a line
 warning: @center should only appear at the beginning of a line

* E l19|@code missing closing brace
 @code missing closing brace

* E l19|misplaced }
 misplaced }

* W l22|@item should not appear in @center
 warning: @item should not appear in @center

* E l22|@item outside of table or list
 @item outside of table or list

* W l21|@table has text but no @item
 warning: @table has text but no @item

* W l27|@item should not appear in @center
 warning: @item should not appear in @center

* E l27|@item outside of table or list
 @item outside of table or list

* W l31|@center should only appear at the beginning of a line
 warning: @center should only appear at the beginning of a line

* W l31|@center should not appear in @center
 warning: @center should not appear in @center

* W l31|@center missing argument
 warning: @center missing argument

* W l33|@center should only appear at the beginning of a line
 warning: @center should only appear at the beginning of a line

* E l33|@samp missing closing brace
 @samp missing closing brace

* W l33|@center should not appear in @center
 warning: @center should not appear in @center

* E l33|misplaced }
 misplaced }

* W l35|@center should only appear at the beginning of a line
 warning: @center should only appear at the beginning of a line

* E l35|@samp missing closing brace
 @samp missing closing brace

* W l35|@center should not appear in @center
 warning: @center should not appear in @center

* E l37|misplaced }
 misplaced }

* W l41|@item should not appear in @center
 warning: @item should not appear in @center

* E l41|@item outside of table or list
 @item outside of table or list

* W l41|@tab should not appear in @center
 warning: @tab should not appear in @center

* E l41|ignoring @tab outside of multitable
 ignoring @tab outside of multitable

* W l42|@item should not appear in @center
 warning: @item should not appear in @center

* E l42|@item outside of table or list
 @item outside of table or list

* W l45|@table should only appear at the beginning of a line
 warning: @table should only appear at the beginning of a line

* W l45|@table should not appear in @center
 warning: @table should not appear in @center

* E l45|no matching `@end table\'
 no matching `@end table\'

* E l46|@item outside of table or list
 @item outside of table or list

* E l48|@item outside of table or list
 @item outside of table or list

* E l49|unmatched `@end table\'
 unmatched `@end table\'

';

$result_nodes_list{'center'} = '';

$result_sections_list{'center'} = '';

$result_sectioning_root{'center'} = '';

$result_headings_list{'center'} = '';

$result_indices_sort_strings{'center'} = 'cp:
 cindex
';

1;
