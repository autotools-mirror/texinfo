use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'itemize_arguments_enable_encoding'} = '*document_root C1
 *before_node_section C71
  *before_beginning C1
   {empty_line:\\n}
  *preamble
  *normal_command@itemize C3 l2
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {normal_text:---}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l3
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C1
     {normal_text:item ---\\n}
   *normal_command@end C1 l4
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l6
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {normal_text:a\'\'b\'c}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l7
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C1
     {normal_text:item a\'\'b\'c\\n}
   *normal_command@end C1 l8
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l10
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@code C1 l10
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:a\'\'b\'c}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l11
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item code }
     *normal_command@code C1 l11
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:a\'\'b\'c}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l12
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l14
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {normal_text:a``b`c}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l15
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C1
     {normal_text:item a``b`c\\n}
   *normal_command@end C1 l16
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l18
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {normal_text:a\'"}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l19
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C1
     {normal_text:item a\'"\\n}
   *normal_command@end C1 l20
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l22
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     {normal_text:b\\<&}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l23
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C1
     {normal_text:item b\\<&\\n}
   *normal_command@end C1 l24
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l26
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@today l26
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l27
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item today }
     *normal_command@today C1 l27
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l28
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l30
   *arguments_line C1
    *argument C5
     {ignorable_leading_space: }
     *normal_command@aa C1 l30
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@sc C1 l30
      *argument C3
       {ignorable_delimiter:{}
       *normal_command@aa C1 l30
        *argument C2
         {ignorable_delimiter:{}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l31
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C5
     {normal_text:item aa }
     *normal_command@aa C1 l31
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@sc C1 l31
      *argument C3
       {ignorable_delimiter:{}
       *normal_command@aa C1 l31
        *argument C2
         {ignorable_delimiter:{}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l32
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l34
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@tie C1 l34
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l35
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item tie }
     *normal_command@tie C1 l35
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l36
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l38
   *arguments_line C1
    *argument C4
     {ignorable_leading_space: }
     *normal_command@tie C1 l38
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: a}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l39
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item tie }
     *normal_command@tie C1 l39
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: a\\n}
   *normal_command@end C1 l40
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l42
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@atchar l42
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l43
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C1
     {normal_text:item atchar\\n}
   *normal_command@end C1 l44
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l46
   *arguments_line C1
    *argument C4
     {ignorable_leading_space: }
     *normal_command@atchar C1 l46
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: a}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l47
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item atchar }
     *normal_command@atchar C1 l47
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: a\\n}
   *normal_command@end C1 l48
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l50
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@*
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l51
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item * }
     *normal_command@*
     {normal_text:\\n}
   *normal_command@end C1 l52
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l54
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@{
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l55
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item }
     *normal_command@{
     {normal_text:\\n}
   *normal_command@end C1 l56
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l58
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@&
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l59
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item }
     *normal_command@&
     {normal_text:\\n}
   *normal_command@end C1 l60
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l62
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@ampchar l62
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l63
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item }
     *normal_command@ampchar C1 l63
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l64
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l66
   *arguments_line C1
    *argument C4
     {ignorable_leading_space: }
     *normal_command@&
     {normal_text: a}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l67
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item }
     *normal_command@&
     {normal_text: a\\n}
   *normal_command@end C1 l68
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l70
   *arguments_line C1
    *argument C4
     {ignorable_leading_space: }
     *normal_command@ampchar C1 l70
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: a}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l71
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item }
     *normal_command@ampchar C1 l71
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: a\\n}
   *normal_command@end C1 l72
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l74
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@registeredsymbol C1 l74
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l75
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item registeredsymbol }
     *normal_command@registeredsymbol C1 l75
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l76
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l78
   *arguments_line C1
    *argument C4
     {ignorable_leading_space: }
     *normal_command@registeredsymbol C1 l78
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: a}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l79
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item registeredsymbol }
     *normal_command@registeredsymbol C1 l79
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: a\\n}
   *normal_command@end C1 l80
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l82
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@enddots C1 l82
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l83
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item dots }
     *normal_command@enddots C1 l83
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l84
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l86
   *arguments_line C1
    *argument C4
     {ignorable_leading_space: }
     *normal_command@enddots C1 l86
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: a}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l87
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item dots }
     *normal_command@enddots C1 l87
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: a\\n}
   *normal_command@end C1 l88
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l90
   *arguments_line C1
    *argument C5
     {ignorable_leading_space: }
     *normal_command@^ C1 l90
      *argument C1
       {normal_text:e}
     {normal_text: }
     *normal_command@sc C1 l90
      *argument C3
       {ignorable_delimiter:{}
       *normal_command@^ C1 l90
        *argument C1
         {normal_text:e}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l91
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C5
     {normal_text:item e }
     *normal_command@^ C1 l91
      *argument C1
       {normal_text:e}
     {normal_text: }
     *normal_command@sc C1 l91
      *argument C3
       {ignorable_delimiter:{}
       *normal_command@^ C1 l91
        *argument C1
         {normal_text:e}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l92
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l94
   *arguments_line C1
    *argument C5
     {ignorable_leading_space: }
     *normal_command@^ C1 l94
      *argument C1
       {normal_text:E}
     {normal_text: }
     *normal_command@sc C1 l94
      *argument C3
       {ignorable_delimiter:{}
       *normal_command@^ C1 l94
        *argument C1
         {normal_text:E}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l95
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C5
     {normal_text:item E }
     *normal_command@^ C1 l95
      *argument C1
       {normal_text:E}
     {normal_text: }
     *normal_command@sc C1 l95
      *argument C3
       {ignorable_delimiter:{}
       *normal_command@^ C1 l95
        *argument C1
         {normal_text:E}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l96
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l98
   *arguments_line C1
    *argument C7
     {ignorable_leading_space: }
     *normal_command@~ C1 l98
      *argument C3
       {ignorable_delimiter:{}
       *normal_command@dotless C1 l98
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:i}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@dotless C1 l98
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:i}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@sc C1 l98
      *argument C5
       {ignorable_delimiter:{}
       *normal_command@~ C1 l98
        *argument C3
         {ignorable_delimiter:{}
         *normal_command@dotless C1 l98
          *argument C3
           {ignorable_delimiter:{}
           {normal_text:i}
           {ignorable_delimiter:}}
         {ignorable_delimiter:}}
       {normal_text: }
       *normal_command@dotless C1 l98
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:i}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l99
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C7
     {normal_text:item dotless }
     *normal_command@~ C1 l99
      *argument C3
       {ignorable_delimiter:{}
       *normal_command@dotless C1 l99
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:i}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@dotless C1 l99
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:i}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@sc C1 l99
      *argument C5
       {ignorable_delimiter:{}
       *normal_command@~ C1 l99
        *argument C3
         {ignorable_delimiter:{}
         *normal_command@dotless C1 l99
          *argument C3
           {ignorable_delimiter:{}
           {normal_text:i}
           {ignorable_delimiter:}}
         {ignorable_delimiter:}}
       {normal_text: }
       *normal_command@dotless C1 l99
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:i}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l100
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l102
   *arguments_line C1
    *argument C7
     {ignorable_leading_space: }
     *normal_command@udotaccent C1 l102
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:r}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@v C1 l102
      *argument C3
       {ignorable_delimiter:{}
       *normal_command@\' C1 l102
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:r}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@sc C1 l102
      *argument C5
       {ignorable_delimiter:{}
       *normal_command@udotaccent C1 l102
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:r}
         {ignorable_delimiter:}}
       {normal_text: }
       *normal_command@v C1 l102
        *argument C3
         {ignorable_delimiter:{}
         *normal_command@\' C1 l102
          *argument C3
           {ignorable_delimiter:{}
           {normal_text:r}
           {ignorable_delimiter:}}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l103
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C7
     {normal_text:item complex a }
     *normal_command@udotaccent C1 l103
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:r}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@v C1 l103
      *argument C3
       {ignorable_delimiter:{}
       *normal_command@\' C1 l103
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:r}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@sc C1 l103
      *argument C5
       {ignorable_delimiter:{}
       *normal_command@udotaccent C1 l103
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:r}
         {ignorable_delimiter:}}
       {normal_text: }
       *normal_command@v C1 l103
        *argument C3
         {ignorable_delimiter:{}
         *normal_command@\' C1 l103
          *argument C3
           {ignorable_delimiter:{}
           {normal_text:r}
           {ignorable_delimiter:}}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l104
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l106
   *arguments_line C1
    *argument C5
     {ignorable_leading_space: }
     *normal_command@= C1 l106
      *argument C3
       {ignorable_delimiter:{}
       *normal_command@, C1 l106
        *argument C3
         {ignorable_delimiter:{}
         *normal_command@~ C1 l106
          *argument C3
           {ignorable_delimiter:{}
           {normal_text:n}
           {ignorable_delimiter:}}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@sc C1 l106
      *argument C4
       {ignorable_delimiter:{}
       {normal_text: }
       *normal_command@= C1 l106
        *argument C3
         {ignorable_delimiter:{}
         *normal_command@, C1 l106
          *argument C3
           {ignorable_delimiter:{}
           *normal_command@~ C1 l106
            *argument C3
             {ignorable_delimiter:{}
             {normal_text:n}
             {ignorable_delimiter:}}
           {ignorable_delimiter:}}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l107
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C5
     {normal_text:item complex n }
     *normal_command@= C1 l107
      *argument C3
       {ignorable_delimiter:{}
       *normal_command@, C1 l107
        *argument C3
         {ignorable_delimiter:{}
         *normal_command@~ C1 l107
          *argument C3
           {ignorable_delimiter:{}
           {normal_text:n}
           {ignorable_delimiter:}}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@sc C1 l107
      *argument C4
       {ignorable_delimiter:{}
       {normal_text: }
       *normal_command@= C1 l107
        *argument C3
         {ignorable_delimiter:{}
         *normal_command@, C1 l107
          *argument C3
           {ignorable_delimiter:{}
           *normal_command@~ C1 l107
            *argument C3
             {ignorable_delimiter:{}
             {normal_text:n}
             {ignorable_delimiter:}}
           {ignorable_delimiter:}}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l108
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l110
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@asis l110
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l111
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item asis }
     *normal_command@asis C1 l111
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l112
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l114
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@click C1 l114
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l115
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item click }
     *normal_command@click C1 l115
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l116
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l118
   *arguments_line C1
    *argument C4
     {ignorable_leading_space: }
     *normal_command@click C1 l118
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: a}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l119
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item click }
     *normal_command@click C1 l119
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: a\\n}
   *normal_command@end C1 l120
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l122
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@error C1 l122
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l123
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item error }
     *normal_command@error C1 l123
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l124
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l126
   *arguments_line C1
    *argument C4
     {ignorable_leading_space: }
     *normal_command@error C1 l126
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: a}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l127
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item error }
     *normal_command@error C1 l127
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: a\\n}
   *normal_command@end C1 l128
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@documentlanguage C1 l130
  |global_command_number:{1}
  |text_arg:{fr}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:fr}
    {ignorable_leading_space:\\n}
  *normal_command@itemize C3 l131
   *arguments_line C1
    *argument C3
     {ignorable_leading_space: }
     *normal_command@error C1 l131
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l132
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item fr error }
     *normal_command@error C1 l132
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text:\\n}
   *normal_command@end C1 l133
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@itemize C3 l135
   *arguments_line C1
    *argument C4
     {ignorable_leading_space: }
     *normal_command@error C1 l135
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: a}
     {ignorable_leading_space:\\n}
   *normal_command@item C2 l136
   |item_number:{1}
    {ignorable_leading_space: }
    *paragraph C3
     {normal_text:item fr error }
     *normal_command@error C1 l136
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: a\\n}
   *normal_command@end C1 l137
   |text_arg:{itemize}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
