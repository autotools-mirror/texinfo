use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'all_commands_delimiters'} = '*document_root C1
 *before_node_section C94
  *preamble
  *normal_command@deffn C2 l1
   *arguments_line C1 l1
   |def_command:{deffn}
   |index_entry:I{fn,1}
   |original_def_cmdname:{deffn}
    *argument C38
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:Command}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@var C1 l1
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:forward--char}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l1
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:nchars}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *bracketed_arg C3 l1
       {ignorable_delimiter:{}
       {normal_text:argument2}
       {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *bracketed_arg C3 l1
       {ignorable_delimiter:{}
       {normal_text:argument3}
       {ignorable_delimiter:}}
     {spaces:         }
     >SOURCEMARKS
     >defline_continuation<1><p:1>
     {delimiter:(}
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:in}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:brace}
     {delimiter:,}
     {spaces: }
     {delimiter:[}
     *def_arg C1
      *def_line_arg C1
       {normal_text:something}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l2
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in v--ar}
         {ignorable_delimiter:}}
     {delimiter:,}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@b C1 l2
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in, b}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *bracketed_arg C3 l2
       {ignorable_delimiter:{}
       {normal_text:, comma}
       {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a}
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l2
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:pref}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:p}
     {delimiter:]}
     {delimiter:)}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:last}
     {ignorable_space:\\n}
   *normal_command@end C1 l3
   |text_arg:{deffn}
    *argument C3
     {ignorable_space: }
     {normal_text:deffn}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@defvr C2 l5
   *arguments_line C1 l5
   |def_command:{defvr}
   |index_entry:I{vr,1}
   |original_def_cmdname:{defvr}
    *argument C36
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:Variable}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:fill-column}
     {spaces: }
     *def_arg C1
      *bracketed_arg C3 l5
       {ignorable_delimiter:{}
       {normal_text:argument1}
       {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *bracketed_arg C3 l5
       {ignorable_delimiter:{}
       {normal_text:argument2}
       {ignorable_delimiter:}}
     {spaces:         }
     >SOURCEMARKS
     >defline_continuation<2><p:1>
     {delimiter:(}
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:in}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:brace}
     {delimiter:,}
     {spaces: }
     {delimiter:[}
     *def_arg C1
      *def_line_arg C1
       {normal_text:something}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l6
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in v--ar}
         {ignorable_delimiter:}}
     {delimiter:,}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@b C1 l6
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in, b}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *bracketed_arg C3 l6
       {ignorable_delimiter:{}
       {normal_text:, comma}
       {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a}
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l6
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:pref}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:p}
     {delimiter:]}
     {delimiter:)}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:last}
     {ignorable_space:\\n}
   *normal_command@end C1 l7
   |text_arg:{defvr}
    *argument C3
     {ignorable_space: }
     {normal_text:defvr}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypefn C2 l9
   *arguments_line C1 l9
   |def_command:{deftypefn}
   |index_entry:I{fn,2}
   |original_def_cmdname:{deftypefn}
    *argument C18
     {ignorable_space: }
     *def_category C1
      *bracketed_arg C3 l9
       {ignorable_delimiter:{}
       {normal_text:Library Function}
       {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       {normal_text:int}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:foobar}
     {spaces: }
     {delimiter:(}
     *def_typearg C1
      *def_line_arg C1
       {normal_text:int}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l9
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:foo}
         {ignorable_delimiter:}}
     {delimiter:,}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:float}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l9
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:bar}
         {ignorable_delimiter:}}
     {delimiter:)}
     {ignorable_space:\\n}
   *normal_command@end C1 l10
   |text_arg:{deftypefn}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypefn}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypefn C2 l12
   *arguments_line C1 l12
   |def_command:{deftypefn}
   |index_entry:I{fn,3}
   |original_def_cmdname:{deftypefn}
    *argument C48
     {ignorable_space: }
     *def_category C1
      *bracketed_arg C3 l12
       {ignorable_delimiter:{}
       {normal_text:Library Function}
       {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       {normal_text:int}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:foobar}
     {spaces: }
     {delimiter:(}
     *def_typearg C1
      *def_line_arg C1
       {normal_text:int}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l12
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:foo}
         {ignorable_delimiter:}}
     {delimiter:,}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:float}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l12
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:bar}
         {ignorable_delimiter:}}
     {delimiter:)}
     {spaces:         }
     >SOURCEMARKS
     >defline_continuation<3><p:1>
     {delimiter:(}
     *def_typearg C1
      *def_line_arg C1
       {normal_text:arg}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:in}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:brace}
     {delimiter:,}
     {spaces: }
     *def_typearg C1
      *bracketed_arg C3 l13
       {ignorable_delimiter:{}
       {normal_text:[something}
       {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l13
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in v--ar}
         {ignorable_delimiter:}}
     {delimiter:,}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@b C1 l13
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in, b}
         {ignorable_delimiter:}}
     {spaces: }
     *def_typearg C1
      *bracketed_arg C3 l13
       {ignorable_delimiter:{}
       {normal_text:, comma}
       {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a}
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l13
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:pref}
         {ignorable_delimiter:}}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:p}
     {delimiter:]}
     {delimiter:)}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:ct}
     *def_arg C1
      *def_line_arg C1
       *normal_command@*
     *def_arg C1
      *def_line_arg C1
       *normal_command@*
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:last}
     {ignorable_space:\\n}
   *normal_command@end C1 l14
   |text_arg:{deftypefn}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypefn}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypefn C2 l16
   *arguments_line C1 l16
   |def_command:{deftypefn}
   |index_entry:I{fn,4}
   |original_def_cmdname:{deftypefn}
    *argument C9
     {ignorable_space: }
     *def_category C1
      *bracketed_arg C3 l16
       {ignorable_delimiter:{}
       {normal_text:Library Function}
       {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       {normal_text:int}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:foobug}
     {spaces: }
     *def_typearg C1
      *bracketed_arg C3 l16
       {ignorable_delimiter:{}
       {normal_text:[something}
       {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l17
   |text_arg:{deftypefn}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypefn}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypefn C2 l19
   *arguments_line C1 l19
   |def_command:{deftypefn}
   |index_entry:I{fn,5}
   |original_def_cmdname:{deftypefn}
    *argument C31
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:stacks}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       {normal_text:private}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:push}
     {spaces: }
     {delimiter:(}
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l19
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:s}
         {ignorable_delimiter:}}
     *def_typearg C1
      *def_line_arg C1
       {normal_text::in}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:out}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:stack;}
     {spaces:                  }
     >SOURCEMARKS
     >defline_continuation<4><p:1>
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l20
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:n}
         {ignorable_delimiter:}}
     *def_typearg C1
      *def_line_arg C1
       {normal_text::in}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:integer}
     {delimiter:)}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:;}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:;barg}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:aarg;}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:;}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:end}
     {ignorable_space:\\n}
   *normal_command@end C1 l21
   |text_arg:{deftypefn}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypefn}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypevr C2 l23
   *arguments_line C1 l23
   |def_command:{deftypevr}
   |index_entry:I{vr,2}
   |original_def_cmdname:{deftypevr}
    *argument C34
     {ignorable_space: }
     *def_category C1
      *bracketed_arg C3 l23
       {ignorable_delimiter:{}
       {normal_text:Global Flag}
       {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       {normal_text:int}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:enable}
     {spaces:         }
     >SOURCEMARKS
     >defline_continuation<5><p:1>
     {delimiter:(}
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:in}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:brace}
     {delimiter:,}
     {spaces: }
     {delimiter:[}
     *def_arg C1
      *def_line_arg C1
       {normal_text:something}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l24
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in v--ar}
         {ignorable_delimiter:}}
     {delimiter:,}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@b C1 l24
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in, b}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *bracketed_arg C3 l24
       {ignorable_delimiter:{}
       {normal_text:, comma}
       {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a}
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l24
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:pref}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:p}
     {delimiter:]}
     {delimiter:)}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:last}
     {ignorable_space:\\n}
   *normal_command@end C1 l25
   |text_arg:{deftypevr}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypevr}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftp C2 l27
   *arguments_line C1 l27
   |def_command:{deftp}
   |index_entry:I{tp,1}
   |original_def_cmdname:{deftp}
    *argument C36
     {ignorable_space: }
     *def_category C1
      *bracketed_arg C3 l27
       {ignorable_delimiter:{}
       {normal_text:Data type}
       {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:pair}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:car}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:cdr}
     {spaces:         }
     >SOURCEMARKS
     >defline_continuation<6><p:1>
     {delimiter:(}
     *def_typearg C1
      *def_line_arg C1
       {normal_text:arg}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:in}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:brace}
     {delimiter:,}
     {spaces: }
     {delimiter:[}
     *def_typearg C1
      *def_line_arg C1
       {normal_text:something}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l28
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in v--ar}
         {ignorable_delimiter:}}
     {delimiter:,}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@b C1 l28
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in, b}
         {ignorable_delimiter:}}
     {spaces: }
     *def_typearg C1
      *bracketed_arg C3 l28
       {ignorable_delimiter:{}
       {normal_text:, comma}
       {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a}
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l28
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:pref}
         {ignorable_delimiter:}}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:p}
     {delimiter:]}
     {delimiter:)}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:last}
     {ignorable_space:\\n}
   *normal_command@end C1 l29
   |text_arg:{deftp}
    *argument C3
     {ignorable_space: }
     {normal_text:deftp}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@defcv C2 l31
   *arguments_line C1 l31
   |def_command:{defcv}
   |index_entry:I{vr,3}
   |original_def_cmdname:{defcv}
    *argument C34
     {ignorable_space: }
     *def_category C1
      *bracketed_arg C3 l31
       {ignorable_delimiter:{}
       {normal_text:Class Option}
       {ignorable_delimiter:}}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:Window}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:border-pattern}
     {spaces:         }
     >SOURCEMARKS
     >defline_continuation<7><p:1>
     {delimiter:(}
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:in}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:brace}
     {delimiter:,}
     {spaces: }
     {delimiter:[}
     *def_arg C1
      *def_line_arg C1
       {normal_text:something}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l32
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in v--ar}
         {ignorable_delimiter:}}
     {delimiter:,}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@b C1 l32
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in, b}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *bracketed_arg C3 l32
       {ignorable_delimiter:{}
       {normal_text:, comma}
       {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a}
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l32
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:pref}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:p}
     {delimiter:]}
     {delimiter:)}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:last}
     {ignorable_space:\\n}
   *normal_command@end C1 l33
   |text_arg:{defcv}
    *argument C3
     {ignorable_space: }
     {normal_text:defcv}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypecv C2 l35
   *arguments_line C1 l35
   |def_command:{deftypecv}
   |index_entry:I{vr,4}
   |original_def_cmdname:{deftypecv}
    *argument C36
     {ignorable_space: }
     *def_category C1
      *bracketed_arg C3 l35
       {ignorable_delimiter:{}
       {normal_text:Class Option2}
       {ignorable_delimiter:}}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:Window}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@code C1 l35
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:int}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:border-pattern}
     {spaces:         }
     >SOURCEMARKS
     >defline_continuation<8><p:1>
     {delimiter:(}
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:in}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:brace}
     {delimiter:,}
     {spaces: }
     {delimiter:[}
     *def_arg C1
      *def_line_arg C1
       {normal_text:something}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l36
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in v--ar}
         {ignorable_delimiter:}}
     {delimiter:,}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@b C1 l36
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in, b}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *bracketed_arg C3 l36
       {ignorable_delimiter:{}
       {normal_text:, comma}
       {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a}
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l36
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:pref}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:p}
     {delimiter:]}
     {delimiter:)}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:last}
     {ignorable_space:\\n}
   *normal_command@end C1 l37
   |text_arg:{deftypecv}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypecv}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@defop C2 l39
   *arguments_line C1 l39
   |def_command:{defop}
   |index_entry:I{fn,6}
   |original_def_cmdname:{defop}
    *argument C34
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:Operation}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:windows}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:expose}
     {spaces:         }
     >SOURCEMARKS
     >defline_continuation<9><p:1>
     {delimiter:(}
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:in}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:brace}
     {delimiter:,}
     {spaces: }
     {delimiter:[}
     *def_arg C1
      *def_line_arg C1
       {normal_text:something}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l40
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in v--ar}
         {ignorable_delimiter:}}
     {delimiter:,}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@b C1 l40
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in, b}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *bracketed_arg C3 l40
       {ignorable_delimiter:{}
       {normal_text:, comma}
       {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a}
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l40
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:pref}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:p}
     {delimiter:]}
     {delimiter:)}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:last}
     {ignorable_space:\\n}
   *normal_command@end C1 l41
   |text_arg:{defop}
    *argument C3
     {ignorable_space: }
     {normal_text:defop}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypeop C2 l43
   *arguments_line C1 l43
   |def_command:{deftypeop}
   |index_entry:I{fn,7}
   |original_def_cmdname:{deftypeop}
    *argument C36
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:Operation2}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:W,indow}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@code C1 l43
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:int}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:expose}
     {spaces:         }
     >SOURCEMARKS
     >defline_continuation<10><p:1>
     {delimiter:(}
     *def_typearg C1
      *def_line_arg C1
       {normal_text:arg}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:in}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:brace}
     {delimiter:,}
     {spaces: }
     {delimiter:[}
     *def_typearg C1
      *def_line_arg C1
       {normal_text:something}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l44
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in v--ar}
         {ignorable_delimiter:}}
     {delimiter:,}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@b C1 l44
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:in, b}
         {ignorable_delimiter:}}
     {spaces: }
     *def_typearg C1
      *bracketed_arg C3 l44
       {ignorable_delimiter:{}
       {normal_text:, comma}
       {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:a}
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l44
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:pref}
         {ignorable_delimiter:}}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:p}
     {delimiter:]}
     {delimiter:)}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:last}
     {ignorable_space:\\n}
   *normal_command@end C1 l45
   |text_arg:{deftypeop}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypeop}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypeop C2 l47
   *arguments_line C1 l47
   |def_command:{deftypeop}
   |index_entry:I{fn,8}
   |original_def_cmdname:{deftypeop}
    *argument C13
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:Operation5}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:Window}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@code C1 l47
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:int}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:expose}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:type}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {ignorable_space:\\n}
   *normal_command@end C1 l48
   |text_arg:{deftypeop}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypeop}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypeop C2 l50
   *arguments_line C1 l50
   |def_command:{deftypeop}
   |index_entry:I{fn,9}
   |original_def_cmdname:{deftypeop}
    *argument C13
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:Operation3}
     {spaces: }
     *def_class C1
      *bracketed_arg C3 l50
       {ignorable_delimiter:{}
       {normal_text:W,indow}
       {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@code C1 l50
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:int}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *bracketed_arg C3 l50
       {ignorable_delimiter:{}
       {normal_text:e,xpose}
       {ignorable_delimiter:}}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:type}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {ignorable_space:\\n}
   *normal_command@end C1 l51
   |text_arg:{deftypeop}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypeop}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypeop C2 l53
   *arguments_line C1 l53
   |def_command:{deftypeop}
   |index_entry:I{fn,10}
   |original_def_cmdname:{deftypeop}
    *argument C13
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:Operation4}
     {spaces: }
     *def_class C1
      *bracketed_arg C3 l53
       {ignorable_delimiter:{}
       {normal_text:,Window}
       {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@code C1 l53
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:int}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *bracketed_arg C3 l53
       {ignorable_delimiter:{}
       {normal_text:,expose}
       {ignorable_delimiter:}}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:type}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {ignorable_space:\\n}
   *normal_command@end C1 l54
   |text_arg:{deftypeop}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypeop}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypeop C2 l56
   *arguments_line C1 l56
   |def_command:{deftypeop}
   |index_entry:I{fn,11}
   |original_def_cmdname:{deftypeop}
    *argument C13
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:Operation6}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:W,indow}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@code C1 l56
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:int}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:e,xpose}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:type}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {ignorable_space:\\n}
   *normal_command@end C1 l57
   |text_arg:{deftypeop}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypeop}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypeop C2 l59
   *arguments_line C1 l59
   |def_command:{deftypeop}
   |index_entry:I{fn,12}
   |original_def_cmdname:{deftypeop}
    *argument C13
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:Operation7}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:,Window}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@code C1 l59
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:int}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:,expose}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:type}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {ignorable_space:\\n}
   *normal_command@end C1 l60
   |text_arg:{deftypeop}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypeop}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypeop C2 l62
   *arguments_line C1 l62
   |def_command:{deftypeop}
   |index_entry:I{fn,13}
   |original_def_cmdname:{deftypeop}
    *argument C13
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:Operation13}
     {spaces: }
     *def_class C1
      *bracketed_arg C3 l62
       {ignorable_delimiter:{}
       {normal_text:W)indow}
       {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@code C1 l62
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:int}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *bracketed_arg C3 l62
       {ignorable_delimiter:{}
       {normal_text:e)xpose}
       {ignorable_delimiter:}}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:type}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {ignorable_space:\\n}
   *normal_command@end C1 l63
   |text_arg:{deftypeop}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypeop}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypeop C2 l65
   *arguments_line C1 l65
   |def_command:{deftypeop}
   |index_entry:I{fn,14}
   |original_def_cmdname:{deftypeop}
    *argument C13
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:Operation14}
     {spaces: }
     *def_class C1
      *bracketed_arg C3 l65
       {ignorable_delimiter:{}
       {normal_text:)Window}
       {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@code C1 l65
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:int}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *bracketed_arg C3 l65
       {ignorable_delimiter:{}
       {normal_text:)expose}
       {ignorable_delimiter:}}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:type}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {ignorable_space:\\n}
   *normal_command@end C1 l66
   |text_arg:{deftypeop}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypeop}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypeop C2 l68
   *arguments_line C1 l68
   |def_command:{deftypeop}
   |index_entry:I{fn,15}
   |original_def_cmdname:{deftypeop}
    *argument C13
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:Operation16}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:W)indow}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@code C1 l68
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:int}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:e)xpose}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:type}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {ignorable_space:\\n}
   *normal_command@end C1 l69
   |text_arg:{deftypeop}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypeop}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypeop C2 l71
   *arguments_line C1 l71
   |def_command:{deftypeop}
   |index_entry:I{fn,16}
   |original_def_cmdname:{deftypeop}
    *argument C13
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:Operation17}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:)Window}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@code C1 l71
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:int}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:)expose}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:type}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {ignorable_space:\\n}
   *normal_command@end C1 l72
   |text_arg:{deftypeop}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypeop}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypeop C2 l74
   *arguments_line C1 l74
   |def_command:{deftypeop}
   |index_entry:I{fn,17}
   |original_def_cmdname:{deftypeop}
    *argument C13
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:Operation18}
     {spaces: }
     *def_class C1
      *bracketed_arg C3 l74
       {ignorable_delimiter:{}
       {normal_text:W;indow}
       {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@code C1 l74
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:int}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *bracketed_arg C3 l74
       {ignorable_delimiter:{}
       {normal_text:e;xpose}
       {ignorable_delimiter:}}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:type}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {ignorable_space:\\n}
   *normal_command@end C1 l75
   |text_arg:{deftypeop}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypeop}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypeop C2 l77
   *arguments_line C1 l77
   |def_command:{deftypeop}
   |index_entry:I{fn,18}
   |original_def_cmdname:{deftypeop}
    *argument C13
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:Operation19}
     {spaces: }
     *def_class C1
      *bracketed_arg C3 l77
       {ignorable_delimiter:{}
       {normal_text:;Window}
       {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@code C1 l77
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:int}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *bracketed_arg C3 l77
       {ignorable_delimiter:{}
       {normal_text:;expose}
       {ignorable_delimiter:}}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:type}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {ignorable_space:\\n}
   *normal_command@end C1 l78
   |text_arg:{deftypeop}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypeop}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypeop C2 l80
   *arguments_line C1 l80
   |def_command:{deftypeop}
   |index_entry:I{fn,19}
   |original_def_cmdname:{deftypeop}
    *argument C13
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:Operation20}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:W;indow}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@code C1 l80
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:int}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:e;xpose}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:type}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {ignorable_space:\\n}
   *normal_command@end C1 l81
   |text_arg:{deftypeop}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypeop}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypeop C2 l83
   *arguments_line C1 l83
   |def_command:{deftypeop}
   |index_entry:I{fn,20}
   |original_def_cmdname:{deftypeop}
    *argument C13
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:Operation21}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       {normal_text:;Window}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@code C1 l83
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:int}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:;expose}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       {normal_text:type}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:arg}
     {ignorable_space:\\n}
   *normal_command@end C1 l84
   |text_arg:{deftypeop}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypeop}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypeop C2 l86
   *arguments_line C1 l86
   |def_command:{deftypeop}
   |index_entry:I{fn,21}
   |original_def_cmdname:{deftypeop}
    *argument C9
     {ignorable_space: }
     *def_category C1
      *def_line_arg C2
       {normal_text:Command}
       *normal_command@code C1 l86
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:com}
         {ignorable_delimiter:}}
     {spaces: }
     *def_class C1
      *bracketed_arg C4 l86
       {ignorable_delimiter:{}
       {normal_text:Window}
       *normal_command@code C1 l86
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:int}
         {ignorable_delimiter:}}
       {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *def_line_arg C2
       {normal_text:expose}
       *normal_command@var C1 l86
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:exp}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:name}
     {ignorable_space:\\n}
   *normal_command@end C1 l87
   |text_arg:{deftypeop}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypeop}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@defun C2 l89
   *arguments_line C1 l89
   |def_command:{defun}
   |index_entry:I{fn,22}
   |original_def_cmdname:{defun}
    *argument C11
     (a){ignorable_space: }
     *def_category C1
     |added_for_definition:{1}
      *def_line_arg C1
       {normal_text:Function}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:apply}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:function}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:&rest}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:arguments}
     {ignorable_space:\\n}
   *normal_command@end C1 l90
   |text_arg:{defun}
    *argument C3
     {ignorable_space: }
     {normal_text:defun}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deffn C2 l92
   *arguments_line C1 l92
   |def_command:{deffn}
   |index_entry:I{fn,23}
   |original_def_cmdname:{deffn}
    *argument C9
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       *normal_command@var C1 l92
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A1}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@var C1 l92
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A2}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l92
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A3}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l92
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A4}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l93
   |text_arg:{deffn}
    *argument C3
     {ignorable_space: }
     {normal_text:deffn}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deffn C2 l95
   *arguments_line C1 l95
   |def_command:{deffn}
   |index_entry:I{fn,24}
   |original_def_cmdname:{deffn}
    *argument C9
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       *normal_command@code C1 l95
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A1}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@code C1 l95
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A2}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@code C1 l95
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A3}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@code C1 l95
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A4}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l96
   |text_arg:{deffn}
    *argument C3
     {ignorable_space: }
     {normal_text:deffn}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@defvr C2 l98
   *arguments_line C1 l98
   |def_command:{defvr}
   |index_entry:I{vr,5}
   |original_def_cmdname:{defvr}
    *argument C9
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       *normal_command@var C1 l98
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A1}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@var C1 l98
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A2}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l98
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A3}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l98
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A4}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l99
   |text_arg:{defvr}
    *argument C3
     {ignorable_space: }
     {normal_text:defvr}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@defvr C2 l101
   *arguments_line C1 l101
   |def_command:{defvr}
   |index_entry:I{vr,6}
   |original_def_cmdname:{defvr}
    *argument C9
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       *normal_command@code C1 l101
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A1}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@code C1 l101
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A2}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@code C1 l101
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A3}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@code C1 l101
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A4}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l102
   |text_arg:{defvr}
    *argument C3
     {ignorable_space: }
     {normal_text:defvr}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypefn C2 l104
   *arguments_line C1 l104
   |def_command:{deftypefn}
   |index_entry:I{fn,25}
   |original_def_cmdname:{deftypefn}
    *argument C11
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       *normal_command@var C1 l104
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A1}
         {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@var C1 l104
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A2}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@var C1 l104
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A3}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l104
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A4}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l104
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A5}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l105
   |text_arg:{deftypefn}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypefn}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypefn C2 l107
   *arguments_line C1 l107
   |def_command:{deftypefn}
   |index_entry:I{fn,26}
   |original_def_cmdname:{deftypefn}
    *argument C11
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       *normal_command@code C1 l107
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A1}
         {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@code C1 l107
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A2}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@code C1 l107
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A3}
         {ignorable_delimiter:}}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       *normal_command@code C1 l107
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A4}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@code C1 l107
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A5}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l108
   |text_arg:{deftypefn}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypefn}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypevr C2 l110
   *arguments_line C1 l110
   |def_command:{deftypevr}
   |index_entry:I{vr,7}
   |original_def_cmdname:{deftypevr}
    *argument C11
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       *normal_command@var C1 l110
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A1}
         {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@var C1 l110
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A2}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@var C1 l110
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A3}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l110
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A4}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l110
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A5}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l111
   |text_arg:{deftypevr}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypevr}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypevr C2 l113
   *arguments_line C1 l113
   |def_command:{deftypevr}
   |index_entry:I{vr,8}
   |original_def_cmdname:{deftypevr}
    *argument C11
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       *normal_command@code C1 l113
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A1}
         {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@t C1 l113
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A2}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@code C1 l113
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A3}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@code C1 l113
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A4}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@code C1 l113
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A5}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l114
   |text_arg:{deftypevr}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypevr}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftp C2 l116
   *arguments_line C1 l116
   |def_command:{deftp}
   |index_entry:I{tp,2}
   |original_def_cmdname:{deftp}
    *argument C9
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       *normal_command@var C1 l116
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A1}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@var C1 l116
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A2}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l116
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A3}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l116
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A4}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l117
   |text_arg:{deftp}
    *argument C3
     {ignorable_space: }
     {normal_text:deftp}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftp C2 l119
   *arguments_line C1 l119
   |def_command:{deftp}
   |index_entry:I{tp,3}
   |original_def_cmdname:{deftp}
    *argument C9
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       *normal_command@code C1 l119
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A1}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@code C1 l119
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A2}
         {ignorable_delimiter:}}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       *normal_command@code C1 l119
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A3}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@code C1 l119
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A4}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l120
   |text_arg:{deftp}
    *argument C3
     {ignorable_space: }
     {normal_text:deftp}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@defcv C2 l122
   *arguments_line C1 l122
   |def_command:{defcv}
   |index_entry:I{vr,9}
   |original_def_cmdname:{defcv}
    *argument C11
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       *normal_command@var C1 l122
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A1}
         {ignorable_delimiter:}}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       *normal_command@var C1 l122
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A2}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@var C1 l122
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A3}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l122
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A4}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l122
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A5}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l123
   |text_arg:{defcv}
    *argument C3
     {ignorable_space: }
     {normal_text:defcv}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftp C2 l125
   *arguments_line C1 l125
   |def_command:{deftp}
   |index_entry:I{tp,4}
   |original_def_cmdname:{deftp}
    *argument C11
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       *normal_command@code C1 l125
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A1}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@code C1 l125
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A2}
         {ignorable_delimiter:}}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       *normal_command@code C1 l125
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A3}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@code C1 l125
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A4}
         {ignorable_delimiter:}}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       *normal_command@code C1 l125
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A5}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l126
   |text_arg:{deftp}
    *argument C3
     {ignorable_space: }
     {normal_text:deftp}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypecv C2 l128
   *arguments_line C1 l128
   |def_command:{deftypecv}
   |index_entry:I{vr,10}
   |original_def_cmdname:{deftypecv}
    *argument C13
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       *normal_command@var C1 l128
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A1}
         {ignorable_delimiter:}}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       *normal_command@var C1 l128
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A2}
         {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@var C1 l128
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A3}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@var C1 l128
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A4}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l128
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A5}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l128
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A6}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l129
   |text_arg:{deftypecv}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypecv}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypecv C2 l131
   *arguments_line C1 l131
   |def_command:{deftypecv}
   |index_entry:I{vr,11}
   |original_def_cmdname:{deftypecv}
    *argument C13
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       *normal_command@code C1 l131
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A1}
         {ignorable_delimiter:}}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       *normal_command@code C1 l131
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A2}
         {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@option C1 l131
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A3}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@code C1 l131
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A4}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@code C1 l131
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A5}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@code C1 l131
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A6}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l132
   |text_arg:{deftypecv}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypecv}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@defop C2 l134
   *arguments_line C1 l134
   |def_command:{defop}
   |index_entry:I{fn,27}
   |original_def_cmdname:{defop}
    *argument C11
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       *normal_command@var C1 l134
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A1}
         {ignorable_delimiter:}}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       *normal_command@var C1 l134
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A2}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@var C1 l134
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A3}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l134
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A4}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l134
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A5}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l135
   |text_arg:{defop}
    *argument C3
     {ignorable_space: }
     {normal_text:defop}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@defop C2 l137
   *arguments_line C1 l137
   |def_command:{defop}
   |index_entry:I{fn,28}
   |original_def_cmdname:{defop}
    *argument C11
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       *normal_command@code C1 l137
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A1}
         {ignorable_delimiter:}}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       *normal_command@code C1 l137
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A2}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@code C1 l137
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A3}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@code C1 l137
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A4}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@code C1 l137
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A5}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l138
   |text_arg:{defop}
    *argument C3
     {ignorable_space: }
     {normal_text:defop}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypeop C2 l140
   *arguments_line C1 l140
   |def_command:{deftypeop}
   |index_entry:I{fn,29}
   |original_def_cmdname:{deftypeop}
    *argument C13
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       *normal_command@var C1 l140
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A1}
         {ignorable_delimiter:}}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       *normal_command@var C1 l140
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A2}
         {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@var C1 l140
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A3}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@var C1 l140
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A4}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l140
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A5}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l140
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A6}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l141
   |text_arg:{deftypeop}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypeop}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypeop C2 l143
   *arguments_line C1 l143
   |def_command:{deftypeop}
   |index_entry:I{fn,30}
   |original_def_cmdname:{deftypeop}
    *argument C13
     {ignorable_space: }
     *def_category C1
      *def_line_arg C1
       *normal_command@code C1 l143
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A1}
         {ignorable_delimiter:}}
     {spaces: }
     *def_class C1
      *def_line_arg C1
       *normal_command@code C1 l143
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A2}
         {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *def_line_arg C1
       *normal_command@code C1 l143
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A3}
         {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       *normal_command@code C1 l143
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A4}
         {ignorable_delimiter:}}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       *normal_command@code C1 l143
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A5}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@code C1 l143
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A6}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l144
   |text_arg:{deftypeop}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypeop}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypefn C2 l146
   *arguments_line C1 l146
   |def_command:{deftypefn}
   |index_entry:I{fn,31}
   |original_def_cmdname:{deftypefn}
    *argument C15
     {ignorable_space: }
     *def_category C1
      *bracketed_arg C3 l146
       {ignorable_delimiter:{}
       {normal_text:code then var}
       {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *bracketed_arg C3 l146
       {ignorable_delimiter:{}
       {normal_text:ret_type}
       {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *bracketed_arg C3 l146
       {ignorable_delimiter:{}
       {normal_text:fun_name}
       {ignorable_delimiter:}}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       *normal_command@code C1 l146
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A1}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l146
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A2}
         {ignorable_delimiter:}}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       *normal_command@code C1 l146
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A3}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l146
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A4}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l147
   |text_arg:{deftypefn}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypefn}
     {ignorable_space:\\n}
  {empty_line:\\n}
  *normal_command@deftypefn C2 l149
   *arguments_line C1 l149
   |def_command:{deftypefn}
   |index_entry:I{fn,32}
   |original_def_cmdname:{deftypefn}
    *argument C15
     {ignorable_space: }
     *def_category C1
      *bracketed_arg C3 l149
       {ignorable_delimiter:{}
       {normal_text:var then code}
       {ignorable_delimiter:}}
     {spaces: }
     *def_type C1
      *bracketed_arg C3 l149
       {ignorable_delimiter:{}
       {normal_text:ret_type1}
       {ignorable_delimiter:}}
     {spaces: }
     *def_name C1
      *bracketed_arg C3 l149
       {ignorable_delimiter:{}
       {normal_text:fun_name1}
       {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l149
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A1}
         {ignorable_delimiter:}}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       *normal_command@code C1 l149
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A2}
         {ignorable_delimiter:}}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       *normal_command@var C1 l149
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A3}
         {ignorable_delimiter:}}
     {spaces: }
     *def_typearg C1
      *def_line_arg C1
       *normal_command@code C1 l149
        *argument C3
         {ignorable_delimiter:{}
         {normal_text:A4}
         {ignorable_delimiter:}}
     {ignorable_space:\\n}
   *normal_command@end C1 l150
   |text_arg:{deftypefn}
    *argument C3
     {ignorable_space: }
     {normal_text:deftypefn}
     {ignorable_space:\\n}
