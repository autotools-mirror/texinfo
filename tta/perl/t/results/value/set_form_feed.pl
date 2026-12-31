use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'set_form_feed'} = '*document_root C1
 *before_node_section C2
  *preamble C4
   *normal_command@set C2
    *line_following_arg C2
     {ignorable_leading_space: }
     {raw:gg}
    *line_following_arg C3
     {ignorable_leading_space: \\f }
     {raw:a\\a\\f\\\\}
     {ignorable_space_after:\\n}
   *normal_command@set C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:hh}
     {ignorable_space_after:\\f\\n}
   *normal_command@set C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:ll}
     {ignorable_space_after: \\f\\n}
   {empty_line:\\n}
  *paragraph C2
   *normal_command@code C1 l5
    *brace_arg C3
     {ignorable_delimiter:{}
     >SOURCEMARKS
     >value_expansion<start;1><p:1>{a\\a\\f\\\\}
      >*normal_command@value C1
       >*brace_arg C3
        >{ignorable_delimiter:{}
        >{normal_text:gg}
        >{ignorable_delimiter:}}
     {normal_text:a\\a\\f\\\\. . }
     >SOURCEMARKS
     >value_expansion<end;1><p:7>
     >value_expansion<start;2><p:9>{}
      >*normal_command@value C1
       >*brace_arg C3
        >{ignorable_delimiter:{}
        >{normal_text:hh}
        >{ignorable_delimiter:}}
     >value_expansion<end;2><p:9>
     >value_expansion<start;3><p:11>{}
      >*normal_command@value C1
       >*brace_arg C3
        >{ignorable_delimiter:{}
        >{normal_text:ll}
        >{ignorable_delimiter:}}
     >value_expansion<end;3><p:11>
     {ignorable_delimiter:}}
   {normal_text:.\\n}
';


$result_texis{'set_form_feed'} = '@set gg  a\\a\\f\\\\
@set hh
@set ll 

@code{a\\a\\f\\\\. . }.
';


$result_texts{'set_form_feed'} = '
a\\a\\f\\\\. . .
';

$result_errors{'set_form_feed'} = '';

$result_nodes_list{'set_form_feed'} = '';

$result_sections_list{'set_form_feed'} = '';

$result_sectioning_root{'set_form_feed'} = '';

$result_headings_list{'set_form_feed'} = '';


$result_converted{'xml'}->{'set_form_feed'} = '<set> gg</set><set> hh&formfeed;</set>
<set> ll &formfeed;</set>

<para><code>a\\a\\f\\\\. . </code>.
</para>';

1;
