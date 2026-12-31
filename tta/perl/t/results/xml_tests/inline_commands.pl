use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'inline_commands'} = '*document_root C1
 *before_node_section C6
  *preamble
  *paragraph C4
   *normal_command@inlineraw C2 l1
   |inline_index:{1}
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:xml}
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:<sc>xml inlineraw</sc>}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@inlineraw C2 l2
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:html}
    *elided_brace_command_arg C3
     {ignorable_delimiter:,}
     {raw: <code>html</code>}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C4
   *normal_command@inlinefmt C2 l4
   |inline_index:{1}
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:xml}
    *argument C5
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     *normal_command@env C1 l4
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:inlinefmt}
       {ignorable_delimiter:}}
     {normal_text:, xml}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@inlinefmt C2 l5
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:html}
    *elided_brace_command_arg C3
     {ignorable_delimiter:,}
     {raw: @env{inlinefmt}, html}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C4
   *normal_command@inlinefmtifelse C3 l7
   |inline_index:{1}
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:xml}
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:xml }
     *normal_command@code C1 l7
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:inlinefmtifelse}
       {ignorable_delimiter:}}
    *elided_brace_command_arg C3
     {ignorable_delimiter:,}
     {raw: else xml}
     {ignorable_delimiter:}}
   {normal_text:\\n}
   *normal_command@inlinefmtifelse C3 l8
   |inline_index:{2}
    *argument C2
     {ignorable_delimiter:{}
     {normal_text:html}
    *elided_brace_command_arg C2
     {ignorable_delimiter:,}
     {raw: html @var{inlinefmtifelse}}
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:else html}
     {ignorable_delimiter:}}
   {normal_text:\\n}
';


$result_texis{'inline_commands'} = '@inlineraw{xml, <sc>xml inlineraw</sc>}
@inlineraw{html, <code>html</code>}

@inlinefmt{xml, @env{inlinefmt}, xml}
@inlinefmt{html, @env{inlinefmt}, html}

@inlinefmtifelse{xml, xml @code{inlinefmtifelse}, else xml}
@inlinefmtifelse{html, html @var{inlinefmtifelse}, else html}
';


$result_texts{'inline_commands'} = '<sc>xml inlineraw</sc>


inlinefmt, xml


xml inlinefmtifelse
else html
';

$result_errors{'inline_commands'} = '';

$result_nodes_list{'inline_commands'} = '';

$result_sections_list{'inline_commands'} = '';

$result_sectioning_root{'inline_commands'} = '';

$result_headings_list{'inline_commands'} = '';


$result_converted{'xml'}->{'inline_commands'} = '<para><inlineraw><inlinerawformat>xml</inlinerawformat><inlinerawcontent> &lt;sc&gt;xml inlineraw&lt;/sc&gt;</inlinerawcontent></inlineraw>
<inlineraw><inlinerawformat>html</inlinerawformat><inlinerawcontent> &lt;code&gt;html&lt;/code&gt;</inlinerawcontent></inlineraw>
</para>
<para><inlinefmt><inlinefmtformat>xml</inlinefmtformat><inlinefmtcontent> <env>inlinefmt</env>, xml</inlinefmtcontent></inlinefmt>
<inlinefmt><inlinefmtformat>html</inlinefmtformat><inlinefmtcontent> @env{inlinefmt}, html</inlinefmtcontent></inlinefmt>
</para>
<para><inlinefmtifelse><inlinefmtifelseformat>xml</inlinefmtifelseformat><inlinefmtifelsecontentif> xml <code>inlinefmtifelse</code></inlinefmtifelsecontentif><inlinefmtifelsecontentelse> else xml</inlinefmtifelsecontentelse></inlinefmtifelse>
<inlinefmtifelse><inlinefmtifelseformat>html</inlinefmtifelseformat><inlinefmtifelsecontentif> html @var{inlinefmtifelse}</inlinefmtifelsecontentif><inlinefmtifelsecontentelse> else html</inlinefmtifelsecontentelse></inlinefmtifelse>
</para>';

1;