';


$result_texis{'all_commands_delimiters'} = '@deffn Command @var{forward--char} @var{nchars} {argument2} {argument3}         (arg in brace, [something @var{in v--ar}, @b{in, b} {, comma} a@var{pref} p]) last
@end deffn

@defvr Variable fill-column {argument1} {argument2}         (arg in brace, [something @var{in v--ar}, @b{in, b} {, comma} a@var{pref} p]) last
@end defvr

@deftypefn {Library Function} int foobar (int @var{foo}, float @var{bar})
@end deftypefn

@deftypefn {Library Function} int foobar (int @var{foo}, float @var{bar})         (arg in brace, {[something} @var{in v--ar}, @b{in, b} {, comma} a@var{pref} p]) ct@*@* last
@end deftypefn

@deftypefn {Library Function} int foobug {[something}
@end deftypefn

@deftypefn stacks private push (@var{s}:in out stack;                  @var{n}:in integer) ; ;barg aarg; ; end
@end deftypefn

@deftypevr {Global Flag} int enable         (arg in brace, [something @var{in v--ar}, @b{in, b} {, comma} a@var{pref} p]) last
@end deftypevr

@deftp {Data type} pair car cdr         (arg in brace, [something @var{in v--ar}, @b{in, b} {, comma} a@var{pref} p]) last
@end deftp

@defcv {Class Option} Window border-pattern         (arg in brace, [something @var{in v--ar}, @b{in, b} {, comma} a@var{pref} p]) last
@end defcv

@deftypecv {Class Option2} Window @code{int} border-pattern         (arg in brace, [something @var{in v--ar}, @b{in, b} {, comma} a@var{pref} p]) last
@end deftypecv

@defop Operation windows expose         (arg in brace, [something @var{in v--ar}, @b{in, b} {, comma} a@var{pref} p]) last
@end defop

@deftypeop Operation2 W,indow @code{int} expose         (arg in brace, [something @var{in v--ar}, @b{in, b} {, comma} a@var{pref} p]) last
@end deftypeop

@deftypeop Operation5 Window @code{int} expose type arg
@end deftypeop

@deftypeop Operation3 {W,indow} @code{int} {e,xpose} type arg
@end deftypeop

@deftypeop Operation4 {,Window} @code{int} {,expose} type arg
@end deftypeop

@deftypeop Operation6 W,indow @code{int} e,xpose type arg
@end deftypeop

@deftypeop Operation7 ,Window @code{int} ,expose type arg
@end deftypeop

@deftypeop Operation13 {W)indow} @code{int} {e)xpose} type arg
@end deftypeop

