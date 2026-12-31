use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'documentdescription'} = '*document_root C2
 *before_node_section C1
  *preamble C2
   *normal_command@documentdescription C3 l1
    *arguments_line C1
     *line_arg C1
      {ignorable_leading_space:\\n}
    *paragraph C15
     {normal_text:in }
     *normal_command@code C1 l2
      *brace_arg C3
       {ignorable_delimiter:{}
       {normal_text:documentdescri---ption}
       {ignorable_delimiter:}}
     {normal_text: --- }
     *normal_command@bullet C1 l2
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@enddots C1 l2
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@verb C1 l2
      *brace_arg C5
       {ignorable_delimiter:{}
       {ignorable_delimiter::}
       {raw:"verb}
       {ignorable_delimiter::}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@aa C1 l2
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@^ C1 l2
      *brace_arg C3
       {ignorable_delimiter:{}
       *normal_command@dotless C1 l2
        *brace_arg C3
         {ignorable_delimiter:{}
         {normal_text:i}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {normal_text: }
     *normal_command@email C1 l2
      *brace_arg C4
       {ignorable_delimiter:{}
       *normal_command@code C1 l2
        *brace_arg C3
         {ignorable_delimiter:{}
         {normal_text:some}
         {ignorable_delimiter:}}
       {normal_text:body}
       {ignorable_delimiter:}}
     {normal_text:\\n}
    *normal_command@end C1 l3
    |text_arg:{documentdescription}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:documentdescription}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
 *normal_command@top C1 l5 {top}
 |section_level:{0}
 |section_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:top}
    {ignorable_space_after:\\n}
';


$result_texis{'documentdescription'} = '@documentdescription
in @code{documentdescri---ption} --- @bullet{} @enddots{} @verb{:"verb:} @aa{} @^{@dotless{i}} @email{@code{some}body}
@end documentdescription

@top top
';


$result_texts{'documentdescription'} = '
top
***
';

$result_errors{'documentdescription'} = '';

$result_nodes_list{'documentdescription'} = '';

$result_sections_list{'documentdescription'} = '1|top
';

$result_sectioning_root{'documentdescription'} = 'level: -1
list:
 1|top
';

$result_headings_list{'documentdescription'} = '';


$result_converted{'html'}->{'documentdescription'} = '<!DOCTYPE html>
<html>
<!-- Created by texinfo, https://www.gnu.org/software/texinfo/ -->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>top</title>

<meta name="description" content="in documentdescri---ption &mdash; &bull; ... &quot;verb &aring; &icirc; somebody (somebody)">
<meta name="keywords" content="top">
<meta name="resource-type" content="document">
<meta name="distribution" content="global">
<meta name="viewport" content="width=device-width,initial-scale=1">

<style type="text/css">
a.copiable-link {visibility: hidden; text-decoration: none; line-height: 0em}
span:hover a.copiable-link {visibility: visible}
</style>


</head>

<body>

<div class="top-level-extent" id="Top">
<h1 class="top"><span>top<a class="copiable-link" href="#Top"> &para;</a></span></h1>
</div>



</body>
</html>
';

1;
