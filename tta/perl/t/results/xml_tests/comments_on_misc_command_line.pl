use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'comments_on_misc_command_line'} = '*document_root C1
 *before_node_section C9
  *preamble C4
   *normal_command@setfilename C1 l1
   |text_arg:{comments_on_misc_command_line.info}
    *argument C4
     {ignorable_leading_space:  }
     {normal_text:comments_on_misc_command_line.info}
     {ignorable_space_after:  }
     *normal_command@c C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:setfilename (text)}
       {ignorable_space_after:\\n}
   *normal_command@definfoenclose C1 l2
   |misc_args:A{phoo|;|:}
    *argument C4
     {ignorable_leading_space: }
     {normal_text:phoo,;,:}
     {ignorable_space_after:  }
     *normal_command@c C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:definfoenclose (number)}
       {ignorable_space_after:\\n}
   *normal_command@firstparagraphindent C1 l3
   |global_command_number:{1}
   |misc_args:A{none}
    *argument C4
     {ignorable_leading_space: }
     {normal_text:none}
     {ignorable_space_after: }
     *normal_command@c C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:c (number)}
       {ignorable_space_after:\\n}
   *normal_command@raisesections C1
    *line_following_arg C2
     {ignorable_leading_space: }
     *normal_command@c C1
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:raisesections (skipline)}
       {ignorable_space_after:\\n}
  *normal_command@insertcopying C1 l5
  |global_command_number:{1}
   *line_following_arg C2
    {ignorable_leading_space:  }
    *normal_command@comment C1
     *line_following_arg C3
      {ignorable_leading_space:  }
      {raw:(noarg)}
      {ignorable_space_after:\\n}
  *normal_command@pagesizes C1 l6
   *argument C4
    {ignorable_leading_space: }
    {normal_text:200mm}
    {ignorable_space_after: }
    *normal_command@c C1
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:pagesizes  (line)}
      {ignorable_space_after:\\n}
  *normal_command@everyheading C1 l7
   *argument C7
    {ignorable_leading_space: }
    *normal_command@thispage
    {normal_text: }
    *normal_command@|
    {normal_text: aaa}
    {ignorable_space_after: }
    *normal_command@c C1
     *line_following_arg C3
      {ignorable_leading_space: }
      {raw:everyheading (lineraw)}
      {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@indent l9
  {ignorable_leading_space: }
  *normal_command@c C1
   *line_following_arg C3
    {ignorable_leading_space: }
    {raw:indent (skipspace)}
    {ignorable_space_after:\\n}
  *paragraph C1
  |paragraph_indent:{1}
   {normal_text:Para.\\n}
';


$result_texis{'comments_on_misc_command_line'} = '@setfilename  comments_on_misc_command_line.info  @c setfilename (text)
@definfoenclose phoo,;,:  @c definfoenclose (number)
@firstparagraphindent none @c c (number)
@raisesections @c raisesections (skipline)
@insertcopying  @comment  (noarg)
@pagesizes 200mm @c pagesizes  (line)
@everyheading @thispage @| aaa @c everyheading (lineraw)

@indent @c indent (skipspace)
Para.
';


$result_texts{'comments_on_misc_command_line'} = '
Para.
';

$result_errors{'comments_on_misc_command_line'} = '* W l2|@definfoenclose is obsolete
 warning: @definfoenclose is obsolete

';

$result_nodes_list{'comments_on_misc_command_line'} = '';

$result_sections_list{'comments_on_misc_command_line'} = '';

$result_sectioning_root{'comments_on_misc_command_line'} = '';

$result_headings_list{'comments_on_misc_command_line'} = '';


$result_converted{'xml'}->{'comments_on_misc_command_line'} = '<setfilename file="comments_on_misc_command_line.info">  comments_on_misc_command_line.info  </setfilename><!-- c setfilename (text) -->
<definfoenclose command="phoo" open=";" close=":" line=" phoo,;,:  @c definfoenclose (number)"></definfoenclose><!-- c definfoenclose (number) -->
<firstparagraphindent value="none" line=" none @c c (number)"></firstparagraphindent><!-- c c (number) -->
<raisesections> </raisesections><!-- c raisesections (skipline) -->
<insertcopying>  </insertcopying><!-- comment  (noarg) -->
<pagesizes> 200mm </pagesizes><!-- c pagesizes  (line) -->
<everyheading> <thispage></thispage> <divideheading/> aaa </everyheading><!-- c everyheading (lineraw) -->

<indent></indent> <!-- c indent (skipspace) -->
<para>Para.
</para>';

1;