@deftypeop Operation14 {)Window} @code{int} {)expose} type arg
@end deftypeop

@deftypeop Operation16 W)indow @code{int} e)xpose type arg
@end deftypeop

@deftypeop Operation17 )Window @code{int} )expose type arg
@end deftypeop

@deftypeop Operation18 {W;indow} @code{int} {e;xpose} type arg
@end deftypeop

@deftypeop Operation19 {;Window} @code{int} {;expose} type arg
@end deftypeop

@deftypeop Operation20 W;indow @code{int} e;xpose type arg
@end deftypeop

@deftypeop Operation21 ;Window @code{int} ;expose type arg
@end deftypeop

@deftypeop Command@code{com} {Window@code{int}} expose@var{exp} name
@end deftypeop

@defun apply function &rest arguments
@end defun

@deffn @var{A1} @var{A2} @var{A3} @var{A4}
@end deffn

@deffn @code{A1} @code{A2} @code{A3} @code{A4}
@end deffn

@defvr @var{A1} @var{A2} @var{A3} @var{A4}
@end defvr

@defvr @code{A1} @code{A2} @code{A3} @code{A4}
@end defvr

@deftypefn @var{A1} @var{A2} @var{A3} @var{A4} @var{A5}
@end deftypefn

@deftypefn @code{A1} @code{A2} @code{A3} @code{A4} @code{A5}
@end deftypefn

