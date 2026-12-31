use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'uref_accented_letter_latin1'} = '*document_root C1
 *before_node_section C2
  *preamble C2
   *normal_command@documentencoding C1 l1
   |global_command_number:{1}
   |input_encoding_name:{iso-8859-1}
   |text_arg:{ISO-8859-1}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:ISO-8859-1}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C2
   *normal_command@uref C1 l3
    *brace_arg C5
     {ignorable_delimiter:{}
     {normal_text:http://example.com/acc_}
     *normal_command@" C1 l3
      *following_arg C1
       {normal_text:a}
     *normal_command@ogonek C1 l3
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:a}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
';


$result_texis{'uref_accented_letter_latin1'} = '@documentencoding ISO-8859-1

@uref{http://example.com/acc_@"a@ogonek{a}}
';


$result_texts{'uref_accented_letter_latin1'} = '
http://example.com/acc_a"a;
';

$result_errors{'uref_accented_letter_latin1'} = '';

$result_nodes_list{'uref_accented_letter_latin1'} = '';

$result_sections_list{'uref_accented_letter_latin1'} = '';

$result_sectioning_root{'uref_accented_letter_latin1'} = '';

$result_headings_list{'uref_accented_letter_latin1'} = '';


$result_converted{'html'}->{'uref_accented_letter_latin1'} = '<!DOCTYPE html>
<html>
<!-- Created by texinfo, https://www.gnu.org/software/texinfo/ -->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=iso-8859-1">
<title>Untitled Document</title>

<meta name="description" content="Untitled Document">
<meta name="keywords" content="Untitled Document">
<meta name="resource-type" content="document">
<meta name="distribution" content="global">
<meta name="viewport" content="width=device-width,initial-scale=1">



</head>

<body>

<p><a class="uref" href="http://example.com/acc_%c3%a4%c4%85">http://example.com/acc_&auml;&#261;</a>
</p>


</body>
</html>
';

$result_converted_errors{'html'}->{'uref_accented_letter_latin1'} = '* W |must specify a title with a title command or @top
 warning: must specify a title with a title command or @top

';

1;
