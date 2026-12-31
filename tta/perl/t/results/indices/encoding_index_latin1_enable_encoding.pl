use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'encoding_index_latin1_enable_encoding'} = '*document_root C5
 *before_node_section C2
  *before_beginning C1
   {empty_line:\\n}
  *preamble C2
   *normal_command@documentencoding C1 encoding_index_latin1.texi:l2
   |global_command_number:{1}
   |input_encoding_name:{iso-8859-1}
   |text_arg:{iso-8859-1}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:iso-8859-1}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
 *normal_command@node C1 encoding_index_latin1.texi:l4 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C2 encoding_index_latin1.texi:l5 {encoding index latin1}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:encoding index latin1}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C59 encoding_index_latin1.texi:l7 {chap}
 |node_isindex:{1}
 |node_number:{2}
 |target_identifier:{chap}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chap}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l9
  |element_node:{chap}
  |index_entry:I{cp,1}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:é é}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l10
  |element_node:{chap}
  |index_entry:I{cp,2}
   *argument C7
    {ignorable_leading_space: }
    *normal_command@" C1 encoding_index_latin1.texi:l10
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:i}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@" C1 encoding_index_latin1.texi:l10
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:i}
      {ignorable_delimiter:}}
    *normal_command@" C1 encoding_index_latin1.texi:l10
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:i}
      {ignorable_delimiter:}}
    *normal_command@" C1 encoding_index_latin1.texi:l10
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:i}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l11
  |element_node:{chap}
  |index_entry:I{cp,3}
   *argument C8
    {ignorable_leading_space: }
    *normal_command@^ C1 encoding_index_latin1.texi:l11
     *argument C1
      {normal_text:i}
    {normal_text: }
    *normal_command@^ C1 encoding_index_latin1.texi:l11
     *argument C1
      {normal_text:i}
    *normal_command@^ C1 encoding_index_latin1.texi:l11
     *argument C1
      {normal_text:i}
    *normal_command@^ C1 encoding_index_latin1.texi:l11
     *argument C1
      {normal_text:i}
    *normal_command@^ C1 encoding_index_latin1.texi:l11
     *argument C1
      {normal_text:i}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l12
  |element_node:{chap}
  |index_entry:I{cp,4}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:a}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l13
  |element_node:{chap}
  |index_entry:I{cp,5}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:b}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l14
  |element_node:{chap}
  |index_entry:I{cp,6}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:c}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l15
  |element_node:{chap}
  |index_entry:I{cp,7}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:d}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l16
  |element_node:{chap}
  |index_entry:I{cp,8}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:e}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l17
  |element_node:{chap}
  |index_entry:I{cp,9}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:f}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l18
  |element_node:{chap}
  |index_entry:I{cp,10}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:g}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l19
  |element_node:{chap}
  |index_entry:I{cp,11}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:h}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l20
  |element_node:{chap}
  |index_entry:I{cp,12}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:i}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l21
  |element_node:{chap}
  |index_entry:I{cp,13}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:j}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l22
  |element_node:{chap}
  |index_entry:I{cp,14}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:k}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l23
  |element_node:{chap}
  |index_entry:I{cp,15}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:l}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l24
  |element_node:{chap}
  |index_entry:I{cp,16}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:m}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l25
  |element_node:{chap}
  |index_entry:I{cp,17}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:n}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l26
  |element_node:{chap}
  |index_entry:I{cp,18}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:o}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l27
  |element_node:{chap}
  |index_entry:I{cp,19}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:p}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l28
  |element_node:{chap}
  |index_entry:I{cp,20}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:q}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l29
  |element_node:{chap}
  |index_entry:I{cp,21}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:r}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l30
  |element_node:{chap}
  |index_entry:I{cp,22}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:s}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l31
  |element_node:{chap}
  |index_entry:I{cp,23}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:t}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l32
  |element_node:{chap}
  |index_entry:I{cp,24}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:u}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l33
  |element_node:{chap}
  |index_entry:I{cp,25}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:v}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l34
  |element_node:{chap}
  |index_entry:I{cp,26}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:w}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l35
  |element_node:{chap}
  |index_entry:I{cp,27}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:x}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l36
  |element_node:{chap}
  |index_entry:I{cp,28}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:y}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l37
  |element_node:{chap}
  |index_entry:I{cp,29}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:z}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l38
  |element_node:{chap}
  |index_entry:I{cp,30}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:A}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l39
  |element_node:{chap}
  |index_entry:I{cp,31}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:B}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l40
  |element_node:{chap}
  |index_entry:I{cp,32}
   *argument C3
    {ignorable_leading_space: }
    *normal_command@l C1 encoding_index_latin1.texi:l40
     *argument C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l41
  |element_node:{chap}
  |index_entry:I{cp,33}
   *argument C3
    {ignorable_leading_space: }
    *normal_command@L C1 encoding_index_latin1.texi:l41
     *argument C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l42
  |element_node:{chap}
  |index_entry:I{cp,34}
   *argument C6
    {ignorable_leading_space: }
    *normal_command@dotless C1 encoding_index_latin1.texi:l42
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:i}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@dotless C1 encoding_index_latin1.texi:l42
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:i}
      {ignorable_delimiter:}}
    {normal_text: (dotless)}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l43
  |element_node:{chap}
  |index_entry:I{cp,35}
   *argument C6
    {ignorable_leading_space: }
    *normal_command@^ C1 encoding_index_latin1.texi:l43
     *argument C3
      {ignorable_delimiter:{}
      *normal_command@dotless C1 encoding_index_latin1.texi:l43
       *argument C3
        {ignorable_delimiter:{}
        {normal_text:i}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@^ C1 encoding_index_latin1.texi:l43
     *argument C3
      {ignorable_delimiter:{}
      *normal_command@dotless C1 encoding_index_latin1.texi:l43
       *argument C3
        {ignorable_delimiter:{}
        {normal_text:i}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text: (dotless)}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l44
  |element_node:{chap}
  |index_entry:I{cp,36}
   *argument C3
    {ignorable_leading_space: }
    *normal_command@ss C1 encoding_index_latin1.texi:l44
     *argument C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l45
  |element_node:{chap}
  |index_entry:I{cp,37}
   *argument C3
    {ignorable_leading_space: }
    *normal_command@euro C1 encoding_index_latin1.texi:l45
     *argument C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l46
  |element_node:{chap}
  |index_entry:I{cp,38}
   *argument C3
    {ignorable_leading_space: }
    *normal_command@AE C1 encoding_index_latin1.texi:l46
     *argument C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l47
  |element_node:{chap}
  |index_entry:I{cp,39}
   *argument C3
    {ignorable_leading_space: }
    *normal_command@exclamdown C1 encoding_index_latin1.texi:l47
     *argument C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l48
  |element_node:{chap}
  |index_entry:I{cp,40}
   *argument C3
    {ignorable_leading_space: }
    *normal_command@TH C1 encoding_index_latin1.texi:l48
     *argument C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l49
  |element_node:{chap}
  |index_entry:I{cp,41}
   *argument C3
    {ignorable_leading_space: }
    *normal_command@DH C1 encoding_index_latin1.texi:l49
     *argument C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l50
  |element_node:{chap}
  |index_entry:I{cp,42}
   *argument C3
    {ignorable_leading_space: }
    *normal_command@textdegree C1 encoding_index_latin1.texi:l50
     *argument C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l51
  |element_node:{chap}
  |index_entry:I{cp,43}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:0}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l52
  |element_node:{chap}
  |index_entry:I{cp,44}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:9}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l53
  |element_node:{chap}
  |index_entry:I{cp,45}
   *argument C3
    {ignorable_leading_space: }
    *normal_command@quotedblleft C1 encoding_index_latin1.texi:l53
     *argument C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l54
  |element_node:{chap}
  |index_entry:I{cp,46}
   *argument C3
    {ignorable_leading_space: }
    *normal_command@geq C1 encoding_index_latin1.texi:l54
     *argument C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l55
  |element_node:{chap}
  |index_entry:I{cp,47}
   *argument C3
    {ignorable_leading_space: }
    *normal_command@comma C1 encoding_index_latin1.texi:l55
     *argument C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l56
  |element_node:{chap}
  |index_entry:I{cp,48}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:``}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l57
  |element_node:{chap}
  |index_entry:I{cp,49}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:`}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l58
  |element_node:{chap}
  |index_entry:I{cp,50}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:\'}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l59
  |element_node:{chap}
  |index_entry:I{cp,51}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:\'\'}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l60
  |element_node:{chap}
  |index_entry:I{cp,52}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:"}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l61
  |element_node:{chap}
  |index_entry:I{cp,53}
   *argument C3
    {ignorable_leading_space: }
    *normal_command@@
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l62
  |element_node:{chap}
  |index_entry:I{cp,54}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:--}
    {ignorable_leading_space:\\n}
  *index_entry_command@cindex C1 encoding_index_latin1.texi:l63
  |element_node:{chap}
  |index_entry:I{cp,55}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:---}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 encoding_index_latin1.texi:l65
  |global_command_number:{1}
  |misc_args:A{cp}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:cp}
    {ignorable_leading_space:\\n}
 *normal_command@bye C1
  *argument C1
   {ignorable_leading_space:\\n}
';


$result_texis{'encoding_index_latin1_enable_encoding'} = '
@documentencoding iso-8859-1

@node Top
@top encoding index latin1

@node chap

@cindex é é
@cindex @"{i} @"{i}@"{i}@"{i}
@cindex @^i @^i@^i@^i@^i
@cindex a
@cindex b
@cindex c
@cindex d
@cindex e
@cindex f
@cindex g
@cindex h
@cindex i
@cindex j
@cindex k
@cindex l
@cindex m
@cindex n
@cindex o
@cindex p
@cindex q
@cindex r
@cindex s
@cindex t
@cindex u
@cindex v
@cindex w
@cindex x
@cindex y
@cindex z
@cindex A
@cindex B
@cindex @l{}
@cindex @L{}
@cindex @dotless{i} @dotless{i} (dotless)
@cindex @^{@dotless{i}} @^{@dotless{i}} (dotless)
@cindex @ss{}
@cindex @euro{}
@cindex @AE{}
@cindex @exclamdown{}
@cindex @TH{}
@cindex @DH{}
@cindex @textdegree{}
@cindex 0
@cindex 9
@cindex @quotedblleft{}
@cindex @geq{}
@cindex @comma{}
@cindex ``
@cindex `
@cindex \'
@cindex \'\'
@cindex "
@cindex @@
@cindex --
@cindex ---

