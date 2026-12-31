use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'recursive_alias'} = '*document_root C1
 *before_node_section C4
  *preamble C6
   *normal_command@alias C1 l1
   |misc_args:A{new|strong}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:new = strong}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@alias C1 l3
   |misc_args:A{other|new}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:other = new}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@alias C1 l5
   |misc_args:A{strong|other}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:strong = other}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C2
   *normal_command@strong C1 l7
   |alias_of:{other}
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:aa}
     {ignorable_delimiter:}}
   {normal_text:.\\n}
  {empty_line:\\n}
  *paragraph C1
   {normal_text:bb.\\n}
';


$result_texis{'recursive_alias'} = '@alias new = strong

@alias other = new

@alias strong = other

@strong{aa}.

bb.
';


$result_texts{'recursive_alias'} = '


aa.

bb.
';

$result_errors{'recursive_alias'} = '* W l5|recursive alias definition of strong through other ignored
 warning: recursive alias definition of strong through other ignored

* E l9|unknown command `other\'
 unknown command `other\'

* E l9|misplaced {
 misplaced {

* E l9|misplaced }
 misplaced }

';

$result_nodes_list{'recursive_alias'} = '';

$result_sections_list{'recursive_alias'} = '';

$result_sectioning_root{'recursive_alias'} = '';

$result_headings_list{'recursive_alias'} = '';


$result_converted{'plaintext'}->{'recursive_alias'} = '*aa*.

   bb.
';

1;