@deftypevr @var{A1} @var{A2} @var{A3} @var{A4} @var{A5}
@end deftypevr

@deftypevr @code{A1} @t{A2} @code{A3} @code{A4} @code{A5}
@end deftypevr

@deftp @var{A1} @var{A2} @var{A3} @var{A4}
@end deftp

@deftp @code{A1} @code{A2} @code{A3} @code{A4}
@end deftp

@defcv @var{A1} @var{A2} @var{A3} @var{A4} @var{A5}
@end defcv

@deftp @code{A1} @code{A2} @code{A3} @code{A4} @code{A5}
@end deftp

@deftypecv @var{A1} @var{A2} @var{A3} @var{A4} @var{A5} @var{A6}
@end deftypecv

@deftypecv @code{A1} @code{A2} @option{A3} @code{A4} @code{A5} @code{A6}
@end deftypecv

@defop @var{A1} @var{A2} @var{A3} @var{A4} @var{A5}
@end defop

@defop @code{A1} @code{A2} @code{A3} @code{A4} @code{A5}
@end defop

@deftypeop @var{A1} @var{A2} @var{A3} @var{A4} @var{A5} @var{A6}
@end deftypeop

@deftypeop @code{A1} @code{A2} @code{A3} @code{A4} @code{A5} @code{A6}
@end deftypeop

