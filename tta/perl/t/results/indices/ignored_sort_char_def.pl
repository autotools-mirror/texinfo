use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'ignored_sort_char_def'} = '*document_root C4
 *before_node_section C1
  *preamble C2
   *normal_command@set C1
    *argument C3
     {ignorable_leading_space: }
     {raw:txiindexhyphenignore}
     {ignorable_leading_space:\\n}
   {empty_line:\\n}
 *normal_command@node C1 l3 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_leading_space:\\n}
 *normal_command@top C2 l4
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *argument C1
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
 *normal_command@node C7 l6 {chap}
 |node_isindex:{1}
 |node_number:{2}
 |target_identifier:{chap}
  *arguments_line C1
   *argument C3
    {ignorable_leading_space: }
    {normal_text:chap}
    {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defcv C2 l8
   *arguments_line C1 l8
   |def_command:{defcv}
   |element_node:{chap}
   |index_entry:I{vr,1}
   |index_ignore_chars:{-}
   |original_def_cmdname:{defcv}
    *argument C9
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:-catb}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:-cnamb}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:-namb}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l9
   |text_arg:{defcv}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defcv}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defcv C2 l11
   *arguments_line C1 l11
   |def_command:{defcv}
   |element_node:{chap}
   |index_entry:I{vr,2}
   |index_ignore_chars:{-}
   |original_def_cmdname:{defcv}
    *argument C9
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:catad}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:cnamad}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:namad}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l12
   |text_arg:{defcv}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defcv}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@printindex C1 l14
  |global_command_number:{1}
  |misc_args:A{fn}
   *argument C3
    {ignorable_leading_space: }
    {normal_text:fn}
    {ignorable_leading_space:\\n}
';


$result_texis{'ignored_sort_char_def'} = '@set txiindexhyphenignore

@node Top
@top

@node chap

@defcv -catb -cnamb -namb arg
@end defcv

@defcv catad cnamad namad arg
@end defcv

@printindex fn
';


$result_texts{'ignored_sort_char_def'} = '


-catb of -cnamb: -namb arg

catad of cnamad: namad arg

';

$result_errors{'ignored_sort_char_def'} = '* W l6|node `chap\' not in menu
 warning: node `chap\' not in menu

';

$result_nodes_list{'ignored_sort_char_def'} = '1|Top
 associated_section
 associated_title_command
 node_directions:
  next->chap
2|chap
 node_directions:
  prev->Top
';

$result_sections_list{'ignored_sort_char_def'} = '1
 associated_anchor_command: Top
 associated_node: Top
';

$result_sectioning_root{'ignored_sort_char_def'} = 'level: -1
list:
 1|
';

$result_headings_list{'ignored_sort_char_def'} = '';

$result_indices_sort_strings{'ignored_sort_char_def'} = 'vr:
 namad of cnamad
 namb of cnamb
';


$result_converted{'info'}->{'ignored_sort_char_def'} = Encode::encode('utf-8', 'This is , produced from .


File: ,  Node: Top,  Next: chap,  Up: (dir)


File: ,  Node: chap,  Prev: Top

 -- -catb of -cnamb: -namb arg

 -- catad of cnamad: namad arg


Tag Table:
Node: Top27
Node: chap74

End Tag Table


Local Variables:
coding: utf-8
End:
');

$result_converted_sort_strings{'info'}->{'ignored_sort_char_def'} = 'vr:
 namad of cnamad
 namb of cnamb
';


$result_converted{'plaintext'}->{'ignored_sort_char_def'} = ' -- -catb of -cnamb: -namb arg

 -- catad of cnamad: namad arg

';

$result_converted_sort_strings{'plaintext'}->{'ignored_sort_char_def'} = 'vr:
 namad of cnamad
 namb of cnamb
';


$result_converted{'html_text'}->{'ignored_sort_char_def'} = '
<div class="top-level-extent" id="Top">
<p class="nav-panel">
<span class="nav-button">[<a href="#chap" title="Index" rel="index">Index</a>]</span></p>
<a class="top" id="SEC_Top"></a>
<hr>
<a class="node-id" id="chap"></a><p class="nav-panel">
<span class="nav-button">[<a href="#chap" title="Index" rel="index">Index</a>]</span></p>
<h4 class="node"><span>chap<a class="copiable-link" href="#chap"> &para;</a></span></h4>

<dl class="first-defcv def-block">
<dt class="defcv def-line" id="index-_002dnamb-of-_002dcnamb"><span class="category-def">-catb of <code class="code">-cnamb</code>: </span><span><strong class="def-name">-namb</strong> <var class="def-var-arguments">arg</var><a class="copiable-link" href="#index-_002dnamb-of-_002dcnamb"> &para;</a></span></dt>
</dl>

<dl class="first-defcv def-block">
<dt class="defcv def-line" id="index-namad-of-cnamad"><span class="category-def">catad of <code class="code">cnamad</code>: </span><span><strong class="def-name">namad</strong> <var class="def-var-arguments">arg</var><a class="copiable-link" href="#index-namad-of-cnamad"> &para;</a></span></dt>
</dl>

</div>
';


$result_converted{'xml'}->{'ignored_sort_char_def'} = '<set> txiindexhyphenignore</set>

<node identifier="Top"><nodename> Top</nodename><nodenext automatic="on"> chap</nodenext></node>
<top><sectiontitle></sectiontitle>

</top>
<node identifier="chap"><nodename> chap</nodename><nodeprev automatic="on"> Top</nodeprev></node>

<defcv endspaces=" "><definitionterm><indexterm index="vr" number="1">-namb of -cnamb</indexterm> <defcategory>-catb</defcategory> <defclass>-cnamb</defclass> <defclassvar>-namb</defclassvar> <defparam>arg</defparam></definitionterm>
</defcv>

<defcv endspaces=" "><definitionterm><indexterm index="vr" number="2">namad of cnamad</indexterm> <defcategory>catad</defcategory> <defclass>cnamad</defclass> <defclassvar>namad</defclassvar> <defparam>arg</defparam></definitionterm>
</defcv>

<printindex value="fn" line=" fn"></printindex>
';

1;
