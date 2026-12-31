use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'all_commands'} = '*document_root C1
 *before_node_section C54
  *preamble
  *normal_command@defvr C3 l1
   *arguments_line C1 l1
   |def_command:{defvr}
   |index_entry:I{vr,1}
   |original_def_cmdname:{defvr}
    *argument C5
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:c--ategory}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--efvr_name}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--efvr\\n}
   *normal_command@end C1 l3
   |text_arg:{defvr}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defvr}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@deffn C3 l5
   *arguments_line C1 l5
   |def_command:{deffn}
   |index_entry:I{fn,1}
   |original_def_cmdname:{deffn}
    *argument C7
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:c--ategory}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:n--ame}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a--rguments...}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--effn\\n}
   *normal_command@end C1 l7
   |text_arg:{deffn}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deffn}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@deffn C3 l9
   *arguments_line C1 l9
   |def_command:{deffn}
   |index_entry:I{fn,2}
   |original_def_cmdname:{deffn}
    *argument C5
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:c--ategory}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:n--ame}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--effn no arg\\n}
   *normal_command@end C1 l11
   |text_arg:{deffn}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deffn}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypefn C3 l13
   *arguments_line C1 l13
   |def_command:{deftypefn}
   |index_entry:I{fn,3}
   |original_def_cmdname:{deftypefn}
    *argument C9
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:c--ategory}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       {normal_text:t--ype}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--eftypefn_name}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:a--rguments...}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--eftypefn\\n}
   *normal_command@end C1 l15
   |text_arg:{deftypefn}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deftypefn}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypefn C3 l17
   *arguments_line C1 l17
   |def_command:{deftypefn}
   |index_entry:I{fn,4}
   |original_def_cmdname:{deftypefn}
    *argument C7
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:c--ategory}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       {normal_text:t--ype}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--eftypefn_name}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--eftypefn no arg\\n}
   *normal_command@end C1 l19
   |text_arg:{deftypefn}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deftypefn}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypeop C3 l21
   *arguments_line C1 l21
   |def_command:{deftypeop}
   |index_entry:I{fn,5}
   |original_def_cmdname:{deftypeop}
    *argument C11
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:c--ategory}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:c--lass}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       {normal_text:t--ype}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--eftypeop_name}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:a--rguments...}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--eftypeop\\n}
   *normal_command@end C1 l23
   |text_arg:{deftypeop}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deftypeop}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypeop C3 l25
   *arguments_line C1 l25
   |def_command:{deftypeop}
   |index_entry:I{fn,6}
   |original_def_cmdname:{deftypeop}
    *argument C9
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:c--ategory}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:c--lass}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       {normal_text:t--ype}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--eftypeop_name}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--eftypeop no arg\\n}
   *normal_command@end C1 l27
   |text_arg:{deftypeop}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deftypeop}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypevr C3 l29
   *arguments_line C1 l29
   |def_command:{deftypevr}
   |index_entry:I{vr,2}
   |original_def_cmdname:{deftypevr}
    *argument C7
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:c--ategory}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       {normal_text:t--ype}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--eftypevr_name}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--eftypevr\\n}
   *normal_command@end C1 l31
   |text_arg:{deftypevr}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deftypevr}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defcv C3 l33
   *arguments_line C1 l33
   |def_command:{defcv}
   |index_entry:I{vr,3}
   |original_def_cmdname:{defcv}
    *argument C7
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:c--ategory}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:c--lass}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--efcv_name}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--efcv\\n}
   *normal_command@end C1 l35
   |text_arg:{defcv}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defcv}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defcv C3 l37
   *arguments_line C1 l37
   |def_command:{defcv}
   |index_entry:I{vr,4}
   |original_def_cmdname:{defcv}
    *argument C9
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:c--ategory}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:c--lass}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--efcv_name}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a--rguments...}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--efcv with arguments\\n}
   *normal_command@end C1 l39
   |text_arg:{defcv}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defcv}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypecv C3 l41
   *arguments_line C1 l41
   |def_command:{deftypecv}
   |index_entry:I{vr,5}
   |original_def_cmdname:{deftypecv}
    *argument C9
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:c--ategory}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:c--lass}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       {normal_text:t--ype}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--eftypecv_name}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--eftypecv\\n}
   *normal_command@end C1 l43
   |text_arg:{deftypecv}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deftypecv}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypecv C3 l45
   *arguments_line C1 l45
   |def_command:{deftypecv}
   |index_entry:I{vr,6}
   |original_def_cmdname:{deftypecv}
    *argument C11
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:c--ategory}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:c--lass}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       {normal_text:t--ype}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--eftypecv_name}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a--rguments...}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--eftypecv with arguments\\n}
   *normal_command@end C1 l47
   |text_arg:{deftypecv}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deftypecv}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defop C3 l49
   *arguments_line C1 l49
   |def_command:{defop}
   |index_entry:I{fn,7}
   |original_def_cmdname:{defop}
    *argument C9
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:c--ategory}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:c--lass}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--efop_name}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a--rguments...}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--efop\\n}
   *normal_command@end C1 l51
   |text_arg:{defop}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defop}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defop C3 l53
   *arguments_line C1 l53
   |def_command:{defop}
   |index_entry:I{fn,8}
   |original_def_cmdname:{defop}
    *argument C7
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:c--ategory}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:c--lass}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--efop_name}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--efop no arg\\n}
   *normal_command@end C1 l55
   |text_arg:{defop}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defop}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@deftp C3 l57
   *arguments_line C1 l57
   |def_command:{deftp}
   |index_entry:I{tp,1}
   |original_def_cmdname:{deftp}
    *argument C7
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:c--ategory}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--eftp_name}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:a--ttributes...}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--eftp\\n}
   *normal_command@end C1 l59
   |text_arg:{deftp}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deftp}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defun C3 l61
   *arguments_line C1 l61
   |def_command:{defun}
   |index_entry:I{fn,9}
   |original_def_cmdname:{defun}
    *argument C7
     (a){ignorable_leading_space: }
     *def_category C1
     |added_for_definition:{1}
      *def_line_arg C1
       {normal_text:Function}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--efun_name}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a--rguments...}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--efun\\n}
   *normal_command@end C1 l63
   |text_arg:{defun}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defun}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defmac C3 l65
   *arguments_line C1 l65
   |def_command:{defmac}
   |index_entry:I{fn,10}
   |original_def_cmdname:{defmac}
    *argument C7
     (a){ignorable_leading_space: }
     *def_category C1
     |added_for_definition:{1}
      *def_line_arg C1
       {normal_text:Macro}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--efmac_name}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a--rguments...}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--efmac\\n}
   *normal_command@end C1 l67
   |text_arg:{defmac}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defmac}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defspec C3 l69
   *arguments_line C1 l69
   |def_command:{defspec}
   |index_entry:I{fn,11}
   |original_def_cmdname:{defspec}
    *argument C7
     (a){ignorable_leading_space: }
     *def_category C1
     |added_for_definition:{1}
      *def_line_arg C1
       {normal_text:Special Form}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--efspec_name}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a--rguments...}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--efspec\\n}
   *normal_command@end C1 l71
   |text_arg:{defspec}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defspec}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defvar C3 l73
   *arguments_line C1 l73
   |def_command:{defvar}
   |index_entry:I{vr,7}
   |original_def_cmdname:{defvar}
    *argument C5
     (a){ignorable_leading_space: }
     *def_category C1
     |added_for_definition:{1}
      *def_line_arg C1
       {normal_text:Variable}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--efvar_name}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--efvar\\n}
   *normal_command@end C1 l75
   |text_arg:{defvar}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defvar}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defvar C3 l77
   *arguments_line C1 l77
   |def_command:{defvar}
   |index_entry:I{vr,8}
   |original_def_cmdname:{defvar}
    *argument C9
     (a){ignorable_leading_space: }
     *def_category C1
     |added_for_definition:{1}
      *def_line_arg C1
       {normal_text:Variable}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--efvar_name}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg--var}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg--var1}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--efvar with args\\n}
   *normal_command@end C1 l79
   |text_arg:{defvar}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defvar}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defopt C3 l81
   *arguments_line C1 l81
   |def_command:{defopt}
   |index_entry:I{vr,9}
   |original_def_cmdname:{defopt}
    *argument C5
     (a){ignorable_leading_space: }
     *def_category C1
     |added_for_definition:{1}
      *def_line_arg C1
       {normal_text:User Option}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--efopt_name}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--efopt\\n}
   *normal_command@end C1 l83
   |text_arg:{defopt}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defopt}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypefun C3 l85
   *arguments_line C1 l85
   |def_command:{deftypefun}
   |index_entry:I{fn,12}
   |original_def_cmdname:{deftypefun}
    *argument C9
     (a){ignorable_leading_space: }
     *def_category C1
     |added_for_definition:{1}
      *def_line_arg C1
       {normal_text:Function}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       {normal_text:t--ype}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--eftypefun_name}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:a--rguments...}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--eftypefun\\n}
   *normal_command@end C1 l87
   |text_arg:{deftypefun}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deftypefun}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypevar C3 l89
   *arguments_line C1 l89
   |def_command:{deftypevar}
   |index_entry:I{vr,10}
   |original_def_cmdname:{deftypevar}
    *argument C7
     (a){ignorable_leading_space: }
     *def_category C1
     |added_for_definition:{1}
      *def_line_arg C1
       {normal_text:Variable}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       {normal_text:t--ype}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--eftypevar_name}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--eftypevar\\n}
   *normal_command@end C1 l91
   |text_arg:{deftypevar}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deftypevar}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defivar C3 l93
   *arguments_line C1 l93
   |def_command:{defivar}
   |index_entry:I{vr,11}
   |original_def_cmdname:{defivar}
    *argument C7
     (a){ignorable_leading_space: }
     *def_category C1
     |added_for_definition:{1}
      *def_line_arg C1
       {normal_text:Instance Variable}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:c--lass}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--efivar_name}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--efivar\\n}
   *normal_command@end C1 l95
   |text_arg:{defivar}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defivar}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypeivar C3 l97
   *arguments_line C1 l97
   |def_command:{deftypeivar}
   |index_entry:I{vr,12}
   |original_def_cmdname:{deftypeivar}
    *argument C9
     (a){ignorable_leading_space: }
     *def_category C1
     |added_for_definition:{1}
      *def_line_arg C1
       {normal_text:Instance Variable}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:c--lass}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       {normal_text:t--ype}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--eftypeivar_name}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--eftypeivar\\n}
   *normal_command@end C1 l99
   |text_arg:{deftypeivar}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deftypeivar}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@defmethod C3 l101
   *arguments_line C1 l101
   |def_command:{defmethod}
   |index_entry:I{fn,13}
   |original_def_cmdname:{defmethod}
    *argument C9
     (a){ignorable_leading_space: }
     *def_category C1
     |added_for_definition:{1}
      *def_line_arg C1
       {normal_text:Method}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:c--lass}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--efmethod_name}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a--rguments...}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--efmethod\\n}
   *normal_command@end C1 l103
   |text_arg:{defmethod}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:defmethod}
     {ignorable_leading_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypemethod C3 l105
   *arguments_line C1 l105
   |def_command:{deftypemethod}
   |index_entry:I{fn,14}
   |original_def_cmdname:{deftypemethod}
    *argument C11
     (a){ignorable_leading_space: }
     *def_category C1
     |added_for_definition:{1}
      *def_line_arg C1
       {normal_text:Method}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:c--lass}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       {normal_text:t--ype}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:d--eftypemethod_name}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:a--rguments...}
     {ignorable_leading_space:\\n}
   *def_item C1
    *paragraph C1
     {normal_text:d--eftypemethod\\n}
   *normal_command@end C1 l107
   |text_arg:{deftypemethod}
    *argument C3
     {ignorable_leading_space: }
     {normal_text:deftypemethod}
     {ignorable_leading_space:\\n}