@deftypefn {code then var} {ret_type} {fun_name} @code{A1} @var{A2} @code{A3} @var{A4}
@end deftypefn

@deftypefn {var then code} {ret_type1} {fun_name1} @var{A1} @code{A2} @var{A3} @code{A4}
@end deftypefn
';


$result_texts{'all_commands_delimiters'} = 'Command: forward--char nchars argument2 argument3         (arg in brace, [something in v--ar, in, b , comma apref p]) last

Variable: fill-column argument1 argument2         (arg in brace, [something in v--ar, in, b , comma apref p]) last

Library Function: int foobar (int foo, float bar)

Library Function: int foobar (int foo, float bar)         (arg in brace, [something in v--ar, in, b , comma apref p]) ct

 last

Library Function: int foobug [something

stacks: private push (s:in out stack;                  n:in integer) ; ;barg aarg; ; end

Global Flag: int enable (arg in brace, [something in v--ar, in, b , comma apref p]) last

Data type: pair car cdr         (arg in brace, [something in v--ar, in, b , comma apref p]) last

Class Option of Window: border-pattern (arg in brace, [something in v--ar, in, b , comma apref p]) last

Class Option2 of Window: int border-pattern (arg in brace, [something in v--ar, in, b , comma apref p]) last

Operation on windows: expose (arg in brace, [something in v--ar, in, b , comma apref p]) last

Operation2 on W,indow: int expose (arg in brace, [something in v--ar, in, b , comma apref p]) last

Operation5 on Window: int expose type arg

Operation3 on W,indow: int e,xpose type arg

Operation4 on ,Window: int ,expose type arg

Operation6 on W,indow: int e,xpose type arg

Operation7 on ,Window: int ,expose type arg

Operation13 on W)indow: int e)xpose type arg

