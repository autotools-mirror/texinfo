use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'heading_in_quotation'} = '*document_root C1
 *before_node_section C2
  *preamble
  *normal_command@quotation C5 l1
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@heading C1 l3
   |global_command_number:{1}
   |heading_number:{1}
    *argument C6
     {ignorable_leading_space: }
     {normal_text:in quotation }
     *normal_command@@
     {normal_text: }
     *normal_command@emph C1 l3
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:heading}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@end C1 l5
   |text_arg:{quotation}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:quotation}
     {ignorable_leading_space:\\n}
';


$result_texis{'heading_in_quotation'} = '@quotation

@heading in quotation @@ @emph{heading}

@end quotation
';


$result_texts{'heading_in_quotation'} = '
in quotation @ heading
======================

';

$result_errors{'heading_in_quotation'} = '';

$result_nodes_list{'heading_in_quotation'} = '';

$result_sections_list{'heading_in_quotation'} = '';

$result_sectioning_root{'heading_in_quotation'} = '';

$result_headings_list{'heading_in_quotation'} = '1|in quotation @@ @emph{heading}
';


$result_converted{'plaintext'}->{'heading_in_quotation'} = '     in quotation @ _heading_
     ========================

';


$result_converted{'html'}->{'heading_in_quotation'} = '<!DOCTYPE html>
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

<style type="text/css">
a.copiable-link {visibility: hidden; text-decoration: none; line-height: 0em}
span:hover a.copiable-link {visibility: visible}
</style>


</head>

<body>
<blockquote class="quotation">

<h3 class="heading" id="in-quotation-_0040-heading"><span>in quotation @ <em class="emph">heading</em><a class="copiable-link" href="#in-quotation-_0040-heading"> &para;</a></span></h3>

</blockquote>



</body>
</html>
';

$result_converted_errors{'html'}->{'heading_in_quotation'} = '* W |must specify a title with a title command or @top
 warning: must specify a title with a title command or @top

';

1;
