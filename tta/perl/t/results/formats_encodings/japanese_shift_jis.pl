use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'japanese_shift_jis'} = '*document_root C8
 *before_node_section C2
  *before_beginning C2
   {raw:\\input texinfo @c -*- coding: utf-8; mode: texinfo; -*-\\n}
   *normal_command@documentencoding C1 japanese_shift_jis.texi:l2
   |global_command_number:{1}
   |input_encoding_name:{shift_jis}
   |text_arg:{shift_jis}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:shift_jis}
     {ignorable_leading_space:\\n}
  *preamble C5
   *normal_command@setfilename C1 japanese_shift_jis.texi:l3
   |text_arg:{japanese_shift_jis.info}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:japanese_shift_jis.info}
     {ignorable_leading_space:\\n}
   *normal_command@settitle C1 japanese_shift_jis.texi:l4
    *argument C3
     {ignorable_leading_space: }
     {normal_text:GNU LilyPond -- Manuel d\'initiation japanese}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@documentlanguage C1 japanese_shift_jis.texi:l6
   |global_command_number:{1}
   |text_arg:{ja}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:ja}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
 *normal_command@node C1 japanese_shift_jis.texi:l8 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C9 japanese_shift_jis.texi:l9 {GNU LilyPond --- 学習マニュアル}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:GNU LilyPond --- 学習マニュアル}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@copying C7 japanese_shift_jis.texi:l11
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *paragraph C3
    {normal_text:Copyright }
    *normal_command@copyright C1 japanese_shift_jis.texi:l12
     *argument C2
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
    {normal_text: 1999--2008 著作者一同\\n}
   {empty_line:\\n}
   *paragraph C2
    *normal_command@emph C1 japanese_shift_jis.texi:l14
     *argument C5
      {ignorable_delimiter:{}
      {normal_text:The translation of the following copyright notice is provided\\n}
      {normal_text:for courtesy to non-English speakers, but only the notice in English\\n}
      {normal_text:legally counts.}
      {ignorable_delimiter:}}
    {normal_text:\\n}
   {empty_line:\\n}
   *paragraph C2
    *normal_command@emph C1 japanese_shift_jis.texi:l18
     *argument C4
      {ignorable_delimiter:{}
      {normal_text:以下は英語を話さない人々のための著作権についての注意書きです。しかしながら、\\n}
      {normal_text:英語で書かれた注意書きだけが法的に有効です。}
      {ignorable_delimiter:}}
    {normal_text:\\n}
   *normal_command@end C1 japanese_shift_jis.texi:l20
   |text_arg:{copying}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:copying}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:これは GNU LilyPond バージョン \\n}
  {empty_line:\\n}
  *normal_command@menu C4 japanese_shift_jis.texi:l25
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 japanese_shift_jis.texi:l26
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{Preface}
     {normal_text:Preface}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 japanese_shift_jis.texi:l27
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{Introduction}
     {normal_text:Introduction}
    {normal_text:::                   }
    *menu_entry_description C1
     *preformatted C1
      {normal_text:LilyPond とは何なのか、なぜ LilyPond を使うのか、どうやって LilyPond を使うのか\\n}
   *normal_command@end C1 japanese_shift_jis.texi:l28
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C1 japanese_shift_jis.texi:l30 {Preface}
 |node_number:{2}
 |target_identifier:{Preface}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Preface}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C5 japanese_shift_jis.texi:l31 {Preface}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Preface}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:それは 1995 年のある日の EJE (Eindhoven Youth Orchestra) のリハーサル中のできごとでした − ある変わり者のバイオリン奏者であるジャンは同じく変わり者のフレンチホルン奏者のハン-ウェンに彼がかかわっている新しい大きなプロジェクトのことを話しました。それは音楽を出版するための自動化されたシステムです (正確には、それは MPP − MusiXTeX のプリプロセッサです)。それを聞いてハン-ウェンはすぐに楽譜からいくつかの部分をプリントアウトしたいと思い、彼はそのためのソフトウェアを探し始め、すぐにその虜になってしまいました。それが MPP の終わりを決定付けました。多くの哲学的考察を含み白熱した email の交換の後、ハン-ウェンは 1996 年に LilyPond の製作を開始しました。この時、ジャンはハン-ウェンの新しいプロジェクトに引きずり込まれました。\\n}
  {empty_line:\\n}
  {empty_line:\\n}
 *normal_command@node C1 japanese_shift_jis.texi:l36 {Introduction}
 |node_number:{3}
 |target_identifier:{Introduction}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Introduction}
    {ignorable_leading_space:\\n}
 *normal_command@chapter C4 japanese_shift_jis.texi:l37 {Introduction}
 |section_heading_number:{2}
 |section_level:{1}
 |section_number:{3}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Introduction}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:この章では読者に LilyPond とこのドキュメントについての紹介を行います。\\n}
  {empty_line:\\n}
 *normal_command@bye C1
  *argument C1
   {ignorable_leading_space:\\n}
';