Operation14 on )Window: int )expose type arg

Operation16 on W)indow: int e)xpose type arg

Operation17 on )Window: int )expose type arg

Operation18 on W;indow: int e;xpose type arg

Operation19 on ;Window: int ;expose type arg

Operation20 on W;indow: int e;xpose type arg

Operation21 on ;Window: int ;expose type arg

Commandcom on Windowint: exposeexp name

Function: apply function &rest arguments

A1: A2 A3 A4

A1: A2 A3 A4

A1: A2 A3 A4

A1: A2 A3 A4

A1: A2 A3 A4 A5

A1: A2 A3 A4 A5

A1: A2 A3 A4 A5

A1: A2 A3 A4 A5

A1: A2 A3 A4

A1: A2 A3 A4

A1 of A2: A3 A4 A5

A1: A2 A3 A4 A5

A1 of A2: A3 A4 A5 A6

A1 of A2: A3 A4 A5 A6

A1 on A2: A3 A4 A5

A1 on A2: A3 A4 A5

A1 on A2: A3 A4 A5 A6

A1 on A2: A3 A4 A5 A6

code then var: ret_type fun_name A1 A2 A3 A4

var then code: ret_type1 fun_name1 A1 A2 A3 A4
';

$result_errors{'all_commands_delimiters'} = '* W l2|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l6|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l9|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l13|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l16|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l20|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l24|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l28|entry for index `tp\' outside of any node
 warning: entry for index `tp\' outside of any node

* W l32|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l36|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l40|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l44|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l47|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l50|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l53|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l56|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l59|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l62|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l65|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l68|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l71|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l74|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l77|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l80|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l83|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l86|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l89|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l92|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l95|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l98|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l101|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l104|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l107|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l110|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l113|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l116|entry for index `tp\' outside of any node
 warning: entry for index `tp\' outside of any node

* W l119|entry for index `tp\' outside of any node
 warning: entry for index `tp\' outside of any node

* W l122|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l125|entry for index `tp\' outside of any node
 warning: entry for index `tp\' outside of any node

* W l128|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l131|entry for index `vr\' outside of any node
 warning: entry for index `vr\' outside of any node

* W l134|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l137|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l140|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l143|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l146|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

* W l149|entry for index `fn\' outside of any node
 warning: entry for index `fn\' outside of any node

';

$result_nodes_list{'all_commands_delimiters'} = '';

$result_sections_list{'all_commands_delimiters'} = '';

$result_sectioning_root{'all_commands_delimiters'} = '';

$result_headings_list{'all_commands_delimiters'} = '';

$result_indices_sort_strings{'all_commands_delimiters'} = 'fn:
 ,expose on ,Window
 ,expose on ,Window
 ;expose on ;Window
 ;expose on ;Window
 )expose on )Window
 )expose on )Window
 A2
 A2
 A3
 A3
 A3 on A2
 A3 on A2
 A4 on A2
 A4 on A2
 apply
 e,xpose on W,indow
 e,xpose on W,indow
 e;xpose on W;indow
 e;xpose on W;indow
 e)xpose on W)indow
 e)xpose on W)indow
 expose on W,indow
 expose on Window
 expose on windows
 foobar
 foobar
 foobug
 forward--char
 fun_name
 fun_name1
 name on Windowint
 push
tp:
 A2
 A2
 A2
 pair
vr:
 A2
 A2
 A3
 A3
 A3 of A2
 A4 of A2
 A4 of A2
 border-pattern of Window
 border-pattern of Window
 enable
 fill-column
';


$result_converted{'plaintext'}->{'all_commands_delimiters'} = ' -- Command: FORWARD--CHAR NCHARS argument2 argument3 (arg in brace,
          [something IN V--AR, in, b , comma aPREF p]) last

 -- Variable: fill-column argument1 argument2 (arg in brace, [something
          IN V--AR, in, b , comma aPREF p]) last

 -- Library Function: int foobar (int FOO, float BAR)

 -- Library Function: int foobar (int FOO, float BAR) (arg in brace,
          [something IN V--AR, in, b , comma aPREF p]) ct

          last

 -- Library Function: int foobug [something

 -- stacks: private push (S:in out stack; N:in integer) ; ;barg aarg; ;
          end

 -- Global Flag: int enable (arg in brace, [something IN V--AR, in, b ,
          comma aPREF p]) last

 -- Data type: pair car cdr (arg in brace, [something IN V--AR, in, b ,
          comma aPREF p]) last

 -- Class Option of Window: border-pattern (arg in brace, [something IN
          V--AR, in, b , comma aPREF p]) last

 -- Class Option2 of Window: int border-pattern (arg in brace,
          [something IN V--AR, in, b , comma aPREF p]) last

 -- Operation on windows: expose (arg in brace, [something IN V--AR, in,
          b , comma aPREF p]) last

 -- Operation2 on W,indow: int expose (arg in brace, [something IN
          V--AR, in, b , comma aPREF p]) last

 -- Operation5 on Window: int expose type arg

 -- Operation3 on W,indow: int e,xpose type arg

 -- Operation4 on ,Window: int ,expose type arg

 -- Operation6 on W,indow: int e,xpose type arg

 -- Operation7 on ,Window: int ,expose type arg

 -- Operation13 on W)indow: int e)xpose type arg

 -- Operation14 on )Window: int )expose type arg

 -- Operation16 on W)indow: int e)xpose type arg

 -- Operation17 on )Window: int )expose type arg

 -- Operation18 on W;indow: int e;xpose type arg

 -- Operation19 on ;Window: int ;expose type arg

 -- Operation20 on W;indow: int e;xpose type arg

 -- Operation21 on ;Window: int ;expose type arg

 -- Commandcom on Windowint: exposeEXP name

 -- Function: apply function &rest arguments

 -- A1: A2 A3 A4

 -- A1: A2 A3 A4

 -- A1: A2 A3 A4

 -- A1: A2 A3 A4

 -- A1: A2 A3 A4 A5

 -- A1: A2 A3 A4 A5

 -- A1: A2 A3 A4 A5

 -- A1: A2 A3 A4 A5

 -- A1: A2 A3 A4

 -- A1: A2 A3 A4

 -- A1 of A2: A3 A4 A5

 -- A1: A2 A3 A4 A5

 -- A1 of A2: A3 A4 A5 A6

 -- A1 of A2: A3 A4 A5 A6

 -- A1 on A2: A3 A4 A5

 -- A1 on A2: A3 A4 A5

 -- A1 on A2: A3 A4 A5 A6

 -- A1 on A2: A3 A4 A5 A6

 -- code then var: ret_type fun_name A1 A2 A3 A4

 -- var then code: ret_type1 fun_name1 A1 A2 A3 A4
';

$result_converted_sort_strings{'plaintext'}->{'all_commands_delimiters'} = 'fn:
 ,expose on ,Window
 ,expose on ,Window
 ;expose on ;Window
 ;expose on ;Window
 )expose on )Window
 )expose on )Window
 A2
 A2
 A3
 A3
 A3 on A2
 A3 on A2
 A4 on A2
 A4 on A2
 apply
 e,xpose on W,indow
 e,xpose on W,indow
 e;xpose on W;indow
 e;xpose on W;indow
 e)xpose on W)indow
 e)xpose on W)indow
 expose on W,indow
 expose on Window
 expose on windows
 foobar
 foobar
 foobug
 forward--char
 fun_name
 fun_name1
 name on Windowint
 push
tp:
 A2
 A2
 A2
 pair
vr:
 A2
 A2
 A3
 A3
 A3 of A2
 A4 of A2
 A4 of A2
 border-pattern of Window
 border-pattern of Window
 enable
 fill-column
';

1;
