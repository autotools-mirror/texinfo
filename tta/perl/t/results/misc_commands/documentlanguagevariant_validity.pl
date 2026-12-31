use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'documentlanguagevariant_validity'} = '*document_root C1
 *before_node_section C1
  *preamble C9
   *normal_command@documentlanguagevariant C2 l1
   |global_command_number:{1}
    *argument C2
     {ignorable_leading_space: }
     {normal_text:a%v}
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:1606nict}
     {ignorable_leading_space:\\n}
   *normal_command@documentlanguagevariant C1 l2
   |global_command_number:{2}
    *argument C4
     {ignorable_leading_space: }
     {normal_text:1901}
     *normal_command@code C1 l2
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:something}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@documentlanguagevariant C1 l3
   |global_command_number:{3}
    *argument C4
     {ignorable_leading_space: }
     {normal_text:1959acad}
     *normal_command@^ C1 l3
      *argument C1
       {normal_text:e}
     {ignorable_leading_space:\\n}
   *normal_command@documentlanguagevariant C1 l4
   |global_command_number:{4}
    *argument C4
     {ignorable_leading_space: }
     {normal_text:unknown}
     *normal_command@TeX C1 l4
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@documentlanguagevariant C2 l5
   |global_command_number:{5}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:1694acad}
     {ignorable_leading_space: }
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:a b}
     {ignorable_leading_space:\\n}
   *normal_command@documentlanguagevariant C2 l6
   |global_command_number:{6}
    *argument C2
     {ignorable_leading_space: }
     {normal_text:abl1943 s}
    *argument C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:!l}
     {ignorable_leading_space:\\n}
   *normal_command@documentlanguagevariant C1 l7
   |global_command_number:{7}
    *argument C3
     {ignorable_leading_space: }
     *normal_command@TeX C1 l7
      *argument C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_leading_space:\\n}
   *normal_command@documentlanguagevariant C1 l8
   |global_command_number:{8}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:aùbc}
     {ignorable_leading_space:\\n}
   *normal_command@documentlanguagevariant C1 l9
   |global_command_number:{9}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:M让}
     {ignorable_leading_space:\\n}
';


$result_texis{'documentlanguagevariant_validity'} = '@documentlanguagevariant a%v, 1606nict
@documentlanguagevariant 1901@code{something}
@documentlanguagevariant 1959acad@^e
@documentlanguagevariant unknown@TeX{}
@documentlanguagevariant 1694acad , a b
@documentlanguagevariant abl1943 s, !l
@documentlanguagevariant @TeX{}
@documentlanguagevariant aùbc
@documentlanguagevariant M让
';


$result_texts{'documentlanguagevariant_validity'} = '';

$result_errors{'documentlanguagevariant_validity'} = '* W l1|bad number 1 argument to @documentlanguagevariant
 warning: bad number 1 argument to @documentlanguagevariant

* W l2|@code should not appear in @documentlanguagevariant
 warning: @code should not appear in @documentlanguagevariant

* W l2|superfluous content in number 1 argument to @documentlanguagevariant
 warning: superfluous content in number 1 argument to @documentlanguagevariant

* W l3|superfluous content in number 1 argument to @documentlanguagevariant
 warning: superfluous content in number 1 argument to @documentlanguagevariant

* W l4|superfluous content in number 1 argument to @documentlanguagevariant
 warning: superfluous content in number 1 argument to @documentlanguagevariant

* W l4|unknown language variant: `unknown\'
 warning: unknown language variant: `unknown\'

* W l5|bad number 2 argument to @documentlanguagevariant
 warning: bad number 2 argument to @documentlanguagevariant

* W l6|bad number 1 argument to @documentlanguagevariant
 warning: bad number 1 argument to @documentlanguagevariant

* W l6|bad number 2 argument to @documentlanguagevariant
 warning: bad number 2 argument to @documentlanguagevariant

* W l7|superfluous content in number 1 argument to @documentlanguagevariant
 warning: superfluous content in number 1 argument to @documentlanguagevariant

* W l8|bad number 1 argument to @documentlanguagevariant
 warning: bad number 1 argument to @documentlanguagevariant

* W l9|bad number 1 argument to @documentlanguagevariant
 warning: bad number 1 argument to @documentlanguagevariant

';

$result_nodes_list{'documentlanguagevariant_validity'} = '';

$result_sections_list{'documentlanguagevariant_validity'} = '';

$result_sectioning_root{'documentlanguagevariant_validity'} = '';

$result_headings_list{'documentlanguagevariant_validity'} = '';

1;
