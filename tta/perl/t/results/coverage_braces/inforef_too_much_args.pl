use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'inforef_too_much_args'} = '*document_root C2
 *before_node_section C1
  *preamble
 *normal_command@node C3 l1 {chapter}
 |node_number:{1}
 |target_identifier:{chapter}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:chapter}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@inforef C3 l3
    *brace_arg C2
    |node_content:A{1|1}
     {ignorable_delimiter:{}
     {normal_text:chapter}
    *brace_arg C3
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:cross ref name}
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:file name, spurious arg}
     {ignorable_delimiter:}}
   {normal_text:\\n}
';


$result_texis{'inforef_too_much_args'} = '@node chapter

@inforef{chapter, cross ref name, file name, spurious arg}
';


$result_texts{'inforef_too_much_args'} = '
chapter
';

$result_errors{'inforef_too_much_args'} = '* W l3|@inforef is obsolete
 warning: @inforef is obsolete

';

$result_nodes_list{'inforef_too_much_args'} = '1|chapter
';

$result_sections_list{'inforef_too_much_args'} = '';

$result_sectioning_root{'inforef_too_much_args'} = '';

$result_headings_list{'inforef_too_much_args'} = '';


$result_converted{'plaintext'}->{'inforef_too_much_args'} = 'See cross ref name: (file name, spurious arg)chapter
';


$result_converted{'html_text'}->{'inforef_too_much_args'} = '<h4 class="node" id="chapter"><span>chapter<a class="copiable-link" href="#chapter"> &para;</a></span></h4>

<p>See <a data-manual="file name, spurious arg" href="file%20name%2c%20spurious%20arg.html#chapter">cross ref name</a>
</p>';


$result_converted{'latex_text'}->{'inforef_too_much_args'} = '\\begin{document}
\\label{anchor:chapter}%

Section ``chapter\'\' in \\texttt{file name,\\ spurious arg}
';


$result_converted{'docbook'}->{'inforef_too_much_args'} = '<anchor id="chapter"/>

<para>See section &#8220;cross ref name&#8221; in <filename>file name, spurious arg</filename>
</para>';

1;