';


$result_texis{'all_commands'} = '@defvr c--ategory d--efvr_name
d--efvr
@end defvr

@deffn c--ategory n--ame a--rguments...
d--effn
@end deffn

@deffn c--ategory n--ame
d--effn no arg
@end deffn

@deftypefn c--ategory t--ype d--eftypefn_name a--rguments...
d--eftypefn
@end deftypefn

@deftypefn c--ategory t--ype d--eftypefn_name
d--eftypefn no arg
@end deftypefn

@deftypeop c--ategory c--lass t--ype d--eftypeop_name a--rguments...
d--eftypeop
@end deftypeop

@deftypeop c--ategory c--lass t--ype d--eftypeop_name
d--eftypeop no arg
@end deftypeop

@deftypevr c--ategory t--ype d--eftypevr_name
d--eftypevr
@end deftypevr

@defcv c--ategory c--lass d--efcv_name
d--efcv
@end defcv

@defcv c--ategory c--lass d--efcv_name a--rguments...
d--efcv with arguments
@end defcv

@deftypecv c--ategory c--lass t--ype d--eftypecv_name
d--eftypecv
@end deftypecv

@deftypecv c--ategory c--lass t--ype d--eftypecv_name a--rguments...
d--eftypecv with arguments
@end deftypecv

