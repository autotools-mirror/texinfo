use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'characters_and_commands_in_var'} = '*document_root C1
 *before_node_section C8
  *preamble
  *paragraph C8
   *normal_command@var C1 l1
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:aaa}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@var C1 l1
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:dlksfjf ) }
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@var C1 l1
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:(fdfdsfsd}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@var C1 l1
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:sqdq,qdsdsq}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@var C1 l3
    *brace_arg C5
     {ignorable_delimiter:{}
     {normal_text:somethingf  }
     *normal_command@c C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:]}
       {ignorable_space_after:\\n}
     {normal_text:vvar}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@var C1 l6
    *brace_arg C10
     {ignorable_delimiter:{}
     {normal_text:AA}
     *normal_command@, C1 l6
      *following_arg C1
       {normal_text:c}
     {normal_text: }
     *normal_command@u C1 l6
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:r}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@` C1 l6
      *following_arg C1
       {normal_text:e}
     {normal_text: }
     *normal_command@aa C1 l6
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:AAA}
   *normal_command@footnote C1 l8
   |global_command_number:{1}
    *brace_arg C3
     {ignorable_delimiter:{}
     *paragraph C6
      {normal_text:jdhfmqsdf\\n}
      {normal_text:dsf\\n}
      {normal_text:ds }
      *normal_command@var C1 l10
       *brace_arg C3
        {ignorable_delimiter:{}
        {normal_text:rrrr , azeeaz}
        {ignorable_delimiter:}}
      {normal_text:\\n}
      {normal_text:end footnote}
     {ignorable_delimiter:}}
   {normal_text:\\n}
';


$result_texis{'characters_and_commands_in_var'} = '@var{aaa}. @var{dlksfjf ) }. @var{(fdfdsfsd}. @var{sqdq,qdsdsq}.

@var{somethingf  @c ]
vvar}.

@var{AA@,c @u{r} @`e @aa{}}.

AAA@footnote{jdhfmqsdf
dsf
ds @var{rrrr , azeeaz}
end footnote}
';


$result_texts{'characters_and_commands_in_var'} = 'aaa. dlksfjf ) . (fdfdsfsd. sqdq,qdsdsq.

somethingf  vvar.

AAc, r( e` aa.

AAA
';

$result_errors{'characters_and_commands_in_var'} = '';

$result_nodes_list{'characters_and_commands_in_var'} = '';

$result_sections_list{'characters_and_commands_in_var'} = '';

$result_sectioning_root{'characters_and_commands_in_var'} = '';

$result_headings_list{'characters_and_commands_in_var'} = '';


$result_converted{'plaintext'}->{'characters_and_commands_in_var'} = 'AAA.  DLKSFJF ) .  (FDFDSFSD.  SQDQ,QDSDSQ.

   SOMETHINGF VVAR.

   AAÇ R̆ È Å.

   AAA(1)

   ---------- Footnotes ----------

   (1) jdhfmqsdf dsf ds RRRR , AZEEAZ end footnote

';

1;
