use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'invalid_documentencoding'} = '*document_root C1
 *before_node_section C2
  *preamble C5
   *normal_command@c C1
    *argument C3
     {ignorable_leading_space: }
     {raw:this one is valid}
     {ignorable_leading_space:\\n}
   *normal_command@documentencoding C1 l2
   |global_command_number:{1}
   |text_arg:{us-ascii}
    *argument C4
     {ignorable_leading_space: }
     {normal_text:us-ascii}
     *normal_command@asis C1 l2
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@documentencoding C1 l4
   |global_command_number:{2}
   |text_arg:{latin1}
    *argument C4
     {ignorable_leading_space: }
     {normal_text:latin1}
     *normal_command@asis C1 l4
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:a}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@documentencoding C1 l5
   |global_command_number:{3}
   |text_arg:{YS-ASCII}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:YS-ASCII}
     {ignorable_leading_space:\\n}
  *paragraph C8
   *normal_command@@
   {normal_text:documentencoding }
   *normal_command@documentencoding C1 l6
   |global_command_number:{4}
   |text_arg:{bad encoding name}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:bad encoding name}
     {ignorable_leading_space:\\n}
   *normal_command@documentencoding C1 l7
   |global_command_number:{5}
   |text_arg:{1}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:1}
     {ignorable_leading_space:\\n}
   *normal_command@documentencoding C1 l8
   |global_command_number:{6}
   |text_arg:{%}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:%}
     {ignorable_leading_space:\\n}
   *normal_command@documentencoding C1 l9
   |global_command_number:{7}
   |text_arg:{@}
    *argument C3
     {ignorable_leading_space: }
     *normal_command@@
     {ignorable_leading_space:\\n}
   *normal_command@documentencoding C1 l10
   |global_command_number:{8}
   |text_arg:{AAA}
    *argument C4
     {ignorable_leading_space: }
     {normal_text:AAA}
     *normal_command@TeX C1 l10
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@documentencoding C1 l11
   |global_command_number:{9}
   |text_arg:{BBB}
    *argument C4
     {ignorable_leading_space: }
     {normal_text:BBB}
     *normal_command@\' C1 l11
      *argument C1
       {normal_text:e}
     {ignorable_leading_space:\\n}
';


$result_texis{'invalid_documentencoding'} = '@c this one is valid
@documentencoding us-ascii@asis{}

@documentencoding latin1@asis{a}
@documentencoding YS-ASCII
@@documentencoding @documentencoding bad encoding name
@documentencoding 1
@documentencoding %
@documentencoding @@
@documentencoding AAA@TeX{}
@documentencoding BBB@\'e
';


$result_texts{'invalid_documentencoding'} = '
@documentencoding ';

$result_errors{'invalid_documentencoding'} = '* W l2|@asis should not appear in @documentencoding
 warning: @asis should not appear in @documentencoding

* E l2|bad argument to @documentencoding: us-ascii@asis{}
 bad argument to @documentencoding: us-ascii@asis{}

* W l4|@asis should not appear in @documentencoding
 warning: @asis should not appear in @documentencoding

* E l4|bad argument to @documentencoding: latin1@asis{a}
 bad argument to @documentencoding: latin1@asis{a}

* W l5|encoding `YS-ASCII\' is not a canonical texinfo encoding
 warning: encoding `YS-ASCII\' is not a canonical texinfo encoding

* W l5|unhandled encoding name `YS-ASCII\'
 warning: unhandled encoding name `YS-ASCII\'

* W l6|@documentencoding should only appear at the beginning of a line
 warning: @documentencoding should only appear at the beginning of a line

* W l6|encoding `bad encoding name\' is not a canonical texinfo encoding
 warning: encoding `bad encoding name\' is not a canonical texinfo encoding

* W l6|unhandled encoding name `bad encoding name\'
 warning: unhandled encoding name `bad encoding name\'

* W l7|encoding `1\' is not a canonical texinfo encoding
 warning: encoding `1\' is not a canonical texinfo encoding

* W l7|unhandled encoding name `1\'
 warning: unhandled encoding name `1\'

* W l8|bad encoding name `%\'
 warning: bad encoding name `%\'

* W l9|bad encoding name `@\'
 warning: bad encoding name `@\'

* E l10|bad argument to @documentencoding: AAA@TeX{}
 bad argument to @documentencoding: AAA@TeX{}

* E l11|bad argument to @documentencoding: BBB@\'e
 bad argument to @documentencoding: BBB@\'e

';

$result_nodes_list{'invalid_documentencoding'} = '';

$result_sections_list{'invalid_documentencoding'} = '';

$result_sectioning_root{'invalid_documentencoding'} = '';

$result_headings_list{'invalid_documentencoding'} = '';

1;
