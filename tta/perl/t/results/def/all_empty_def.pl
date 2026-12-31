use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'all_empty_def'} = '*document_root C1
 *before_node_section C18
  *preamble
  *normal_command@deffn C2 l1
   *arguments_line C1 l1
   |def_command:{deffn}
   |original_def_cmdname:{deffn}
    *argument C1
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l2
   |text_arg:{deffn}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deffn}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defvr C2 l4
   *arguments_line C1 l4
   |def_command:{defvr}
   |original_def_cmdname:{defvr}
    *argument C1
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l5
   |text_arg:{defvr}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defvr}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypefn C2 l7
   *arguments_line C1 l7
   |def_command:{deftypefn}
   |original_def_cmdname:{deftypefn}
    *argument C1
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l8
   |text_arg:{deftypefn}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deftypefn}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypeop C2 l10
   *arguments_line C1 l10
   |def_command:{deftypeop}
   |original_def_cmdname:{deftypeop}
    *argument C1
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l11
   |text_arg:{deftypeop}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deftypeop}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypevr C2 l13
   *arguments_line C1 l13
   |def_command:{deftypevr}
   |original_def_cmdname:{deftypevr}
    *argument C1
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l14
   |text_arg:{deftypevr}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deftypevr}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defcv C2 l16
   *arguments_line C1 l16
   |def_command:{defcv}
   |original_def_cmdname:{defcv}
    *argument C1
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l17
   |text_arg:{defcv}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defcv}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypecv C2 l19
   *arguments_line C1 l19
   |def_command:{deftypecv}
   |original_def_cmdname:{deftypecv}
    *argument C1
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l20
   |text_arg:{deftypecv}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deftypecv}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defop C2 l22
   *arguments_line C1 l22
   |def_command:{defop}
   |original_def_cmdname:{defop}
    *argument C1
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l23
   |text_arg:{defop}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defop}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@deftp C2 l25
   *arguments_line C1 l25
   |def_command:{deftp}
   |original_def_cmdname:{deftp}
    *argument C1
     {ignorable_leading_space:\\n}
   *normal_command@end C1 l26
   |text_arg:{deftp}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deftp}
     {ignorable_leading_space:\\n}
';


$result_texis{'all_empty_def'} = '@deffn
@end deffn

@defvr
@end defvr

@deftypefn
@end deftypefn

@deftypeop
@end deftypeop

@deftypevr
@end deftypevr

@defcv
@end defcv

@deftypecv
@end deftypecv

@defop
@end defop

@deftp
@end deftp
';


$result_texts{'all_empty_def'} = '







';

$result_errors{'all_empty_def'} = '* W l1|missing category for @deffn
 warning: missing category for @deffn

* W l4|missing category for @defvr
 warning: missing category for @defvr

* W l7|missing category for @deftypefn
 warning: missing category for @deftypefn

* W l10|missing category for @deftypeop
 warning: missing category for @deftypeop

* W l13|missing category for @deftypevr
 warning: missing category for @deftypevr

* W l16|missing category for @defcv
 warning: missing category for @defcv

* W l19|missing category for @deftypecv
 warning: missing category for @deftypecv

* W l22|missing category for @defop
 warning: missing category for @defop

* W l25|missing category for @deftp
 warning: missing category for @deftp

';

$result_nodes_list{'all_empty_def'} = '';

$result_sections_list{'all_empty_def'} = '';

$result_sectioning_root{'all_empty_def'} = '';

$result_headings_list{'all_empty_def'} = '';


$result_converted{'info'}->{'all_empty_def'} = Encode::encode('utf-8', 'This is , produced from .


Tag Table:

End Tag Table


Local Variables:
coding: utf-8
End:
');

$result_converted_errors{'info'}->{'all_empty_def'} = '* W |document without nodes
 warning: document without nodes

';


$result_converted{'html'}->{'all_empty_def'} = '<!DOCTYPE html>
<html>
<!-- Created by texinfo, https://www.gnu.org/software/texinfo/ -->
<head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
<title>Untitled Document</title>

<meta name="description" content="Untitled Document">
<meta name="keywords" content="Untitled Document">
<meta name="resource-type" content="document">
<meta name="distribution" content="global">
<meta name="viewport" content="width=device-width,initial-scale=1">

<style type="text/css">
dt.def-line {font-size: 1rem}
</style>


</head>

<body>
<dl class="first-deffn def-block">
<dt class="deffn def-line"></dt>
</dl>

<dl class="first-defvr def-block">
<dt class="defvr def-line"></dt>
</dl>

<dl class="first-deftypefn def-block">
<dt class="deftypefn def-line"></dt>
</dl>

<dl class="first-deftypeop def-block">
<dt class="deftypeop def-line"></dt>
</dl>

<dl class="first-deftypevr def-block">
<dt class="deftypevr def-line"></dt>
</dl>

<dl class="first-defcv def-block">
<dt class="defcv def-line"></dt>
</dl>

<dl class="first-deftypecv def-block">
<dt class="deftypecv def-line"></dt>
</dl>

<dl class="first-defop def-block">
<dt class="defop def-line"></dt>
</dl>

<dl class="first-deftp def-block">
<dt class="deftp def-line"></dt>
</dl>



</body>
</html>
';

$result_converted_errors{'html'}->{'all_empty_def'} = '* W |must specify a title with a title command or @top
 warning: must specify a title with a title command or @top

';


$result_converted{'xml'}->{'all_empty_def'} = '<deffn endspaces=" "><definitionterm></definitionterm>
</deffn>

<defvr endspaces=" "><definitionterm></definitionterm>
</defvr>

<deftypefn endspaces=" "><definitionterm></definitionterm>
</deftypefn>

<deftypeop endspaces=" "><definitionterm></definitionterm>
</deftypeop>

<deftypevr endspaces=" "><definitionterm></definitionterm>
</deftypevr>

<defcv endspaces=" "><definitionterm></definitionterm>
</defcv>

<deftypecv endspaces=" "><definitionterm></definitionterm>
</deftypecv>

<defop endspaces=" "><definitionterm></definitionterm>
</defop>

<deftp endspaces=" "><definitionterm></definitionterm>
</deftp>
';

1;
