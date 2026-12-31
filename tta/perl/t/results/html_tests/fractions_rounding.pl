use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'fractions_rounding'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@multitable C3 l1
  |max_columns:{4}
   *arguments_line C1
    *line_arg C2
     {ignorable_leading_space: }
     *normal_command@columnfractions C1 l1
     |misc_args:A{.19|.30|.29|.22}
      *line_arg C3
       {ignorable_leading_space: }
       {normal_text:.19 .30 .29 .22}
       {ignorable_space_after:\\n}
   *multitable_body C2
    *row C4
    |row_number:{1}
     *normal_command@item C2 l2
     |cell_number:{1}
      {ignorable_leading_space: }
      *paragraph C1
       {normal_text:In contents            }
     *normal_command@tab C2 l2
     |cell_number:{2}
      {ignorable_leading_space: }
      *paragraph C1
       {normal_text:In contents                  }
     *normal_command@tab C2 l2
     |cell_number:{3}
      {ignorable_leading_space: }
      *paragraph C1
       {normal_text:In contents           }
     *normal_command@tab C2 l2
     |cell_number:{4}
      {ignorable_leading_space: }
      *paragraph C1
       {normal_text:Not in contents\\n}
    *row C4
    |row_number:{2}
     *normal_command@item C2 l3
     |cell_number:{1}
      {ignorable_leading_space: }
      *paragraph C2
       *normal_command@code C1 l3
        *brace_arg C4
         {ignorable_delimiter:{}
         *normal_command@@
         {normal_text:chapter}
         {ignorable_delimiter:}}
       {normal_text:       }
     *normal_command@tab C2 l3
     |cell_number:{2}
      {ignorable_leading_space: }
      *paragraph C2
       *normal_command@code C1 l3
        *brace_arg C4
         {ignorable_delimiter:{}
         *normal_command@@
         {normal_text:unnumbered}
         {ignorable_delimiter:}}
       {normal_text:          }
     *normal_command@tab C2 l3
     |cell_number:{3}
      {ignorable_leading_space: }
      *paragraph C2
       *normal_command@code C1 l3
        *brace_arg C4
         {ignorable_delimiter:{}
         *normal_command@@
         {normal_text:appendix}
         {ignorable_delimiter:}}
       {normal_text: }
     *normal_command@tab C2 l3
     |cell_number:{4}
      {ignorable_leading_space: }
      *paragraph C2
       *normal_command@code C1 l3
        *brace_arg C4
         {ignorable_delimiter:{}
         *normal_command@@
         {normal_text:chapheading}
         {ignorable_delimiter:}}
       {normal_text:\\n}
   *normal_command@end C1 l4
   |text_arg:{multitable}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:multitable}
     {ignorable_space_after:\\n}
';


$result_texis{'fractions_rounding'} = '@multitable @columnfractions .19 .30 .29 .22
@item In contents            @tab In contents                  @tab In contents           @tab Not in contents
@item @code{@@chapter}       @tab @code{@@unnumbered}          @tab @code{@@appendix} @tab @code{@@chapheading}
@end multitable
';


$result_texts{'fractions_rounding'} = 'In contents            In contents                  In contents           Not in contents
@chapter       @unnumbered          @appendix @chapheading
';

$result_errors{'fractions_rounding'} = '';

$result_nodes_list{'fractions_rounding'} = '';

$result_sections_list{'fractions_rounding'} = '';

$result_sectioning_root{'fractions_rounding'} = '';

$result_headings_list{'fractions_rounding'} = '';


$result_converted{'html'}->{'fractions_rounding'} = '<!DOCTYPE html>
<html>
<!-- Created by texinfo, https://www.gnu.org/software/texinfo/ -->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>Untitled Document</title>

<meta name="description" content="Untitled Document">
<meta name="keywords" content="Untitled Document">
<meta name="resource-type" content="document">
<meta name="distribution" content="global">
<meta name="viewport" content="width=device-width,initial-scale=1">



</head>

<body>
<table class="multitable">
<tbody><tr><td width="19%">In contents</td><td width="30%">In contents</td><td width="29%">In contents</td><td width="22%">Not in contents</td></tr>
<tr><td width="19%"><code class="code">@chapter</code></td><td width="30%"><code class="code">@unnumbered</code></td><td width="29%"><code class="code">@appendix</code></td><td width="22%"><code class="code">@chapheading</code></td></tr>
</tbody>
</table>



</body>
</html>
';

$result_converted_errors{'html'}->{'fractions_rounding'} = '* W |must specify a title with a title command or @top
 warning: must specify a title with a title command or @top

';

1;
