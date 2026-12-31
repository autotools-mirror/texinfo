use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'inlinefmtifelse_with_commands'} = '*document_root C1
 *before_node_section C12
  *preamble
  *paragraph C2
   *normal_command@inlinefmtifelse C3 l1
   |inline_index:{2}
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:html}
    *elided_brace_command_arg C2
     {ignorable_delimiter:,}
     {raw:if @code{html}}
    *argument C4
     {ignorable_delimiter:,}
     {normal_text:else }
     *normal_command@code C1 l1
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:html}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@inlinefmtifelse C3 l3
   |inline_index:{2}
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:plaintext}
    *elided_brace_command_arg C2
     {ignorable_delimiter:,}
     {raw:if @emph{plaintext}}
    *argument C4
     {ignorable_delimiter:,}
     {normal_text:else }
     *normal_command@emph C1 l3
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:plaintext}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@inlinefmtifelse C3 l5
   |inline_index:{2}
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:xml}
    *elided_brace_command_arg C2
     {ignorable_delimiter:,}
     {raw:if xml @env{second} arg}
    *argument C5
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:xml }
     *normal_command@env C1 l5
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:else}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@inlinefmtifelse C3 l7
   |inline_index:{2}
    *argument C4
     {ignorable_delimiter:{}
     {ignorable_leading_space: }
     {normal_text:docbook}
     {ignorable_leading_space: }
    *elided_brace_command_arg C2
     {ignorable_delimiter:,}
     {raw: if docbook @string{spaces} }
    *argument C6
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:else }
     *normal_command@strong C1 l7
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:docbook spaces}
       {ignorable_delimiter:}}
     {normal_text: }
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@inlinefmtifelse C3 l9
   |inline_index:{2}
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:tex}
    *elided_brace_command_arg C2
     {ignorable_delimiter:,}
     {raw:if @var{tex}}
    *argument C4
     {ignorable_delimiter:,}
     *normal_command@var C1 l9
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:else}
       {ignorable_delimiter:}}
     {normal_text: tex}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@inlinefmtifelse C3 l11
   |inline_index:{2}
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:latex}
    *elided_brace_command_arg C2
     {ignorable_delimiter:,}
     {raw:if @sc{latex}}
    *argument C4
     {ignorable_delimiter:,}
     *normal_command@sc C1 l11
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:else}
       {ignorable_delimiter:}}
     {normal_text: latex}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'inlinefmtifelse_with_commands'} = '@inlinefmtifelse{html,if @code{html},else @code{html}}.

@inlinefmtifelse{plaintext,if @emph{plaintext},else @emph{plaintext}}.

@inlinefmtifelse{xml,if xml @env{second} arg, xml @env{else}}.

@inlinefmtifelse{ docbook , if docbook @string{spaces} , else @strong{docbook spaces} }.

@inlinefmtifelse{tex,if @var{tex},@var{else} tex}.

@inlinefmtifelse{latex,if @sc{latex},@sc{else} latex}.
';


$result_texts{'inlinefmtifelse_with_commands'} = 'else html.

else plaintext.

xml else.

else docbook spaces .

else tex.

ELSE latex.
';

$result_errors{'inlinefmtifelse_with_commands'} = '';

$result_nodes_list{'inlinefmtifelse_with_commands'} = '';

$result_sections_list{'inlinefmtifelse_with_commands'} = '';

$result_sectioning_root{'inlinefmtifelse_with_commands'} = '';

$result_headings_list{'inlinefmtifelse_with_commands'} = '';


$result_converted{'plaintext'}->{'inlinefmtifelse_with_commands'} = 'else ‘html’.

   if @emph{plaintext}.

   xml ‘else’.

   else *docbook spaces* .

   ELSE tex.

   ELSE latex.
';


$result_converted{'html_text'}->{'inlinefmtifelse_with_commands'} = '<p>if @code{html}.
</p>
<p>else <em class="emph">plaintext</em>.
</p>
<p>xml <code class="env">else</code>.
</p>
<p>else <strong class="strong">docbook spaces</strong> .
</p>
<p><var class="var">else</var> tex.
</p>
<p><small class="sc">ELSE</small> latex.
</p>';


$result_converted{'xml'}->{'inlinefmtifelse_with_commands'} = '<para><inlinefmtifelse><inlinefmtifelseformat>html</inlinefmtifelseformat><inlinefmtifelsecontentif>if @code{html}</inlinefmtifelsecontentif><inlinefmtifelsecontentelse>else <code>html</code></inlinefmtifelsecontentelse></inlinefmtifelse>.
</para>
<para><inlinefmtifelse><inlinefmtifelseformat>plaintext</inlinefmtifelseformat><inlinefmtifelsecontentif>if @emph{plaintext}</inlinefmtifelsecontentif><inlinefmtifelsecontentelse>else <emph>plaintext</emph></inlinefmtifelsecontentelse></inlinefmtifelse>.
</para>
<para><inlinefmtifelse><inlinefmtifelseformat>xml</inlinefmtifelseformat><inlinefmtifelsecontentif>if xml @env{second} arg</inlinefmtifelsecontentif><inlinefmtifelsecontentelse> xml <env>else</env></inlinefmtifelsecontentelse></inlinefmtifelse>.
</para>
<para><inlinefmtifelse><inlinefmtifelseformat> docbook </inlinefmtifelseformat><inlinefmtifelsecontentif> if docbook @string{spaces} </inlinefmtifelsecontentif><inlinefmtifelsecontentelse> else <strong>docbook spaces</strong> </inlinefmtifelsecontentelse></inlinefmtifelse>.
</para>
<para><inlinefmtifelse><inlinefmtifelseformat>tex</inlinefmtifelseformat><inlinefmtifelsecontentif>if @var{tex}</inlinefmtifelsecontentif><inlinefmtifelsecontentelse><var>else</var> tex</inlinefmtifelsecontentelse></inlinefmtifelse>.
</para>
<para><inlinefmtifelse><inlinefmtifelseformat>latex</inlinefmtifelseformat><inlinefmtifelsecontentif>if @sc{latex}</inlinefmtifelsecontentif><inlinefmtifelsecontentelse><sc>else</sc> latex</inlinefmtifelsecontentelse></inlinefmtifelse>.
</para>';


$result_converted{'docbook'}->{'inlinefmtifelse_with_commands'} = '<para>else <literal>html</literal>.
</para>
<para>else <emphasis>plaintext</emphasis>.
</para>
<para>xml <envar>else</envar>.
</para>
<para> if docbook @string{spaces} .
</para>
<para><replaceable>else</replaceable> tex.
</para>
<para>ELSE latex.
</para>';


$result_converted{'latex_text'}->{'inlinefmtifelse_with_commands'} = '\\begin{document}
else \\texttt{html}.

else \\emph{plaintext}.

xml \\texttt{else}.

else \\textbf{docbook spaces} .

\\Texinfocommandstyletextvar{else} tex.

if @sc\\{latex\\}.
';

1;
