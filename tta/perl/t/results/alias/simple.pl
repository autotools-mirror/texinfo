use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'simple'} = '*document_root C1
 *before_node_section C4
  *preamble C4
   *normal_command@alias C1 l1
   |misc_args:A{myalias|code}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:myalias = code}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@alias C1 l3
   |misc_args:A{o-theralias|verb}
    *line_arg C4
     {ignorable_leading_space: }
     {normal_text:o-theralias=verb}
     {ignorable_space_after: }
     *normal_command@c C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:comment}
       {ignorable_space_after:\\n}
   {empty_line:\\n}
  *paragraph C3
   {normal_text:Should be code: }
   *normal_command@code C1 l5
   |alias_of:{myalias}
    *brace_arg C3
     {ignorable_delimiter:{}
     {normal_text:code}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C3
   {normal_text:Should be verb: }
   *normal_command@verb C1 l7
   |alias_of:{o-theralias}
    *brace_arg C5
     {ignorable_delimiter:{}
     {ignorable_delimiter:!}
     {raw:verb}
     {ignorable_delimiter:!}
     {ignorable_delimiter:}}
   {normal_text:\\n}
';


$result_texis{'simple'} = '@alias myalias = code

@alias o-theralias=verb @c comment

Should be code: @code{code}

Should be verb: @verb{!verb!}
';


$result_texts{'simple'} = '

Should be code: code

Should be verb: verb
';

$result_errors{'simple'} = '';

$result_nodes_list{'simple'} = '';

$result_sections_list{'simple'} = '';

$result_sectioning_root{'simple'} = '';

$result_headings_list{'simple'} = '';

1;