$result_texis{'japanese_shift_jis'} = '\\input texinfo @c -*- coding: utf-8; mode: texinfo; -*-
@documentencoding shift_jis
@setfilename japanese_shift_jis.info
@settitle GNU LilyPond -- Manuel d\'initiation japanese

@documentlanguage ja

@node Top
@top GNU LilyPond --- 学習マニュアル

@copying
Copyright @copyright{} 1999--2008 著作者一同

@emph{The translation of the following copyright notice is provided
for courtesy to non-English speakers, but only the notice in English
legally counts.}

@emph{以下は英語を話さない人々のための著作権についての注意書きです。しかしながら、
英語で書かれた注意書きだけが法的に有効です。}
@end copying


これは GNU LilyPond バージョン 

@menu
* Preface::
* Introduction::                   LilyPond とは何なのか、なぜ LilyPond を使うのか、どうやって LilyPond を使うのか
@end menu

@node Preface
@chapter Preface

それは 1995 年のある日の EJE (Eindhoven Youth Orchestra) のリハーサル中のできごとでした − ある変わり者のバイオリン奏者であるジャンは同じく変わり者のフレンチホルン奏者のハン-ウェンに彼がかかわっている新しい大きなプロジェクトのことを話しました。それは音楽を出版するための自動化されたシステムです (正確には、それは MPP − MusiXTeX のプリプロセッサです)。それを聞いてハン-ウェンはすぐに楽譜からいくつかの部分をプリントアウトしたいと思い、彼はそのためのソフトウェアを探し始め、すぐにその虜になってしまいました。それが MPP の終わりを決定付けました。多くの哲学的考察を含み白熱した email の交換の後、ハン-ウェンは 1996 年に LilyPond の製作を開始しました。この時、ジャンはハン-ウェンの新しいプロジェクトに引きずり込まれました。


@node Introduction
@chapter Introduction

この章では読者に LilyPond とこのドキュメントについての紹介を行います。

@bye
';


$result_texts{'japanese_shift_jis'} = '

GNU LilyPond -- 学習マニュアル
******************************



これは GNU LilyPond バージョン 

* Preface::
* Introduction::                   LilyPond とは何なのか、なぜ LilyPond を使うのか、どうやって LilyPond を使うのか

1 Preface
*********

それは 1995 年のある日の EJE (Eindhoven Youth Orchestra) のリハーサル中のできごとでした − ある変わり者のバイオリン奏者であるジャンは同じく変わり者のフレンチホルン奏者のハン-ウェンに彼がかかわっている新しい大きなプロジェクトのことを話しました。それは音楽を出版するための自動化されたシステムです (正確には、それは MPP − MusiXTeX のプリプロセッサです)。それを聞いてハン-ウェンはすぐに楽譜からいくつかの部分をプリントアウトしたいと思い、彼はそのためのソフトウェアを探し始め、すぐにその虜になってしまいました。それが MPP の終わりを決定付けました。多くの哲学的考察を含み白熱した email の交換の後、ハン-ウェンは 1996 年に LilyPond の製作を開始しました。この時、ジャンはハン-ウェンの新しいプロジェクトに引きずり込まれました。


2 Introduction
**************

この章では読者に LilyPond とこのドキュメントについての紹介を行います。

';

$result_errors{'japanese_shift_jis'} = '* W japanese_shift_jis.texi:l2|encoding `shift_jis\' is not a canonical texinfo encoding
 warning: encoding `shift_jis\' is not a canonical texinfo encoding

';

$result_nodes_list{'japanese_shift_jis'} = '1|Top
 associated_section: GNU LilyPond --- 学習マニュアル
 associated_title_command: GNU LilyPond --- 学習マニュアル
 menus:
  Preface
  Introduction
 node_directions:
  next->Preface
2|Preface
 associated_section: 1 Preface
 associated_title_command: 1 Preface
 node_directions:
  next->Introduction
  prev->Top
  up->Top
3|Introduction
 associated_section: 2 Introduction
 associated_title_command: 2 Introduction
 node_directions:
  prev->Preface
  up->Top
';

$result_sections_list{'japanese_shift_jis'} = '1|GNU LilyPond --- 学習マニュアル
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->Preface
 section_children:
  1|Preface
  2|Introduction
2|Preface
 associated_anchor_command: Preface
 associated_node: Preface
 section_directions:
  next->Introduction
  up->GNU LilyPond --- 学習マニュアル
 toplevel_directions:
  next->Introduction
  prev->GNU LilyPond --- 学習マニュアル
  up->GNU LilyPond --- 学習マニュアル
3|Introduction
 associated_anchor_command: Introduction
 associated_node: Introduction
 section_directions:
  prev->Preface
  up->GNU LilyPond --- 学習マニュアル
 toplevel_directions:
  prev->Preface
  up->GNU LilyPond --- 学習マニュアル
';

$result_sectioning_root{'japanese_shift_jis'} = 'level: -1
list:
 1|GNU LilyPond --- 学習マニュアル
';

$result_headings_list{'japanese_shift_jis'} = '';

1;