@printindex cp
@bye
';


$result_texts{'encoding_index_latin1_enable_encoding'} = '
encoding index latin1
*********************



';

$result_errors{'encoding_index_latin1_enable_encoding'} = '* W encoding_index_latin1.texi:l7|node `chap\' not in menu
 warning: node `chap\' not in menu

';

$result_nodes_list{'encoding_index_latin1_enable_encoding'} = '1|Top
 associated_section: encoding index latin1
 associated_title_command: encoding index latin1
 node_directions:
  next->chap
2|chap
 node_directions:
  prev->Top
';

$result_sections_list{'encoding_index_latin1_enable_encoding'} = '1|encoding index latin1
 associated_anchor_command: Top
 associated_node: Top
';

$result_sectioning_root{'encoding_index_latin1_enable_encoding'} = 'level: -1
list:
 1|encoding index latin1
';

$result_headings_list{'encoding_index_latin1_enable_encoding'} = '';

$result_indices_sort_strings{'encoding_index_latin1_enable_encoding'} = 'cp:
 -
 --
 ,
 ¡
 \'
 "
 "
 "
 “
 @
 `
 °
 ≥
 €
 0
 9
 a
 A
 Æ
 b
 B
 c
 d
 Ð
 e
 é é
 f
 g
 h
 i
 î î (dotless)
 ï ïïï
 î îîîî
 ı ı (dotless)
 j
 k
 l
 ł
 Ł
 m
 n
 o
 p
 q
 r
 s
 ß
 t
 u
 v
 w
 x
 y
 z
 Þ
