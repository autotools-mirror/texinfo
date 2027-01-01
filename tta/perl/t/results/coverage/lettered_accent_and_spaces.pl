use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'lettered_accent_and_spaces'} = '*document_root C1
 *before_node_section C17
  *preamble
  *paragraph C2
   *normal_command@ringaccent C1 l1
    *argument C2
     {ignorable_space:    }
     {normal_text:a}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ringaccent C1 l3
    *argument C4
     {ignorable_space:\\n}
     {ignorable_delimiter:{}
     {normal_text:a}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ringaccent C1 l6
    *argument C2
     {ignorable_space:\\n}
     {normal_text:a}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ringaccent C1 l9
    *argument C2
     {ignorable_space:\\n  }
     {normal_text:a}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@^ C1 l12
    *argument C2
     {ignorable_space: }
     {normal_text:a}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@^ C1 l14
    *argument C2
     {ignorable_space:\\n}
     {normal_text:a}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@^ C1 l17
    *argument C2
     {ignorable_space:\\n }
     {normal_text:a}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@^ C1 l20
    *argument C4
     {ignorable_space: }
     {ignorable_delimiter:{}
     {normal_text:a\\n}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
';


$result_texis{'lettered_accent_and_spaces'} = '@ringaccent    a

@ringaccent
{a}

@ringaccent
a

@ringaccent
  a

@^ a

@^
a

@^
 a

@^ {a
}

';


$result_texts{'lettered_accent_and_spaces'} = 'a*

a*

a*

a*

a^

a^

a^

a
^

';

$result_errors{'lettered_accent_and_spaces'} = '* W l3|command `@ringaccent\' must not be followed by new line
 warning: command `@ringaccent\' must not be followed by new line

* W l6|command `@ringaccent\' must not be followed by new line
 warning: command `@ringaccent\' must not be followed by new line

* W l9|command `@ringaccent\' must not be followed by new line
 warning: command `@ringaccent\' must not be followed by new line

* W l14|command `@^\' must not be followed by new line
 warning: command `@^\' must not be followed by new line

* W l17|command `@^\' must not be followed by new line
 warning: command `@^\' must not be followed by new line

';

$result_nodes_list{'lettered_accent_and_spaces'} = '';

$result_sections_list{'lettered_accent_and_spaces'} = '';

$result_sectioning_root{'lettered_accent_and_spaces'} = '';

$result_headings_list{'lettered_accent_and_spaces'} = '';


$result_converted{'plaintext'}->{'lettered_accent_and_spaces'} = 'å

   å

   å

   å

   â

   â

   â

   a ̂

';


$result_converted{'html_text'}->{'lettered_accent_and_spaces'} = '<p>&aring;
</p>
<p>&aring;
</p>
<p>&aring;
</p>
<p>&aring;
</p>
<p>&acirc;
</p>
<p>&acirc;
</p>
<p>&acirc;
</p>
<p>a
&#770;
</p>
';


$result_converted{'xml'}->{'lettered_accent_and_spaces'} = '<para><accent type="ring" bracketed="off">    a</accent>
</para>
<para><accent type="ring">
a</accent>
</para>
<para><accent type="ring" bracketed="off">
a</accent>
</para>
<para><accent type="ring" bracketed="off">
  a</accent>
</para>
<para><accent type="circ" bracketed="off"> a</accent>
</para>
<para><accent type="circ" bracketed="off">
a</accent>
</para>
<para><accent type="circ" bracketed="off">
 a</accent>
</para>
<para><accent type="circ"> a
</accent>
</para>
';


$result_converted{'latex_text'}->{'lettered_accent_and_spaces'} = '\\begin{document}
\\r{a}

\\r{a}

\\r{a}

\\r{a}

\\^{a}

\\^{a}

\\^{a}

\\^{a
}

';


$result_converted{'docbook'}->{'lettered_accent_and_spaces'} = '<para>&#229;
</para>
<para>&#229;
</para>
<para>&#229;
</para>
<para>&#229;
</para>
<para>&#226;
</para>
<para>&#226;
</para>
<para>&#226;
</para>
<para>a
&#770;
</para>
';

1;
