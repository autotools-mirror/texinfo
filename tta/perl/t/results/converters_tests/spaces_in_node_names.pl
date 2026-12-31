use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'spaces_in_node_names'} = '*document_root C5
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
    *menu_entry_node C3
    |node_content:A{0|2}
    |normalized_target:{chap-}
     {normal_text:chap}
     *normal_command@ 
     *normal_command@ 
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 l5
    {normal_text:* }
    *menu_entry_node C2
    |node_content:A{0|1}
    |normalized_target:{b-}
     {normal_text:b}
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
    *menu_entry_node C2
    |node_content:A{0|1}
    |normalized_target:{c-}
     {normal_text:c}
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
 *normal_command@node C2 l9 {chap@ @ }
 |node_number:{2}
 |target_identifier:{chap-}
  *arguments_line C1
   *argument C5
    {ignorable_leading_space: }
    {normal_text:chap}
    *normal_command@ 
    *normal_command@ 
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C2 l11 {b@verb{:  :}}
 |node_number:{3}
 |target_identifier:{b-}
  *arguments_line C1
   *argument C4
    {ignorable_leading_space: }
    {normal_text:b}
    *normal_command@verb C1 l11
     *argument C5
      {ignorable_delimiter:{}
      {ignorable_delimiter::}
      {raw:  }
      {ignorable_delimiter::}
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C7 l13 {c@w{  }}
 |node_number:{4}
 |target_identifier:{c-}
  *arguments_line C1
   *argument C4
    {ignorable_leading_space: }
    {normal_text:c}
    *normal_command@w C1 l13
     *argument C3
      {ignorable_delimiter:{}
      {normal_text:  }
      {ignorable_delimiter:}}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 l15
    *argument C5
    |node_content:A{1|3}
    |normalized_target:{chap-}
     {ignorable_delimiter:{}
     {normal_text:chap}
     *normal_command@ 
     *normal_command@ 
     {ignorable_delimiter:}}
   {normal_text:\\n}
  {empty_line:\\n}
  *paragraph C2
   *normal_command@ref C1 l17
    *argument C4
    |node_content:A{1|2}
    |normalized_target:{b-}
     {ignorable_delimiter:{}
     {normal_text:b}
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
    *argument C4
    |node_content:A{1|2}
    |normalized_target:{c-}
     {ignorable_delimiter:{}
     {normal_text:c}
     *normal_command@w C1 l19
      *argument C3
       {ignorable_delimiter:{}
       {normal_text:  }
       {ignorable_delimiter:}}
     {ignorable_delimiter:}}
   {normal_text:\\n}
';


$result_texis{'spaces_in_node_names'} = '@node Top

@menu
* chap@ @ ::
* b@verb{:  :}::
* c@ ::
@end menu

@node chap@ @ 

@node b@verb{:  :}

@node c@w{  }

@ref{chap@ @ }

@ref{b@verb{:  :}}

@ref{c@w{  }}
';


$result_texts{'spaces_in_node_names'} = '
* chap  ::
* b  ::
* c ::




chap  

b  

c  
';

$result_errors{'spaces_in_node_names'} = '* W l11|@verb should not appear on @node line
 warning: @verb should not appear on @node line

* W l17|@verb should not appear anywhere inside @ref
 warning: @verb should not appear anywhere inside @ref

* W l6|@menu entry node name `c@ \' different from node name `c@w{  }\'
 warning: @menu entry node name `c@ \' different from node name `c@w{  }\'

';

$result_nodes_list{'spaces_in_node_names'} = '1|Top
 menus:
  chap@ @ 
  b@verb{:  :}
  c@ 
 node_directions:
  next->chap@ @ 
2|chap@ @ 
 node_directions:
  next->b@verb{:  :}
  prev->Top
  up->Top
3|b@verb{:  :}
 node_directions:
  next->c@w{  }
  prev->chap@ @ 
  up->Top
4|c@w{  }
 node_directions:
  prev->b@verb{:  :}
  up->Top
';

$result_sections_list{'spaces_in_node_names'} = '';

$result_sectioning_root{'spaces_in_node_names'} = '';

$result_headings_list{'spaces_in_node_names'} = '';


$result_converted{'plaintext'}->{'spaces_in_node_names'} = 'chap  

   b  

   c 
';


$result_converted{'html_text'}->{'spaces_in_node_names'} = '<h1 class="node" id="Top"><span>Top<a class="copiable-link" href="#Top"> &para;</a></span></h1>


<hr>
<h4 class="node" id="chap-"><span>chap&nbsp;&nbsp;<a class="copiable-link" href="#chap-"> &para;</a></span></h4>

<hr>
<h4 class="node" id="b-"><span>b<code class="verb">&nbsp;&nbsp;</code><a class="copiable-link" href="#b-"> &para;</a></span></h4>

<hr>
<h4 class="node" id="c-"><span>c&nbsp;<!-- /@w --><a class="copiable-link" href="#c-"> &para;</a></span></h4>

<p><a class="ref" href="#chap-">chap&nbsp;&nbsp;</a>
</p>
<p><a class="ref" href="#b-">b<code class="verb">&nbsp;&nbsp;</code></a>
</p>
<p><a class="ref" href="#c-">c&nbsp;<!-- /@w --></a>
</p>';


$result_converted{'xml'}->{'spaces_in_node_names'} = '<node identifier="Top"><nodename> Top</nodename><nodenext automatic="on"> chap<spacecmd type="spc"/><spacecmd type="spc"/></nodenext></node>

<menu endspaces=" ">
<menuentry>* <menunode>chap<spacecmd type="spc"/><spacecmd type="spc"/></menunode>::<menudescription><pre xml:space="preserve">
</pre></menudescription></menuentry><menuentry>* <menunode>b<verb delimiter=":">  </verb></menunode>::<menudescription><pre xml:space="preserve">
</pre></menudescription></menuentry><menuentry>* <menunode>c<spacecmd type="spc"/></menunode>::<menudescription><pre xml:space="preserve">
</pre></menudescription></menuentry></menu>

<node identifier="chap-"><nodename> chap<spacecmd type="spc"/><spacecmd type="spc"/></nodename><nodenext automatic="on"> b<verb delimiter=":">  </verb></nodenext><nodeprev automatic="on"> Top</nodeprev><nodeup automatic="on"> Top</nodeup></node>

<node identifier="b-"><nodename> b<verb delimiter=":">  </verb></nodename><nodenext automatic="on"> c<w>  </w></nodenext><nodeprev automatic="on"> chap<spacecmd type="spc"/><spacecmd type="spc"/></nodeprev><nodeup automatic="on"> Top</nodeup></node>

<node identifier="c-"><nodename> c<w>  </w></nodename><nodeprev automatic="on"> b<verb delimiter=":">  </verb></nodeprev><nodeup automatic="on"> Top</nodeup></node>

<para><ref label="chap-"><xrefnodename>chap<spacecmd type="spc"/><spacecmd type="spc"/></xrefnodename></ref>
</para>
<para><ref label="b-"><xrefnodename>b<verb delimiter=":">  </verb></xrefnodename></ref>
</para>
<para><ref label="c-"><xrefnodename>c<w>  </w></xrefnodename></ref>
</para>';


$result_converted{'docbook'}->{'spaces_in_node_names'} = '<anchor id="chap-"/>

<anchor id="b-"/>

<anchor id="c-"/>

<para><link linkend="chap-">chap&#160;&#160;</link>
</para>
<para><link linkend="b-">b<literal>  </literal></link>
</para>
<para><link linkend="c-">c&amp;#160;<!-- /@w --></link>
</para>';


$result_converted{'latex_text'}->{'spaces_in_node_names'} = '\\begin{document}
\\label{anchor:Top}%
\\label{anchor:chap-}%

\\label{anchor:b-}%

\\label{anchor:c-}%

\\hyperref[anchor:chap-]{[chap\\ {}\\ {}], page~\\pageref*{anchor:chap-}}

\\hyperref[anchor:b-]{[b\\verb:  :], page~\\pageref*{anchor:b-}}

\\hyperref[anchor:c-]{[c\\hbox{  }], page~\\pageref*{anchor:c-}}
';


$result_converted{'info'}->{'spaces_in_node_names'} = Encode::encode('utf-8', 'This is , produced from .


File: ,  Node: Top,  Next: chap  ,  Up: (dir)

* Menu:

* chap  ::
* b  ::
* c ::


File: ,  Node: chap  ,  Next: b  ,  Prev: Top,  Up: Top


File: ,  Node: b  ,  Next: c ,  Prev: chap  ,  Up: Top


File: ,  Node: c ,  Prev: b  ,  Up: Top

*note chap  ::

   *note b  ::

   *note c ::


Tag Table:
Node: Top27
Node: chap  112
Node: b  171
Node: c 229

End Tag Table


Local Variables:
coding: utf-8
End:
');

1;
