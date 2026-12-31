use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'punctuation_and_upper_case_commands_utf8'} = '*document_root C1
 *before_node_section C4
  *preamble C1
   *normal_command@documentencoding C1 l1
   |global_command_number:{1}
   |input_encoding_name:{utf-8}
   |text_arg:{utf-8}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:utf-8}
     {ignorable_space_after:\\n}
  *paragraph C18
   *normal_command@var C1 l2
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:aaa}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@var C1 l2
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@~ C1 l2
      *following_arg C1
       {normal_text:e}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@var C1 l2
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@aa C1 l2
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@var C1 l3
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:AAA}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@var C1 l3
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@~ C1 l3
      *following_arg C1
       {normal_text:E}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@var C1 l3
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@AA C1 l3
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@var C1 l4
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:double AAA}
     {ignorable_delimiter:}}
   {normal_text:.  }
   *normal_command@var C1 l4
    *brace_arg C4
     {ignorable_delimiter:{}
     {normal_text:double }
     *normal_command@~ C1 l4
      *following_arg C1
       {normal_text:E}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@var C1 l4
    *brace_arg C4
     {ignorable_delimiter:{}
     {normal_text:double }
     *normal_command@AA C1 l4
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:.  End.\\n}
  {empty_line:\\n}
  *paragraph C18
   *normal_command@sc C1 l6
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:aaa}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@sc C1 l6
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@~ C1 l6
      *following_arg C1
       {normal_text:e}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@sc C1 l6
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@aa C1 l6
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@sc C1 l7
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:AAA}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@sc C1 l7
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@~ C1 l7
      *following_arg C1
       {normal_text:E}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@sc C1 l7
    *brace_arg C3
     {ignorable_delimiter:{}
     *normal_command@AA C1 l7
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@sc C1 l8
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:double AAA}
     {ignorable_delimiter:}}
   {normal_text:.  }
   *normal_command@sc C1 l8
    *brace_arg C4
     {ignorable_delimiter:{}
     {normal_text:double }
     *normal_command@~ C1 l8
      *following_arg C1
       {normal_text:E}
     {ignorable_delimiter:}}
   {normal_text:. }
   *normal_command@sc C1 l8
    *brace_arg C4
     {ignorable_delimiter:{}
     {normal_text:double }
     *normal_command@AA C1 l8
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:.  End.\\n}
';


$result_texis{'punctuation_and_upper_case_commands_utf8'} = '@documentencoding utf-8
@var{aaa}. @var{@~e}. @var{@aa{}}.
@var{AAA}. @var{@~E}. @var{@AA{}}.
@var{double AAA}.  @var{double @~E}. @var{double @AA{}}.  End.

@sc{aaa}. @sc{@~e}. @sc{@aa{}}.
@sc{AAA}. @sc{@~E}. @sc{@AA{}}.
@sc{double AAA}.  @sc{double @~E}. @sc{double @AA{}}.  End.
';


$result_texts{'punctuation_and_upper_case_commands_utf8'} = 'aaa. e~. aa.
AAA. E~. AA.
double AAA.  double E~. double AA.  End.

AAA. E~. AA.
AAA. E~. AA.
DOUBLE AAA.  DOUBLE E~. DOUBLE AA.  End.
';

$result_errors{'punctuation_and_upper_case_commands_utf8'} = '';

$result_nodes_list{'punctuation_and_upper_case_commands_utf8'} = '';

$result_sections_list{'punctuation_and_upper_case_commands_utf8'} = '';

$result_sectioning_root{'punctuation_and_upper_case_commands_utf8'} = '';

$result_headings_list{'punctuation_and_upper_case_commands_utf8'} = '';


$result_converted{'plaintext'}->{'punctuation_and_upper_case_commands_utf8'} = 'AAA.  Ẽ.  Å.  AAA.  Ẽ.  Å.  DOUBLE AAA.  DOUBLE Ẽ.  DOUBLE Å.  End.

   AAA.  Ẽ.  Å.  AAA. Ẽ. Å. DOUBLE AAA. DOUBLE Ẽ. DOUBLE Å. End.
';

1;
