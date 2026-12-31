use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'alias_of_definfoenclose_before_definfoenclose'} = '*document_root C1
 *before_node_section C2
  *preamble C4
   *normal_command@alias C1 l1
   |misc_args:A{new|phoo}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:new = phoo}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
   *normal_command@definfoenclose C1 l3
   |misc_args:A{phoo|;|:}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:phoo,;,:}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
  *paragraph C2
   *definfoenclose_command@phoo C1 l5
   |alias_of:{new}
   |infoenclose_begin:{;}
   |infoenclose_end:{:}
    *argument C3
     {ignorable_delimiter:{}
     {normal_text:aa}
     {ignorable_delimiter:}}
   {normal_text:\\n}
';


$result_texis{'alias_of_definfoenclose_before_definfoenclose'} = '@alias new = phoo

@definfoenclose phoo,;,:

@phoo{aa}
';


$result_texts{'alias_of_definfoenclose_before_definfoenclose'} = '

aa
';

$result_errors{'alias_of_definfoenclose_before_definfoenclose'} = '* W l3|@definfoenclose is obsolete
 warning: @definfoenclose is obsolete

';

$result_nodes_list{'alias_of_definfoenclose_before_definfoenclose'} = '';

$result_sections_list{'alias_of_definfoenclose_before_definfoenclose'} = '';

$result_sectioning_root{'alias_of_definfoenclose_before_definfoenclose'} = '';

$result_headings_list{'alias_of_definfoenclose_before_definfoenclose'} = '';


$result_converted{'plaintext'}->{'alias_of_definfoenclose_before_definfoenclose'} = ';aa:
';

1;