@defop c--ategory c--lass d--efop_name a--rguments...
d--efop
@end defop

@defop c--ategory c--lass d--efop_name
d--efop no arg
@end defop

@deftp c--ategory d--eftp_name a--ttributes...
d--eftp
@end deftp

@defun d--efun_name a--rguments...
d--efun
@end defun

@defmac d--efmac_name a--rguments...
d--efmac
@end defmac

@defspec d--efspec_name a--rguments...
d--efspec
@end defspec

@defvar d--efvar_name
d--efvar
@end defvar

@defvar d--efvar_name arg--var arg--var1
d--efvar with args
@end defvar

@defopt d--efopt_name
d--efopt
@end defopt

@deftypefun t--ype d--eftypefun_name a--rguments...
d--eftypefun
@end deftypefun

@deftypevar t--ype d--eftypevar_name
d--eftypevar
@end deftypevar

@defivar c--lass d--efivar_name
d--efivar
@end defivar

@deftypeivar c--lass t--ype d--eftypeivar_name
d--eftypeivar
@end deftypeivar

@defmethod c--lass d--efmethod_name a--rguments...
d--efmethod
@end defmethod

@deftypemethod c--lass t--ype d--eftypemethod_name a--rguments...
d--eftypemethod
@end deftypemethod
';


