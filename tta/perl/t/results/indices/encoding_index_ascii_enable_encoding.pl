use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'encoding_index_ascii_enable_encoding'} = '*document_root C4
 *before_node_section C2
  *before_beginning C1
   {empty_line:\\n}
  *preamble C3
   *normal_command@setfilename C1 l2
   |text_arg:{encoding_index_ascii_enable_encoding.info}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:encoding_index_ascii_enable_encoding.info}
     {ignorable_space_after:\\n}
   *normal_command@documentencoding C1 l3
   |global_command_number:{1}
   |input_encoding_name:{us-ascii}
   |text_arg:{us-ascii}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:us-ascii}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
 *normal_command@node C1 l5 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
 *normal_command@top C1 l6 {top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_space_after:\\n}
 *normal_command@node C61 l7 {chap}
 |node_isindex:{1}
 |node_number:{2}
 |target_identifier:{chap}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:chap}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *index_entry_command@cindex C1 l9
  |element_node:{chap}
  |index_entry:I{cp,1}
   *line_arg C5
    {ignorable_leading_space: }
    *normal_command@\' C1 l9
     *following_arg C1
      {normal_text:e}
    {normal_text: }
    *normal_command@\' C1 l9
     *following_arg C1
      {normal_text:e}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l10
  |element_node:{chap}
  |index_entry:I{cp,2}
   *line_arg C7
    {ignorable_leading_space: }
    *normal_command@" C1 l10
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:i}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@" C1 l10
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:i}
      {ignorable_delimiter:}}
    *normal_command@" C1 l10
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:i}
      {ignorable_delimiter:}}
    *normal_command@" C1 l10
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:i}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l11
  |element_node:{chap}
  |index_entry:I{cp,3}
   *line_arg C8
    {ignorable_leading_space: }
    *normal_command@^ C1 l11
     *following_arg C1
      {normal_text:i}
    {normal_text: }
    *normal_command@^ C1 l11
     *following_arg C1
      {normal_text:i}
    *normal_command@^ C1 l11
     *following_arg C1
      {normal_text:i}
    *normal_command@^ C1 l11
     *following_arg C1
      {normal_text:i}
    *normal_command@^ C1 l11
     *following_arg C1
      {normal_text:i}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l12
  |element_node:{chap}
  |index_entry:I{cp,4}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:a}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l13
  |element_node:{chap}
  |index_entry:I{cp,5}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:b}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l14
  |element_node:{chap}
  |index_entry:I{cp,6}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:c}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l15
  |element_node:{chap}
  |index_entry:I{cp,7}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:d}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l16
  |element_node:{chap}
  |index_entry:I{cp,8}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:e}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l17
  |element_node:{chap}
  |index_entry:I{cp,9}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:f}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l18
  |element_node:{chap}
  |index_entry:I{cp,10}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:g}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l19
  |element_node:{chap}
  |index_entry:I{cp,11}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:h}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l20
  |element_node:{chap}
  |index_entry:I{cp,12}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:i}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l21
  |element_node:{chap}
  |index_entry:I{cp,13}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:j}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l22
  |element_node:{chap}
  |index_entry:I{cp,14}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:k}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l23
  |element_node:{chap}
  |index_entry:I{cp,15}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:l}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l24
  |element_node:{chap}
  |index_entry:I{cp,16}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:m}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l25
  |element_node:{chap}
  |index_entry:I{cp,17}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:n}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l26
  |element_node:{chap}
  |index_entry:I{cp,18}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:o}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l27
  |element_node:{chap}
  |index_entry:I{cp,19}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:p}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l28
  |element_node:{chap}
  |index_entry:I{cp,20}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:q}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l29
  |element_node:{chap}
  |index_entry:I{cp,21}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:r}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l30
  |element_node:{chap}
  |index_entry:I{cp,22}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:s}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l31
  |element_node:{chap}
  |index_entry:I{cp,23}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:t}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l32
  |element_node:{chap}
  |index_entry:I{cp,24}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:u}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l33
  |element_node:{chap}
  |index_entry:I{cp,25}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:v}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l34
  |element_node:{chap}
  |index_entry:I{cp,26}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:w}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l35
  |element_node:{chap}
  |index_entry:I{cp,27}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:x}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l36
  |element_node:{chap}
  |index_entry:I{cp,28}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:y}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l37
  |element_node:{chap}
  |index_entry:I{cp,29}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:z}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l38
  |element_node:{chap}
  |index_entry:I{cp,30}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:A}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l39
  |element_node:{chap}
  |index_entry:I{cp,31}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:B}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l40
  |element_node:{chap}
  |index_entry:I{cp,32}
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@l C1 l40
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l41
  |element_node:{chap}
  |index_entry:I{cp,33}
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@L C1 l41
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l42
  |element_node:{chap}
  |index_entry:I{cp,34}
   *line_arg C6
    {ignorable_leading_space: }
    *normal_command@dotless C1 l42
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:i}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@dotless C1 l42
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:i}
      {ignorable_delimiter:}}
    {normal_text: (dotless)}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l43
  |element_node:{chap}
  |index_entry:I{cp,35}
   *line_arg C6
    {ignorable_leading_space: }
    *normal_command@^ C1 l43
     *brace_arg C3
      {ignorable_delimiter:{}
      *normal_command@dotless C1 l43
       *brace_arg C3
        {ignorable_delimiter:{}
        {normal_text:i}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text: }
    *normal_command@^ C1 l43
     *brace_arg C3
      {ignorable_delimiter:{}
      *normal_command@dotless C1 l43
       *brace_arg C3
        {ignorable_delimiter:{}
        {normal_text:i}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text: (dotless)}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l44
  |element_node:{chap}
  |index_entry:I{cp,36}
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@ss C1 l44
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l45
  |element_node:{chap}
  |index_entry:I{cp,37}
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@euro C1 l45
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l46
  |element_node:{chap}
  |index_entry:I{cp,38}
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@AE C1 l46
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l47
  |element_node:{chap}
  |index_entry:I{cp,39}
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@exclamdown C1 l47
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l48
  |element_node:{chap}
  |index_entry:I{cp,40}
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@TH C1 l48
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l49
  |element_node:{chap}
  |index_entry:I{cp,41}
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@DH C1 l49
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l50
  |element_node:{chap}
  |index_entry:I{cp,42}
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@ordf C1 l50
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l51
  |element_node:{chap}
  |index_entry:I{cp,43}
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@ordm C1 l51
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l52
  |element_node:{chap}
  |index_entry:I{cp,44}
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@textdegree C1 l52
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l53
  |element_node:{chap}
  |index_entry:I{cp,45}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:0}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l54
  |element_node:{chap}
  |index_entry:I{cp,46}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:9}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l55
  |element_node:{chap}
  |index_entry:I{cp,47}
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@quotedblleft C1 l55
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l56
  |element_node:{chap}
  |index_entry:I{cp,48}
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@geq C1 l56
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l57
  |element_node:{chap}
  |index_entry:I{cp,49}
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@comma C1 l57
     *brace_arg C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l58
  |element_node:{chap}
  |index_entry:I{cp,50}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:``}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l59
  |element_node:{chap}
  |index_entry:I{cp,51}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:`}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l60
  |element_node:{chap}
  |index_entry:I{cp,52}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:\'}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l61
  |element_node:{chap}
  |index_entry:I{cp,53}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:\'\'}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l62
  |element_node:{chap}
  |index_entry:I{cp,54}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:"}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l63
  |element_node:{chap}
  |index_entry:I{cp,55}
   *line_arg C3
    {ignorable_leading_space: }
    *normal_command@@
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l64
  |element_node:{chap}
  |index_entry:I{cp,56}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:--}
    {ignorable_space_after:\\n}
  *index_entry_command@cindex C1 l65
  |element_node:{chap}
  |index_entry:I{cp,57}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:---}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 l67
  |global_command_number:{1}
  |misc_args:A{cp}
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:cp}
    {ignorable_space_after:\\n}
';


$result_texis{'encoding_index_ascii_enable_encoding'} = '
@setfilename encoding_index_ascii_enable_encoding.info
@documentencoding us-ascii

@node Top
@top top
@node chap

@cindex @\'e @\'e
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
@cindex @ordf{}
@cindex @ordm{}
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
';


$result_texts{'encoding_index_ascii_enable_encoding'} = '
top
***


';

$result_errors{'encoding_index_ascii_enable_encoding'} = '* W l7|node `chap\' not in menu
 warning: node `chap\' not in menu

';

$result_nodes_list{'encoding_index_ascii_enable_encoding'} = '1|Top
 associated_section: top
 associated_title_command: top
 node_directions:
  next->chap
2|chap
 node_directions:
  prev->Top
';

$result_sections_list{'encoding_index_ascii_enable_encoding'} = '1|top
 associated_anchor_command: Top
 associated_node: Top
';

$result_sectioning_root{'encoding_index_ascii_enable_encoding'} = 'level: -1
list:
 1|top
';

$result_headings_list{'encoding_index_ascii_enable_encoding'} = '';

$result_indices_sort_strings{'encoding_index_ascii_enable_encoding'} = 'cp:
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
 ª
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
 º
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

$result_converted_sort_strings{'file_html'}->{'encoding_index_ascii_enable_encoding'} = 'cp:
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
 ª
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
 º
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

$result_converted_sort_strings{'file_plaintext'}->{'encoding_index_ascii_enable_encoding'} = 'cp:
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
 ª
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
 º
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

$result_converted_sort_strings{'file_info'}->{'encoding_index_ascii_enable_encoding'} = 'cp:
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
 ª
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
 º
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
