use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'api_doc_with_linemacro'} = '*document_root C1
 *before_node_section C2
  *preamble C7
   *normal_command@linemacro C3 l1
   |formal_args:A{param|type}
   |macro_name:{param}
    *arguments_line C3
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:param}
      {ignorable_space_after: }
     *line_following_arg C2
      {ignorable_delimiter:{}
      {raw:param}
     *line_following_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:type}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:@defline Parameter @var{\\param\\} @code{ : \\type\\}\\n}
    *normal_command@end C1 l3
    |text_arg:{linemacro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:linemacro}
      {ignorable_space_after:\\n}
   *normal_command@linemacro C3 l4
   |formal_args:A{param|type}
   |macro_name:{returns}
    *arguments_line C3
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:returns}
      {ignorable_space_after: }
     *line_following_arg C2
      {ignorable_delimiter:{}
      {raw:param}
     *line_following_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:type}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:@defline {Return Value} @var{\\param\\} @code{ : \\type\\}\\n}
    *normal_command@end C1 l6
    |text_arg:{linemacro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:linemacro}
      {ignorable_space_after:\\n}
   *normal_command@linemacro C3 l7
   |formal_args:A{exception}
   |macro_name:{raises}
    *arguments_line C2
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:raises}
      {ignorable_space_after: }
     *line_following_arg C4
      {ignorable_delimiter:{}
      {raw:exception}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:@defline {Exception} \\exception\\\\n}
    *normal_command@end C1 l9
    |text_arg:{linemacro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:linemacro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@set C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:txidefnamenospace}
     {ignorable_space_after:\\n}
   *normal_command@clear C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:txicodevaristt}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
  *normal_command@defblock C4 l14
   *arguments_line C1
    *line_arg C1
     {ignorable_leading_space:\\n}
   *normal_command@defline C1 l15
   |def_command:{defline}
   |omit_def_name_space:{1}
   |original_def_cmdname:{defline}
    *line_arg C21
     {ignorable_leading_space: }
     *def_category C1
      *def_line_arg C1
       {normal_text:Function}
     {spaces: }
     *def_name C1
      *def_line_arg C1
       {normal_text:fft.fft}
     {spaces: }
     {delimiter:(}
     *def_arg C1
      *def_line_arg C1
       {normal_text:a}
     {delimiter:,}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:n=}
     *def_arg C1
      *def_line_arg C1
       *normal_command@code C1 l15
        *brace_arg C3
         {ignorable_delimiter:{}
         {normal_text:None}
         {ignorable_delimiter:}}
     {delimiter:,}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:axis=}
     *def_arg C1
      *def_line_arg C1
       *normal_command@code C1 l15
        *brace_arg C3
         {ignorable_delimiter:{}
         {normal_text:-1}
         {ignorable_delimiter:}}
     {delimiter:,}
     {spaces: }
     *def_arg C1
      *def_line_arg C1
       {normal_text:norm=}
     *def_arg C1
      *def_line_arg C1
       *normal_command@code C1 l15
        *brace_arg C3
         {ignorable_delimiter:{}
         {normal_text:None}
         {ignorable_delimiter:}}
     {delimiter:)}
     {ignorable_space_after:\\n}
   *def_item C4
    *paragraph C1
     {normal_text:Compute the one-dimensional discrete Fourier Transform.\\n}
    {empty_line:\\n}
    *normal_command@defblock C12 l18
     *arguments_line C1
      *line_arg C1
      >SOURCEMARKS
      >linemacro_expansion<start;1>
       >*linemacro_call@param C2
        >*line_following_arg C2
         >{ignorable_leading_space: }
         >{raw:a}
        >*line_following_arg C2
         >{ignorable_leading_space: }
         >{raw:array_like}
       {ignorable_leading_space:\\n}
     *normal_command@defline C1 l19:@param
     |def_command:{defline}
     |omit_def_name_space:{1}
     |original_def_cmdname:{defline}
      *line_arg C7
       {ignorable_leading_space: }
       *def_category C1
        *def_line_arg C1
         {normal_text:Parameter}
       {spaces: }
       *def_name C1
        *def_line_arg C1
         *normal_command@var C1 l19:@param
          *brace_arg C3
           {ignorable_delimiter:{}
           {normal_text:a}
           {ignorable_delimiter:}}
       {spaces: }
       *def_arg C1
        *def_line_arg C1
         *normal_command@code C1 l19:@param
         >SOURCEMARKS
         >linemacro_expansion<end;1>
          *brace_arg C3
           {ignorable_delimiter:{}
           {normal_text: : array_like}
           {ignorable_delimiter:}}
       {ignorable_space_after:\\n}
     *def_item C2
      *paragraph C1
       {normal_text:Input array, can be complex.\\n}
      {empty_line:\\n}
      >SOURCEMARKS
      >linemacro_expansion<start;2><p:1>
       >*linemacro_call@param C2
        >*line_following_arg C2
         >{ignorable_leading_space: }
         >{raw:n}
        >*line_following_arg C2
         >{ignorable_leading_space: }
         >{raw:int, optional}
     *normal_command@defline C1 l22:@param
     |def_command:{defline}
     |omit_def_name_space:{1}
     |original_def_cmdname:{defline}
      *line_arg C7
       {ignorable_leading_space: }
       *def_category C1
        *def_line_arg C1
         {normal_text:Parameter}
       {spaces: }
       *def_name C1
        *def_line_arg C1
         *normal_command@var C1 l22:@param
          *brace_arg C3
           {ignorable_delimiter:{}
           {normal_text:n}
           {ignorable_delimiter:}}
       {spaces: }
       *def_arg C1
        *def_line_arg C1
         *normal_command@code C1 l22:@param
         >SOURCEMARKS
         >linemacro_expansion<end;2>
          *brace_arg C3
           {ignorable_delimiter:{}
           {normal_text: : int, optional}
           {ignorable_delimiter:}}
       {ignorable_space_after:\\n}
     *def_item C2
      *paragraph C4
       {normal_text:Length of the transformed axis of the output.\\n}
       {normal_text:If }
       *normal_command@var C1 l24
        *brace_arg C3
         {ignorable_delimiter:{}
         {normal_text:n}
         {ignorable_delimiter:}}
       {normal_text: is smaller than the length of the input, the input is cropped.\\n}
      {empty_line:\\n}
      >SOURCEMARKS
      >linemacro_expansion<start;3><p:1>
       >*linemacro_call@param C2
        >*line_following_arg C2
         >{ignorable_leading_space: }
         >{raw:axis}
        >*line_following_arg C2
         >{ignorable_leading_space: }
         >{raw:int, optional}
     *normal_command@defline C1 l26:@param
     |def_command:{defline}
     |omit_def_name_space:{1}
     |original_def_cmdname:{defline}
      *line_arg C7
       {ignorable_leading_space: }
       *def_category C1
        *def_line_arg C1
         {normal_text:Parameter}
       {spaces: }
       *def_name C1
        *def_line_arg C1
         *normal_command@var C1 l26:@param
          *brace_arg C3
           {ignorable_delimiter:{}
           {normal_text:axis}
           {ignorable_delimiter:}}
       {spaces: }
       *def_arg C1
        *def_line_arg C1
         *normal_command@code C1 l26:@param
         >SOURCEMARKS
         >linemacro_expansion<end;3>
          *brace_arg C3
           {ignorable_delimiter:{}
           {normal_text: : int, optional}
           {ignorable_delimiter:}}
       {ignorable_space_after:\\n}
     *def_item C2
      *paragraph C1
       {normal_text:Axis over which to compute the FFT.\\n}
      {empty_line:\\n}
      >SOURCEMARKS
      >linemacro_expansion<start;4><p:1>
       >*linemacro_call@returns C2
        >*line_following_arg C2
         >{ignorable_leading_space: }
         >{raw:out}
        >*line_following_arg C2
         >{ignorable_leading_space: }
         >{raw:complex ndarray}
     *normal_command@defline C1 l29:@returns
     |def_command:{defline}
     |omit_def_name_space:{1}
     |original_def_cmdname:{defline}
      *line_arg C7
       {ignorable_leading_space: }
       *def_category C1
        *bracketed_arg C1 l29:@returns
         {normal_text:Return Value}
       {spaces: }
       *def_name C1
        *def_line_arg C1
         *normal_command@var C1 l29:@returns
          *brace_arg C3
           {ignorable_delimiter:{}
           {normal_text:out}
           {ignorable_delimiter:}}
       {spaces: }
       *def_arg C1
        *def_line_arg C1
         *normal_command@code C1 l29:@returns
         >SOURCEMARKS
         >linemacro_expansion<end;4>
          *brace_arg C3
           {ignorable_delimiter:{}
           {normal_text: : complex ndarray}
           {ignorable_delimiter:}}
       {ignorable_space_after:\\n}
     *def_item C2
      *paragraph C1
       {normal_text:The truncated or zero-padded input.\\n}
      {empty_line:\\n}
      >SOURCEMARKS
      >linemacro_expansion<start;5><p:1>
       >*linemacro_call@raises C1
        >*line_following_arg C2
         >{ignorable_leading_space: }
         >{raw:IndexError}
     *normal_command@defline C1 l32:@raises
     |def_command:{defline}
     |omit_def_name_space:{1}
     |original_def_cmdname:{defline}
      *line_arg C5
       {ignorable_leading_space: }
       *def_category C1
        *bracketed_arg C1 l32:@raises
         {normal_text:Exception}
       {spaces: }
       *def_name C1
        *def_line_arg C1
         {normal_text:IndexError}
         >SOURCEMARKS
         >linemacro_expansion<end;5><p:10>
       {ignorable_space_after:\\n}
     *def_item C2
      *paragraph C5
       {normal_text:If }
       *normal_command@var C1 l33
        *brace_arg C3
         {ignorable_delimiter:{}
         {normal_text:axis}
         {ignorable_delimiter:}}
       {normal_text: is not a valid axis of }
       *normal_command@var C1 l33
        *brace_arg C3
         {ignorable_delimiter:{}
         {normal_text:a}
         {ignorable_delimiter:}}
       {normal_text:.\\n}
      {empty_line:\\n}
     *normal_command@end C1 l35
     |text_arg:{defblock}
      *line_arg C3
       {ignorable_leading_space: }
       {normal_text:defblock}
       {ignorable_space_after:\\n}
    {empty_line:\\n}
   *normal_command@end C1 l37
   |text_arg:{defblock}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:defblock}
     {ignorable_space_after:\\n}