$result_texts{'all_commands'} = 'c--ategory: d--efvr_name
d-efvr

c--ategory: n--ame a--rguments...
d-effn

c--ategory: n--ame
d-effn no arg

c--ategory: t--ype d--eftypefn_name a--rguments...
d-eftypefn

c--ategory: t--ype d--eftypefn_name
d-eftypefn no arg

c--ategory on c--lass: t--ype d--eftypeop_name a--rguments...
d-eftypeop

c--ategory on c--lass: t--ype d--eftypeop_name
d-eftypeop no arg

c--ategory: t--ype d--eftypevr_name
d-eftypevr

c--ategory of c--lass: d--efcv_name
d-efcv

c--ategory of c--lass: d--efcv_name a--rguments...
d-efcv with arguments

c--ategory of c--lass: t--ype d--eftypecv_name
d-eftypecv

c--ategory of c--lass: t--ype d--eftypecv_name a--rguments...
d-eftypecv with arguments

c--ategory on c--lass: d--efop_name a--rguments...
d-efop

c--ategory on c--lass: d--efop_name
d-efop no arg

c--ategory: d--eftp_name a--ttributes...
d-eftp

Function: d--efun_name a--rguments...
d-efun

Macro: d--efmac_name a--rguments...
d-efmac

Special Form: d--efspec_name a--rguments...
d-efspec

Variable: d--efvar_name
d-efvar

Variable: d--efvar_name arg--var arg--var1
d-efvar with args

User Option: d--efopt_name
d-efopt

Function: t--ype d--eftypefun_name a--rguments...
d-eftypefun

Variable: t--ype d--eftypevar_name
d-eftypevar

Instance Variable of c--lass: d--efivar_name
d-efivar

Instance Variable of c--lass: t--ype d--eftypeivar_name
d-eftypeivar

Method on c--lass: d--efmethod_name a--rguments...
d-efmethod

Method on c--lass: t--ype d--eftypemethod_name a--rguments...
d-eftypemethod
';

