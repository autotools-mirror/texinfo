use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'inlineifsetifclearspaces'} = '*document_root C1
 *before_node_section C10
  *preamble
  *paragraph C2
   *normal_command@inlineifclear C2 l1
   |inline_index:{1}
    *argument C5
     {ignorable_space:\\n}
     {ignorable_delimiter:{}
     {ignorable_space: }
     {normal_text:aaa}
     {ignorable_space: }
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_space: }
     {normal_text:iclear first }
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@inlineifset C2 l4
    *argument C5
     {ignorable_space:\\n}
     {ignorable_delimiter:{}
     {ignorable_space: }
     {normal_text:aaa}
     {ignorable_space: }
    *elided_brace_command_arg C3
     {ignorable_delimiter:,}
     {raw: ifset first }
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *normal_command@set C1
   *argument C3
    {ignorable_space: }
    {raw:aaa}
    {ignorable_space:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@inlineifclear C2 l9
    *argument C5
     {ignorable_space: }
     {ignorable_delimiter:{}
     {ignorable_space: }
     {normal_text:aaa}
     {ignorable_space: }
    *elided_brace_command_arg C3
     {ignorable_delimiter:,}
     {raw: ifclear second }
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@inlineifset C2 l11
   |inline_index:{1}
    *argument C5
     {ignorable_space: }
     {ignorable_delimiter:{}
     {ignorable_space: }
     {normal_text:aaa}
     {ignorable_space: }
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_space: }
     {normal_text:ifset second }
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'inlineifsetifclearspaces'} = '@inlineifclear
{ aaa , iclear first }.

@inlineifset
{ aaa , ifset first }.

@set aaa

@inlineifclear { aaa , ifclear second }.

@inlineifset { aaa , ifset second }.
';


$result_texts{'inlineifsetifclearspaces'} = 'iclear first .

.


.

ifset second .
';

$result_errors{'inlineifsetifclearspaces'} = '* W l1|command `@inlineifclear\' must not be followed by new line
 warning: command `@inlineifclear\' must not be followed by new line

* W l4|command `@inlineifset\' must not be followed by new line
 warning: command `@inlineifset\' must not be followed by new line

';

$result_nodes_list{'inlineifsetifclearspaces'} = '';

$result_sections_list{'inlineifsetifclearspaces'} = '';

$result_sectioning_root{'inlineifsetifclearspaces'} = '';

$result_headings_list{'inlineifsetifclearspaces'} = '';


$result_converted{'plaintext'}->{'inlineifsetifclearspaces'} = 'iclear first .

   .

   .

   ifset second .
';


$result_converted{'html_text'}->{'inlineifsetifclearspaces'} = '<p>iclear first .
</p>
<p>.
</p>

<p>.
</p>
<p>ifset second .
</p>';


$result_converted{'xml'}->{'inlineifsetifclearspaces'} = '<para><inlineifclear><inlineifclearformat>
 aaa </inlineifclearformat><inlineifclearcontent> iclear first </inlineifclearcontent></inlineifclear>.
</para>
<para><inlineifset><inlineifsetformat>
 aaa </inlineifsetformat><inlineifsetcontent> ifset first </inlineifsetcontent></inlineifset>.
</para>
<set> aaa</set>

<para><inlineifclear><inlineifclearformat>  aaa </inlineifclearformat><inlineifclearcontent> ifclear second </inlineifclearcontent></inlineifclear>.
</para>
<para><inlineifset><inlineifsetformat>  aaa </inlineifsetformat><inlineifsetcontent> ifset second </inlineifsetcontent></inlineifset>.
</para>';


$result_converted{'docbook'}->{'inlineifsetifclearspaces'} = '<para>iclear first .
</para>
<para>.
</para>

<para>.
</para>
<para>ifset second .
</para>';


$result_converted{'latex_text'}->{'inlineifsetifclearspaces'} = '\\begin{document}
iclear first .

.


.

ifset second .
';

1;