';


$result_texis{'api_doc_with_linemacro'} = '@linemacro param {param, type}
@defline Parameter @var{\\param\\} @code{ : \\type\\}
@end linemacro
@linemacro returns {param, type}
@defline {Return Value} @var{\\param\\} @code{ : \\type\\}
@end linemacro
@linemacro raises {exception}
@defline {Exception} \\exception\\
@end linemacro

@set txidefnamenospace
@clear txicodevaristt

@defblock
@defline Function fft.fft (a, n=@code{None}, axis=@code{-1}, norm=@code{None})
Compute the one-dimensional discrete Fourier Transform.

@defblock
@defline Parameter @var{a} @code{ : array_like}
Input array, can be complex.

@defline Parameter @var{n} @code{ : int, optional}
Length of the transformed axis of the output.
If @var{n} is smaller than the length of the input, the input is cropped.

@defline Parameter @var{axis} @code{ : int, optional}
Axis over which to compute the FFT.

@defline {Return Value} @var{out} @code{ : complex ndarray}
The truncated or zero-padded input.

@defline {Exception} IndexError
If @var{axis} is not a valid axis of @var{a}.

@end defblock

@end defblock
';


$result_texts{'api_doc_with_linemacro'} = '

Function: fft.fft (a, n=None, axis=-1, norm=None)
Compute the one-dimensional discrete Fourier Transform.

Parameter: a  : array_like
Input array, can be complex.

Parameter: n  : int, optional
Length of the transformed axis of the output.
If n is smaller than the length of the input, the input is cropped.

Parameter: axis  : int, optional
Axis over which to compute the FFT.

Return Value: out  : complex ndarray
The truncated or zero-padded input.

Exception: IndexError
If axis is not a valid axis of a.


';

$result_errors{'api_doc_with_linemacro'} = '';

$result_nodes_list{'api_doc_with_linemacro'} = '';

$result_sections_list{'api_doc_with_linemacro'} = '';

$result_sectioning_root{'api_doc_with_linemacro'} = '';

$result_headings_list{'api_doc_with_linemacro'} = '';

1;