$result_errors{'all_commands'} = '* W l1|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l5|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l9|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l13|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l17|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l21|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l25|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l29|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l33|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l37|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l41|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l45|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l49|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l53|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l57|entry for index `tp\' outside of any node
 warning: entry for index `tp\' outside of any node

* W l61|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l65|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l69|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l73|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l77|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l81|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l85|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l89|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l93|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l97|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l101|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l105|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

';

$result_nodes_list{'all_commands'} = '';

$result_sections_list{'all_commands'} = '';

$result_sectioning_root{'all_commands'} = '';

$result_headings_list{'all_commands'} = '';

$result_indices_sort_strings{'all_commands'} = 'fn:
 d--efmac_name
 d--efmethod_name on c--lass
 d--efop_name on c--lass
 d--efop_name on c--lass
 d--efspec_name
 d--eftypefn_name
 d--eftypefn_name
 d--eftypefun_name
 d--eftypemethod_name on c--lass
 d--eftypeop_name on c--lass
 d--eftypeop_name on c--lass
 d--efun_name
 n--ame
 n--ame
tp:
 d--eftp_name
vr:
 d--efcv_name of c--lass
 d--efcv_name of c--lass
 d--efivar_name of c--lass
 d--efopt_name
 d--eftypecv_name of c--lass
 d--eftypecv_name of c--lass
 d--eftypeivar_name of c--lass
 d--eftypevar_name
 d--eftypevr_name
 d--efvar_name
 d--efvar_name
 d--efvr_name
';


$result_converted{'plaintext'}->{'all_commands'} = ' -- c-ategory: d--efvr_name
     d-efvr

 -- c-ategory: n--ame a--rguments...
     d-effn

 -- c-ategory: n--ame
     d-effn no arg

 -- c-ategory: t--ype d--eftypefn_name a--rguments...
     d-eftypefn

 -- c-ategory: t--ype d--eftypefn_name
     d-eftypefn no arg

 -- c-ategory on c--lass: t--ype d--eftypeop_name a--rguments...
     d-eftypeop

 -- c-ategory on c--lass: t--ype d--eftypeop_name
     d-eftypeop no arg

 -- c-ategory: t--ype d--eftypevr_name
     d-eftypevr

 -- c-ategory of c--lass: d--efcv_name
     d-efcv

 -- c-ategory of c--lass: d--efcv_name a--rguments...
     d-efcv with arguments

 -- c-ategory of c--lass: t--ype d--eftypecv_name
     d-eftypecv

 -- c-ategory of c--lass: t--ype d--eftypecv_name a--rguments...
     d-eftypecv with arguments

 -- c-ategory on c--lass: d--efop_name a--rguments...
     d-efop

 -- c-ategory on c--lass: d--efop_name
     d-efop no arg

 -- c-ategory: d--eftp_name a--ttributes...
     d-eftp

 -- Function: d--efun_name a--rguments...
     d-efun

 -- Macro: d--efmac_name a--rguments...
     d-efmac

 -- Special Form: d--efspec_name a--rguments...
     d-efspec

 -- Variable: d--efvar_name
     d-efvar

 -- Variable: d--efvar_name arg--var arg--var1
     d-efvar with args

 -- User Option: d--efopt_name
     d-efopt

 -- Function: t--ype d--eftypefun_name a--rguments...
     d-eftypefun

 -- Variable: t--ype d--eftypevar_name
     d-eftypevar

 -- Instance Variable of c--lass: d--efivar_name
     d-efivar

 -- Instance Variable of c--lass: t--ype d--eftypeivar_name
     d-eftypeivar

 -- Method on c--lass: d--efmethod_name a--rguments...
     d-efmethod

 -- Method on c--lass: t--ype d--eftypemethod_name a--rguments...
     d-eftypemethod
';

$result_converted_sort_strings{'plaintext'}->{'all_commands'} = 'fn:
 d--efmac_name
 d--efmethod_name on c--lass
 d--efop_name on c--lass
 d--efop_name on c--lass
 d--efspec_name
 d--eftypefn_name
 d--eftypefn_name
 d--eftypefun_name
 d--eftypemethod_name on c--lass
 d--eftypeop_name on c--lass
 d--eftypeop_name on c--lass
 d--efun_name
 n--ame
 n--ame
tp:
 d--eftp_name
vr:
 d--efcv_name of c--lass
 d--efcv_name of c--lass
 d--efivar_name of c--lass
 d--efopt_name
 d--eftypecv_name of c--lass
 d--eftypecv_name of c--lass
 d--eftypeivar_name of c--lass
 d--eftypevar_name
 d--eftypevr_name
 d--efvar_name
 d--efvar_name
 d--efvr_name
';

1;
