use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'nested_code_commands'} = '*document_root C1
 *before_node_section C6
  *preamble
  *paragraph C16
   *normal_command@code C1 l1
    *argument C4
     {ignorable_delimiter:{}
     {normal_text:aA }
     *normal_command@kbd C1 l1
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:fg}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@code C1 l2
    *argument C4
     {ignorable_delimiter:{}
     {normal_text:cc }
     *normal_command@code C1 l2
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:gg}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
   *normal_command@command C1 l3
    *argument C4
     {ignorable_delimiter:{}
     {normal_text:in command }
     *normal_command@kbd C1 l3
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:fg}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@code C1 l4
    *argument C4
     {ignorable_delimiter:{}
     {normal_text:in code }
     *normal_command@command C1 l4
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:in command}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@samp C1 l5
    *argument C4
     {ignorable_delimiter:{}
     {normal_text:in samp }
     *normal_command@code C1 l5
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:in code}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@code C1 l6
    *argument C4
     {ignorable_delimiter:{}
     {normal_text:in code }
     *normal_command@samp C1 l6
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:in samp}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@var C1 l7
    *argument C4
     {ignorable_delimiter:{}
     {normal_text:in var }
     *normal_command@code C1 l7
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:in code}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@code C1 l8
    *argument C4
     {ignorable_delimiter:{}
     {normal_text:in code }
     *normal_command@var C1 l8
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:in var}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *normal_command@example C3 l10
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C18
    *normal_command@code C1 l11
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:in code}
      {ignorable_delimiter:}}
    {normal_text:\\n}
    *normal_command@code C1 l12
     *argument C4
      {ignorable_delimiter:{}
      {normal_text:aA }
      *normal_command@kbd C1 l12
       *argument C3
        {ignorable_delimiter:{}
        {normal_text:fg}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text:\\n}
    *normal_command@kbd C1 l13
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:hh}
      {ignorable_delimiter:}}
    {normal_text:\\n}
    *normal_command@command C1 l14
     *argument C4
      {ignorable_delimiter:{}
      {normal_text:in command }
      *normal_command@kbd C1 l14
       *argument C3
        {ignorable_delimiter:{}
        {normal_text:fg}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text:\\n}
    *normal_command@code C1 l15
     *argument C4
      {ignorable_delimiter:{}
      {normal_text:in code }
      *normal_command@command C1 l15
       *argument C3
        {ignorable_delimiter:{}
        {normal_text:in command}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text:\\n}
    *normal_command@samp C1 l16
     *argument C4
      {ignorable_delimiter:{}
      {normal_text:in samp }
      *normal_command@code C1 l16
       *argument C3
        {ignorable_delimiter:{}
        {normal_text:in code}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text:\\n}
    *normal_command@code C1 l17
     *argument C4
      {ignorable_delimiter:{}
      {normal_text:in code }
      *normal_command@samp C1 l17
       *argument C3
        {ignorable_delimiter:{}
        {normal_text:in samp}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text:\\n}
    *normal_command@var C1 l18
     *argument C4
      {ignorable_delimiter:{}
      {normal_text:in var }
      *normal_command@code C1 l18
       *argument C3
        {ignorable_delimiter:{}
        {normal_text:in code}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text:\\n}
    *normal_command@code C1 l19
     *argument C4
      {ignorable_delimiter:{}
      {normal_text:in code }
      *normal_command@var C1 l19
       *argument C3
        {ignorable_delimiter:{}
        {normal_text:in var}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text:\\n}
   *normal_command@end C1 l20
   |text_arg:{example}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:example}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@display C3 l22
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *preformatted C16
    *normal_command@kbd C1 l23
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:in disp}
      {ignorable_delimiter:}}
    {normal_text:\\n}
    *normal_command@code C1 l24
     *argument C4
      {ignorable_delimiter:{}
      {normal_text:aA }
      *normal_command@kbd C1 l24
       *argument C3
        {ignorable_delimiter:{}
        {normal_text:fg}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text:\\n}
    *normal_command@command C1 l25
     *argument C4
      {ignorable_delimiter:{}
      {normal_text:in command }
      *normal_command@kbd C1 l25
       *argument C3
        {ignorable_delimiter:{}
        {normal_text:fg}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text:\\n}
    *normal_command@code C1 l26
     *argument C4
      {ignorable_delimiter:{}
      {normal_text:in code }
      *normal_command@command C1 l26
       *argument C3
        {ignorable_delimiter:{}
        {normal_text:in command}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text:\\n}
    *normal_command@samp C1 l27
     *argument C4
      {ignorable_delimiter:{}
      {normal_text:in samp }
      *normal_command@code C1 l27
       *argument C3
        {ignorable_delimiter:{}
        {normal_text:in code}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text:\\n}
    *normal_command@code C1 l28
     *argument C4
      {ignorable_delimiter:{}
      {normal_text:in code }
      *normal_command@samp C1 l28
       *argument C3
        {ignorable_delimiter:{}
        {normal_text:in samp}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text:\\n}
    *normal_command@var C1 l29
     *argument C4
      {ignorable_delimiter:{}
      {normal_text:in var }
      *normal_command@code C1 l29
       *argument C3
        {ignorable_delimiter:{}
        {normal_text:in code}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text:\\n}
    *normal_command@code C1 l30
     *argument C4
      {ignorable_delimiter:{}
      {normal_text:in code }
      *normal_command@var C1 l30
       *argument C3
        {ignorable_delimiter:{}
        {normal_text:in var}
        {ignorable_delimiter:}}
      {ignorable_delimiter:}}
    {normal_text:\\n}
   *normal_command@end C1 l31
   |text_arg:{display}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:display}
     {ignorable_leading_space:\\n}
';


$result_texis{'nested_code_commands'} = '@code{aA @kbd{fg}}.
@code{cc @code{gg}}.
@command{in command @kbd{fg}}
@code{in code @command{in command}}
@samp{in samp @code{in code}}
@code{in code @samp{in samp}}
@var{in var @code{in code}}
@code{in code @var{in var}}

@example
@code{in code}
@code{aA @kbd{fg}}
@kbd{hh}
@command{in command @kbd{fg}}
@code{in code @command{in command}}
@samp{in samp @code{in code}}
@code{in code @samp{in samp}}
@var{in var @code{in code}}
@code{in code @var{in var}}
@end example

@display
@kbd{in disp}
@code{aA @kbd{fg}}
@command{in command @kbd{fg}}
@code{in code @command{in command}}
@samp{in samp @code{in code}}
@code{in code @samp{in samp}}
@var{in var @code{in code}}
@code{in code @var{in var}}
@end display
';


$result_texts{'nested_code_commands'} = 'aA fg.
cc gg.
in command fg
in code in command
in samp in code
in code in samp
in var in code
in code in var

in code
aA fg
hh
in command fg
in code in command
in samp in code
in code in samp
in var in code
in code in var

in disp
aA fg
in command fg
in code in command
in samp in code
in code in samp
in var in code
in code in var
';

$result_errors{'nested_code_commands'} = '';

$result_nodes_list{'nested_code_commands'} = '';

$result_sections_list{'nested_code_commands'} = '';

$result_sectioning_root{'nested_code_commands'} = '';

$result_headings_list{'nested_code_commands'} = '';


$result_converted{'plaintext'}->{'nested_code_commands'} = '‘aA fg’.  ‘cc gg’.  ‘in command fg’ ‘in code in command’ ‘in samp ‘in
code’’ ‘in code ‘in samp’’ IN VAR ‘IN CODE’ ‘in code IN VAR’

     in code
     aA fg
     hh
     in command fg
     in code in command
     ‘in samp in code’
     in code ‘in samp’
     IN VAR IN CODE
     in code IN VAR

     ‘in disp’
     ‘aA fg’
     ‘in command fg’
     ‘in code in command’
     ‘in samp ‘in code’’
     ‘in code ‘in samp’’
     IN VAR ‘IN CODE’
     ‘in code IN VAR’
';

1;
