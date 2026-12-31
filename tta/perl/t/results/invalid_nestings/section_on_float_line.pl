use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'section_on_float_line'} = '*document_root C2
 *before_node_section C2
  *preamble
  *normal_command@float C1 l1
  |float_number:{1}
  |float_type:{t}
  |global_command_number:{1}
  |target_identifier:{l}
   *arguments_line C2
    *argument C2
     {ignorable_leading_space: }
     {normal_text:t}
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:l}
     {ignorable_leading_space: }
 *normal_command@section C1 l1 {first}
 |section_heading_number:{1}
 |section_level:{2}
 |section_number:{1}
 |target_identifier:{first}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:first}
    {ignorable_leading_space:\\n}
';


$result_texis{'section_on_float_line'} = '@float t, l @section first
';


$result_texts{'section_on_float_line'} = 't, l
1 first
=======
';

$result_errors{'section_on_float_line'} = '* W l1|@section should only appear at the beginning of a line
 warning: @section should only appear at the beginning of a line

* W l1|@section should not appear on @float line
 warning: @section should not appear on @float line

* E l1|@section seen before @end float
 @section seen before @end float

';

$result_floats{'section_on_float_line'} = 't: 1
 F1: {l}
';

$result_nodes_list{'section_on_float_line'} = '';

$result_sections_list{'section_on_float_line'} = '1|first
';

$result_sectioning_root{'section_on_float_line'} = 'level: 1
list:
 1|first
';

$result_headings_list{'section_on_float_line'} = '';


$result_converted{'plaintext'}->{'section_on_float_line'} = 't 1

1 first
=======

';


$result_converted{'xml'}->{'section_on_float_line'} = '<float identifier="l" type="t" number="1"><floattype> t</floattype><floatname> l </floatname>
</float>
<section><sectiontitle> first</sectiontitle>
</section>
';

1;
