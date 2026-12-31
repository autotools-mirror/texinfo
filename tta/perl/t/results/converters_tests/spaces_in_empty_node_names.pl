use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'spaces_in_empty_node_names'} = '*document_root C5
 *before_node_section C1
  *preamble
 *normal_command@node C4 l1 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@menu C5 l3
   *arguments_line C1
    *argument C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 l4
    {normal_text:* }
    *menu_entry_node C2
    |node_content:A{0|1}
    |normalized_target:{-}
     *normal_command@ 
     *normal_command@ 
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l5
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{-}
     *normal_command@verb C1 l5
      *argument C5
       {ignorable_delimiter:{}
       {ignorable_delimiter::}
       {raw:  }
       {ignorable_delimiter::}
       {ignorable_delimiter:}}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l6
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{-}
     *normal_command@ 
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *normal_command@end C1 l7
   |text_arg:{menu}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C2 l9 {@ @ }
  *arguments_line C1
   *argument C4
    {ignorable_leading_space: }
    *normal_command@ 
    *normal_command@ 
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C2 l11 {@verb{:  :}}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    *normal_command@verb C1 l11
     *argument C5
      {ignorable_delimiter:{}
      {ignorable_delimiter::}
      {raw:  }
      {ignorable_delimiter::}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C7 l13 {@w{  }}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    *normal_command@w C1 l13
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:  }
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 l15
    *argument C4
    |node_content:A{1|2}
    |normalized_target:{-}
     {ignorable_delimiter:{}
     *normal_command@ 
     *normal_command@ 
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 l17
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{-}
     {ignorable_delimiter:{}
     *normal_command@verb C1 l17
      *argument C5
       {ignorable_delimiter:{}
       {ignorable_delimiter::}
       {raw:  }
       {ignorable_delimiter::}
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 l19
    *argument C3
    |node_content:A{1|1}
    |normalized_target:{-}
     {ignorable_delimiter:{}
     *normal_command@w C1 l19
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:  }
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
';


$result_texis{'spaces_in_empty_node_names'} = '@node Top

@menu
* @ @ ::
* @verb{:  :}::
* @ ::
@end menu

@node @ @ 

@node @verb{:  :}

@node @w{  }

@ref{@ @ }

@ref{@verb{:  :}}

@ref{@w{  }}
';


$result_texts{'spaces_in_empty_node_names'} = '
*   ::
*   ::
*  ::




  

  

  
';

$result_errors{'spaces_in_empty_node_names'} = '* E l9|empty node name after expansion `@ @ \'
 empty node name after expansion `@ @ \'

* W l11|@verb should not appear on @node line
 warning: @verb should not appear on @node line

* E l11|empty node name after expansion `@verb{:  :}\'
 empty node name after expansion `@verb{:  :}\'

* E l13|empty node name after expansion `@w{  }\'
 empty node name after expansion `@w{  }\'

* W l17|@verb should not appear anywhere inside @ref
 warning: @verb should not appear anywhere inside @ref

* E l15|@ref reference to nonexistent node `@ @ \'
 @ref reference to nonexistent node `@ @ \'

* E l17|@ref reference to nonexistent node `@verb{:  :}\'
 @ref reference to nonexistent node `@verb{:  :}\'

* E l19|@ref reference to nonexistent node `@w{  }\'
 @ref reference to nonexistent node `@w{  }\'

* E l4|@menu reference to nonexistent node `@ @ \'
 @menu reference to nonexistent node `@ @ \'

* E l5|@menu reference to nonexistent node `@verb{:  :}\'
 @menu reference to nonexistent node `@verb{:  :}\'

* E l6|@menu reference to nonexistent node `@ \'
 @menu reference to nonexistent node `@ \'

';

$result_nodes_list{'spaces_in_empty_node_names'} = '1|Top
 menus:
  @ @ 
  @verb{:  :}
  @ 
';

$result_sections_list{'spaces_in_empty_node_names'} = '';

$result_sectioning_root{'spaces_in_empty_node_names'} = '';

$result_headings_list{'spaces_in_empty_node_names'} = '';


$result_converted{'plaintext'}->{'spaces_in_empty_node_names'} = '  

     

    
';


$result_converted{'html_text'}->{'spaces_in_empty_node_names'} = '<h1 class="node" id="Top"><span>Top<a class="copiable-link" href="#Top"> &para;</a></span></h1>





<p>&lsquo;&nbsp;&nbsp;&rsquo;
</p>
<p>&lsquo;<code class="verb">&nbsp;&nbsp;</code>&rsquo;
</p>
<p>&lsquo;&nbsp;<!-- /@w -->&rsquo;
</p>';


$result_converted{'xml'}->{'spaces_in_empty_node_names'} = '<node identifier="Top"><nodename> Top</nodename></node>

<menu endspaces=" ">
<menuentry>* <menunode><spacecmd type="spc"/><spacecmd type="spc"/></menunode>::<menudescription><pre xml:space="preserve">
</pre></menudescription></menuentry><menuentry>* <menunode><verb delimiter=":">  </verb></menunode>::<menudescription><pre xml:space="preserve">
</pre></menudescription></menuentry><menuentry>* <menunode><spacecmd type="spc"/></menunode>::<menudescription><pre xml:space="preserve">
</pre></menudescription></menuentry></menu>

<node identifier=""><nodename></nodename></node>

<node identifier=""><nodename></nodename></node>

<node identifier=""><nodename></nodename></node>

<para><ref label="-"><xrefnodename><spacecmd type="spc"/><spacecmd type="spc"/></xrefnodename></ref>
</para>
<para><ref label="-"><xrefnodename><verb delimiter=":">  </verb></xrefnodename></ref>
</para>
<para><ref label="-"><xrefnodename><w>  </w></xrefnodename></ref>
</para>';


$result_converted{'docbook'}->{'spaces_in_empty_node_names'} = '


<para><link linkend="-">&#160;&#160;</link>
</para>
<para><link linkend="-"><literal>  </literal></link>
</para>
<para><link linkend="-">&amp;#160;<!-- /@w --></link>
</para>';


$result_converted{'latex_text'}->{'spaces_in_empty_node_names'} = '\\begin{document}
\\label{anchor:Top}%
\\label{anchor:-}%

\\label{anchor:-}%

\\label{anchor:-}%

\\ {}\\ {}

\\verb:  :

\\hbox{  }
';


$result_converted{'info'}->{'spaces_in_empty_node_names'} = Encode::encode('utf-8', 'This is , produced from .


File: ,  Node: Top,  Up: (dir)

* Menu:

*   ::
*   ::
*  ::

*note   ::

   *note   ::

   *note  ::


Tag Table:
Node: Top27

End Tag Table


Local Variables:
coding: utf-8
End:
');

1;