';


$result_texis{'itemize_arguments_enable_encoding'} = '
@itemize ---
@item item ---
@end itemize

@itemize a\'\'b\'c
@item item a\'\'b\'c
@end itemize

@itemize @code{a\'\'b\'c}
@item item code @code{a\'\'b\'c}
@end itemize

@itemize a``b`c
@item item a``b`c
@end itemize

@itemize a\'"
@item item a\'"
@end itemize

@itemize b\\<&
@item item b\\<&
@end itemize

@itemize @today
@item item today @today{}
@end itemize

@itemize @aa{} @sc{@aa{}}
@item item aa @aa{} @sc{@aa{}}
@end itemize

@itemize @tie{}
@item item tie @tie{}
@end itemize

@itemize @tie{} a
@item item tie @tie{} a
@end itemize

@itemize @atchar
@item item atchar
@end itemize

@itemize @atchar{} a
@item item atchar @atchar{} a
@end itemize

@itemize @*
@item item * @*
@end itemize

@itemize @{
@item item @{
@end itemize

@itemize @&
@item item @&
@end itemize

@itemize @ampchar
@item item @ampchar{}
@end itemize

@itemize @& a
@item item @& a
@end itemize

@itemize @ampchar{} a
@item item @ampchar{} a
@end itemize

@itemize @registeredsymbol{}
@item item registeredsymbol @registeredsymbol{}
@end itemize

@itemize @registeredsymbol{} a
@item item registeredsymbol @registeredsymbol{} a
@end itemize

@itemize @enddots{}
@item item dots @enddots{}
@end itemize

@itemize @enddots{} a
@item item dots @enddots{} a
@end itemize

@itemize @^e @sc{@^e}
@item item e @^e @sc{@^e}
@end itemize

@itemize @^E @sc{@^E}
@item item E @^E @sc{@^E}
@end itemize

@itemize @~{@dotless{i}} @dotless{i} @sc{@~{@dotless{i}} @dotless{i}}
@item item dotless @~{@dotless{i}} @dotless{i} @sc{@~{@dotless{i}} @dotless{i}}
@end itemize

@itemize @udotaccent{r} @v{@\'{r}} @sc{@udotaccent{r} @v{@\'{r}}}
@item item complex a @udotaccent{r} @v{@\'{r}} @sc{@udotaccent{r} @v{@\'{r}}}
@end itemize

@itemize @={@,{@~{n}}} @sc{ @={@,{@~{n}}}}
@item item complex n @={@,{@~{n}}} @sc{ @={@,{@~{n}}}}
@end itemize

@itemize @asis
@item item asis @asis{}
@end itemize

@itemize @click{}
@item item click @click{}
@end itemize

@itemize @click{} a
@item item click @click{} a
@end itemize

@itemize @error{}
@item item error @error{}
@end itemize

@itemize @error{} a
@item item error @error{} a
@end itemize

@documentlanguage fr
@itemize @error{}
@item item fr error @error{}
@end itemize

@itemize @error{} a
@item item fr error @error{} a
@end itemize

';


$result_texts{'itemize_arguments_enable_encoding'} = 'item --

item a"b\'c

item code a\'\'b\'c

item a"b`c

item a\'"

item b\\<&

item today a sunny day

item aa aa AA

item tie  

item tie   a

item atchar

item atchar @ a

item * 


item {

item &

item &

item & a

item & a

item registeredsymbol (R)

item registeredsymbol (R) a

item dots ...

item dots ... a

item e e^ E^

item E E^ E^

item dotless i~ i I~ I

item complex a .r r\'< .R R\'<

item complex n n~,=  N~,=

item asis 

item click ->

item click -> a

item error error->

item error error-> a

item fr error error->

item fr error error-> a

';

$result_errors{'itemize_arguments_enable_encoding'} = '* W l110|@asis expected braces
 warning: @asis expected braces

';

$result_nodes_list{'itemize_arguments_enable_encoding'} = '';

$result_sections_list{'itemize_arguments_enable_encoding'} = '';

$result_sectioning_root{'itemize_arguments_enable_encoding'} = '';

$result_headings_list{'itemize_arguments_enable_encoding'} = '';

$result_converted_errors{'file_html'}->{'itemize_arguments_enable_encoding'} = '* W itemize_arguments_enable_encoding.texi|must specify a title with a title command or @top
 warning: must specify a title with a title command or @top

';

1;