';

$result_converted_sort_strings{'file_html'}->{'encoding_index_latin1_enable_encoding'} = 'cp:
 -
 --
 ,
 ¡
 \'
 "
 "
 "
 “
 @
 `
 °
 ≥
 €
 0
 9
 a
 A
 Æ
 b
 B
 c
 d
 Ð
 e
 é é
 f
 g
 h
 i
 î î (dotless)
 ï ïïï
 î îîîî
 ı ı (dotless)
 j
 k
 l
 ł
 Ł
 m
 n
 o
 p
 q
 r
 s
 ß
 t
 u
 v
 w
 x
 y
 z
 Þ
';

$result_converted_sort_strings{'file_plaintext'}->{'encoding_index_latin1_enable_encoding'} = 'cp:
 -
 --
 ,
 ¡
 \'
 "
 "
 "
 “
 @
 `
 °
 ≥
 €
 0
 9
 a
 A
 Æ
 b
 B
 c
 d
 Ð
 e
 é é
 f
 g
 h
 i
 î î (dotless)
 ï ïïï
 î îîîî
 ı ı (dotless)
 j
 k
 l
 ł
 Ł
 m
 n
 o
 p
 q
 r
 s
 ß
 t
 u
 v
 w
 x
 y
 z
 Þ
';

$result_converted_sort_strings{'file_info'}->{'encoding_index_latin1_enable_encoding'} = 'cp:
 -
 --
 ,
 ¡
 \'
 "
 "
 "
 “
 @
 `
 °
 ≥
 €
 0
 9
 a
 A
 Æ
 b
 B
 c
 d
 Ð
 e
 é é
 f
 g
 h
 i
 î î (dotless)
 ï ïïï
 î îîîî
 ı ı (dotless)
 j
 k
 l
 ł
 Ł
 m
 n
 o
 p
 q
 r
 s
 ß
 t
 u
 v
 w
 x
 y
 z
 Þ
';

1;
