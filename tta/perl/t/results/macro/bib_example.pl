use vars qw(%result_texis %result_texts %result_tree_text %result_errors
   %result_indices %result_floats %result_nodes_list %result_sections_list
   %result_sectioning_root %result_headings_list
   %result_converted %result_converted_errors %result_converted_sort_strings
   %result_indices_sort_strings);

use utf8;

use Encode;

$result_tree_text{'bib_example'} = '*document_root C9
 *before_node_section C2
  *before_beginning C1
   {raw:\\input texinfo   @c -*-texinfo-*-\\n}
  *preamble C218
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% Copyright (C) 2004  Aaron S. Hawley}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% Author: Aaron S. Hawley <ashawley@gnu.uvm.edu>}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% Keywords: docs, texinfo, extensions, bib}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% This file is free software; you can redistribute it and/or modify}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% it under the terms of the GNU General Public License as published by}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% the Free Software Foundation; either version 2, or (at your option)}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% any later version.}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% This file is distributed in the hope that it will be useful,}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% but WITHOUT ANY WARRANTY; without even the implied warranty of}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% GNU General Public License for more details.}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% You should have received a copy of the GNU General Public License}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% along with texi2html; see the file COPYING.  If not, write to}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% the Free Software Foundation, Inc., 59 Temple Place - Suite 330,}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% Boston, MA 02111-1307, USA.}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@comment C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%**start of header}
     {ignorable_space_after:\\n}
   *normal_command@settitle C1 bib-example.texi:l23
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:Texinfo with a Bibliography and References}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   >SOURCEMARKS
   >include<start;1><p:1>
    >*normal_command@include C1 bib-example.texi:l25
    >|text_arg:{my-bib-macros.texi}
     >*line_arg C3
      >{ignorable_leading_space: }
      >{normal_text:my-bib-macros.texi}
      >{ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:\\input texinfo   @c -*-texinfo-*-}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% my-bib-macros.texi --- Texinfo macros providing a crude}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% bibliography and citation capability.}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% Copyright (C) 2004  Aaron S. Hawley}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% Author: Aaron S. Hawley <ashawley@gnu.uvm.edu>}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% Keywords: docs, texinfo, extensions, bib}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% This file is free software; you can redistribute it and/or modify}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% it under the terms of the GNU General Public License as published by}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% the Free Software Foundation; either version 2, or (at your option)}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% any later version.}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% This file is distributed in the hope that it will be useful,}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% but WITHOUT ANY WARRANTY; without even the implied warranty of}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% GNU General Public License for more details.}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% You should have received a copy of the GNU General Public License}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% along with texi2html; see the file COPYING.  If not, write to}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% the Free Software Foundation, Inc., 59 Temple Place - Suite 330,}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% Boston, MA 02111-1307, USA.}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% Commentary:}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%% Introduction}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% Creates references to a ``Bibliography\'\' or ``References\'\'}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% section of a Texinfo document, using Texinfo\'s}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% macro system.  Although not as terse a way to cite systems as is}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% found in document systems like TeX, the format is simpler and}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% the rendering  is easier for non-academic readers.}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%% Usage}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% References to cited works can be put in any section of a document.}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% The cited works must be put in either a Texinfo table (for}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% instance with ``@table @asis ... @end table\'\') or within a}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% Texinfo list (something like ``@enumerate ... @end enumerate\'\'}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% or ``@itemize @bullet ... @end itemize\'\').  They are created}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% with the command ``@mybibitem{REF-NAME}\'\'.  To cite a reference}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% with a @mybibitem use ``@mybibcite{REF-NAME}\'\'.}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% The beginning of a document must include (using the @include}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% command) the file my-bib-macros.texi, which should be made}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% available in the current directory of the parent file.  A single}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% call should be made to choose to use a list or a table.  The}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% command to chose is called @mybibuselist{NODE}, where NODE is}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% the node containing the location where the references are listed.}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%% Example}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% \\input texinfo   @c -*-texinfo-*-}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @comment %**start of header}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @setfilename my-file-with-bib.info}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @settitle Texinfo with a Bibliography and References}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @include my-bib-macros.texi}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @mybibuselist{References}}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @comment %**end of header}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @node Top}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @top Top}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @menu}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% * Introduction::}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% * @mybibnode{}::}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @end menu}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @node Introduction}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @chapter Introduction}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% The ability of a documentation format to make cross references to a}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% bibliography, a feature of LaTeX @mybibcite{LaTeX2e}, isn\'t}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% currently supported in Texinfo.}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @node @mybibnode{}}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @chapter References}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @itemize @asis}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @mybibitem{LaTeX2e} Leslie Lamport, LaTeX User\'s Guide and}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% Reference Manual, 2nd edition, Addison-Wesley, Reading,}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% Massachusetts, 1994.}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @end itemize}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @bye}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% This example produces (in Info):}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       1 Introduction}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       **************}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       The ability of a documentation format to make cross}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       references to a bibliography, a feature of LaTeX (See item}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       [LaTeX2e] in *Note LaTeX2e: References.), is not currently}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       supported in Texinfo.}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       2 References}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       ************}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       [LaTeX2e] Leslie Lamport, LaTeX User\'s Guide and Reference}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       Manual, 2nd edition, Addison-Wesley, Reading,}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       Massachusetts, 1994.}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% and (in printed output):}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       1 Introduction}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       **************}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       The ability of a documentation format to make cross}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       references to a bibliography, a feature of LaTeX (See item}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       [LaTeX2e] in Chapter 2 [References], page 3.), is not}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       currently supported in Texinfo.}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       2 References}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       ************}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       [LaTeX2e] Leslie Lamport, LaTeX User\'s Guide and Reference}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       Manual, 2nd edition, Addison-Wesley, Reading,}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%       Massachusetts, 1994.}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%%% Notes}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% The pointers to references will be functional in hypertext}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% documentation (info, HTML, XML and others) and properly rendered}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% in print documents, because they are implemented with Texinfo\'s}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% cross referencing capabilities (using @anchor and @ref).  Failures}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% by an author to make proper references with ``my-bib-macros\'\' in}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% their document will give cross referencing errors by Texinfo}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% conversion tools.}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% Only one ``Reference\'\' section is allowed per document.}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% An improvement of this system would create cross references}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% (with @xref) at each cited work to all the originating cross}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% refererences.}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% Code:}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:% Configuration Options}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @mybibsetrefnode : Defines the name of the node to contain}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% references.}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 my-bib-macros.texi:l162
   |formal_args:A{node}
   |macro_name:{mybibsetrefnode}
    *arguments_line C2
     *line_following_arg C2
      {ignorable_leading_space: }
      {raw:mybibsetrefnode}
     *line_following_arg C4
      {ignorable_delimiter:{}
      {raw:node}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:@set mybibrefnode \\node\\\\n}
    *normal_command@end C1 my-bib-macros.texi:l164
    |text_arg:{macro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @mybibnode{} : Macro to be placed at node containing references}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% and calls to @mybibcite{}}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 my-bib-macros.texi:l169
   |formal_args:A{}
   |macro_name:{mybibnode}
    *arguments_line C2
     *line_following_arg C2
      {ignorable_leading_space: }
      {raw:mybibnode}
     *line_following_arg C3
      {ignorable_delimiter:{}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:@value{mybibrefnode}\\n}
    *normal_command@end C1 my-bib-macros.texi:l171
    |text_arg:{macro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @mybibusetable : Whether each @mybibitem will be put in a}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% table.}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@macro C7 my-bib-macros.texi:l176
   |formal_args:A{node}
   |macro_name:{mybibusetable}
    *arguments_line C2
     *line_following_arg C2
      {ignorable_leading_space: }
      {raw:mybibusetable}
     *line_following_arg C4
      {ignorable_delimiter:{}
      {raw:node}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:@set mybibtable true\\n}
    {raw:@ifset mybiblist\\n}
    {raw:@clear mybiblist\\n}
    {raw:@end ifset\\n}
    {raw:@mybibsetrefnode{\\node\\}\\n}
    *normal_command@end C1 my-bib-macros.texi:l182
    |text_arg:{macro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @mybibuselist : Whether each @mybibitem will be put in a}
     {ignorable_space_after:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% list.}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@macro C7 my-bib-macros.texi:l187
   |formal_args:A{node}
   |macro_name:{mybibuselist}
    *arguments_line C2
     *line_following_arg C2
      {ignorable_leading_space: }
      {raw:mybibuselist}
     *line_following_arg C4
      {ignorable_delimiter:{}
      {raw:node}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:@set mybiblist true\\n}
    {raw:@ifset mybibtable\\n}
    {raw:@clear mybibtable\\n}
    {raw:@end ifset\\n}
    {raw:@mybibsetrefnode{\\node\\}\\n}
    *normal_command@end C1 my-bib-macros.texi:l193
    |text_arg:{macro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @mybibcite{REF} : Cites the cross reference REF.}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@macro C10 my-bib-macros.texi:l198
   |formal_args:A{ref}
   |macro_name:{mybibcite}
    *arguments_line C2
     *line_following_arg C2
      {ignorable_leading_space: }
      {raw:mybibcite}
     *line_following_arg C4
      {ignorable_delimiter:{}
      {raw:ref}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:@ifclear mybibrefnode\\n}
    {raw:@mybibmakeref{mybibsetrefnode was not used, \\ref\\}\\n}
    {raw:@end ifclear\\n}
    {raw:@c %**else if\\n}
    {raw:@ifset mybibrefnode\\n}
    {raw:@mybibmakeref{@mybibnode{}, \\ref\\}\\n}
    {raw:@end ifset\\n}
    {raw:\\n}
    *normal_command@end C1 my-bib-macros.texi:l207
    |text_arg:{macro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@macro C3 my-bib-macros.texi:l209
   |formal_args:A{node|ref}
   |macro_name:{mybibmakeref}
    *arguments_line C3
     *line_following_arg C2
      {ignorable_leading_space: }
      {raw:mybibmakeref}
     *line_following_arg C2
      {ignorable_delimiter:{}
      {raw:node}
     *line_following_arg C5
      {ignorable_delimiter:,}
      {ignorable_leading_space: }
      {raw:ref}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:(See item [\\ref\\] in @ref{\\node\\, \\ref\\}.)\\n}
    *normal_command@end C1 my-bib-macros.texi:l211
    |text_arg:{macro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% @mybibcite{REF} : Creates a cross referenced citation REF.}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@macro C16 my-bib-macros.texi:l215
   |formal_args:A{ref}
   |macro_name:{mybibitem}
    *arguments_line C2
     *line_following_arg C2
      {ignorable_leading_space: }
      {raw:mybibitem}
     *line_following_arg C4
      {ignorable_delimiter:{}
      {raw:ref}
      {ignorable_delimiter:}}
      {ignorable_space_after:\\n}
    {raw:@ifclear mybiblist\\n}
    {raw:@ifclear mybibtable\\n}
    {raw:@set mybiblist true\\n}
    {raw:@end ifclear\\n}
    {raw:@end ifclear\\n}
    {raw:@ifset mybiblist\\n}
    {raw:@item\\n}
    {raw:@anchor{\\ref\\}[\\ref\\]\\n}
    {raw:@end ifset\\n}
    {raw:@c %**else if\\n}
    {raw:@ifset mybibtable\\n}
    {raw:@item @anchor{\\ref\\}[\\ref\\]\\n}
    {raw:@end ifset\\n}
    {raw:\\n}
    *normal_command@end C1 my-bib-macros.texi:l230
    |text_arg:{macro}
     *line_arg C3
      {ignorable_leading_space: }
      {normal_text:macro}
      {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@c C1
   >SOURCEMARKS
   >include<end;1>
   >macro_expansion<start;1>
    >*macro_call@mybibuselist C1
     >*brace_arg C1
      >{raw:References}
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%% my-bib-macros.texi ends here}
     {ignorable_space_after:\\n}
   *normal_command@set C2
   >SOURCEMARKS
   >ignored_conditional_block<1>
    >*normal_command@ifset C3 bib-example.texi:l26:@mybibuselist
     >*arguments_line C1
      >*line_arg C3
       >{ignorable_leading_space: }
       >{normal_text:mybibtable}
       >{ignorable_space_after:\\n}
     >{raw:@clear mybibtable\\n}
     >*normal_command@end C1 bib-example.texi:l26:@mybibuselist
     >|text_arg:{ifset}
      >*line_arg C3
       >{ignorable_leading_space: }
       >{normal_text:ifset}
       >{ignorable_space_after:\\n}
   >macro_expansion<start;2>
    >*macro_call@mybibsetrefnode C1
     >*brace_arg C1
      >{raw:References}
    *line_following_arg C2
     {ignorable_leading_space: }
     {raw:mybiblist}
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:true}
     {ignorable_space_after:\\n}
   *normal_command@set C2
    *line_following_arg C2
     {ignorable_leading_space: }
     {raw:mybibrefnode}
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:References}
     >SOURCEMARKS
     >macro_expansion<end;2><p:10>
     >macro_expansion<end;1><p:10>
     {ignorable_space_after:\\n}
   {empty_line:\\n}
   *normal_command@comment C1
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%**end of header}
     {ignorable_space_after:\\n}
   {empty_line:\\n}
 *normal_command@node C1 bib-example.texi:l30 {Top}
 |node_number:{1}
 |target_identifier:{Top}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
 *normal_command@top C4 bib-example.texi:l31 {Top}
 |section_level:{0}
 |section_number:{1}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Top}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@menu C5 bib-example.texi:l33
   *arguments_line C1
    *line_arg C1
     {ignorable_leading_space:\\n}
   *menu_entry C4 bib-example.texi:l34
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{Introduction}
     {normal_text:Introduction}
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_entry C4 bib-example.texi:l35
    {normal_text:* }
    *menu_entry_node C1
    |node_content:A{0|0}
    |normalized_target:{References}
     {normal_text:References}
     >SOURCEMARKS
     >macro_expansion<start;3>
      >*macro_call@mybibnode C1
       >*brace_arg
     >value_expansion<start;1>{References}
      >*normal_command@value C1
       >*brace_arg C3
        >{ignorable_delimiter:{}
        >{normal_text:mybibrefnode}
        >{ignorable_delimiter:}}
     >value_expansion<end;1><p:10>
     >macro_expansion<end;3><p:10>
    {normal_text:::}
    *menu_entry_description C1
     *preformatted C1
      {normal_text:\\n}
   *menu_comment C1
    *preformatted C1
     {empty_line:\\n}
   *normal_command@end C1 bib-example.texi:l37
   |text_arg:{menu}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:menu}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@node C1 bib-example.texi:l39 {Introduction}
 |node_number:{2}
 |target_identifier:{Introduction}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Introduction}
    {ignorable_space_after:\\n}
 *normal_command@chapter C4 bib-example.texi:l40 {Introduction}
 |section_heading_number:{1}
 |section_level:{1}
 |section_number:{2}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:Introduction}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *paragraph C8
   {normal_text:The ability of a documentation format to make cross references to a\\n}
   {normal_text:bibliography, a feature of LaTeX }
   >SOURCEMARKS
   >macro_expansion<start;4><p:33>
    >*macro_call@mybibcite C1
     >*brace_arg C1
      >{raw:LaTeX2e}
   >ignored_conditional_block<2><p:33>
    >*normal_command@ifclear C3 bib-example.texi:l43:@mybibcite
     >*arguments_line C1
      >*line_arg C3
       >{ignorable_leading_space: }
       >{normal_text:mybibrefnode}
       >{ignorable_space_after:\\n}
     >{raw:@mybibmakeref{mybibsetrefnode was not used, LaTeX2e}\\n}
     >*normal_command@end C1 bib-example.texi:l43:@mybibcite
     >|text_arg:{ifclear}
      >*line_arg C3
       >{ignorable_leading_space: }
       >{normal_text:ifclear}
       >{ignorable_space_after:\\n}
   *normal_command@c C1
   >SOURCEMARKS
   >expanded_conditional_command<start;1>
    >*normal_command@ifset C1 bib-example.texi:l43:@mybibcite
     >*arguments_line C1
      >*line_arg C3
       >{ignorable_leading_space: }
       >{normal_text:mybibrefnode}
       >{ignorable_space_after:\\n}
    *line_following_arg C3
     {ignorable_leading_space: }
     {raw:%**else if}
     {ignorable_space_after:\\n}
   {normal_text:(See item [LaTeX2e] in }
   >SOURCEMARKS
   >macro_expansion<start;5>
    >*macro_call@mybibmakeref C2
     >*brace_arg C1
      >{raw:@mybibnode{}}
     >*brace_arg C2
      >{ignorable_leading_space: }
      >{raw:LaTeX2e}
   *normal_command@ref C2 bib-example.texi:l43:@mybibmakeref
    *brace_arg C2
    |node_content:A{1|1}
    |normalized_target:{References}
     {ignorable_delimiter:{}
     >SOURCEMARKS
     >macro_expansion<start;6><p:1>
      >*macro_call@mybibnode C1
       >*brace_arg
     >value_expansion<start;2><p:1>{References}
      >*normal_command@value C1
       >*brace_arg C3
        >{ignorable_delimiter:{}
        >{normal_text:mybibrefnode}
        >{ignorable_delimiter:}}
     {normal_text:References}
     >SOURCEMARKS
     >value_expansion<end;2><p:10>
     >macro_expansion<end;6><p:10>
    *brace_arg C4
     {ignorable_delimiter:,}
     {ignorable_leading_space: }
     {normal_text:LaTeX2e}
     {ignorable_delimiter:}}
   {normal_text:.)\\n}
   >SOURCEMARKS
   >macro_expansion<end;5><p:2>
   >expanded_conditional_command<end;1><p:3>
    >*normal_command@end C1 bib-example.texi:l43:@mybibcite
    >|text_arg:{ifset}
     >*line_arg C3
      >{ignorable_leading_space: }
      >{normal_text:ifset}
      >{ignorable_space_after:\\n}
   >macro_expansion<end;4><p:3>
   {normal_text:, isn\'t\\n}
   {normal_text:currently supported in Texinfo.\\n}
  {empty_line:\\n}
 *normal_command@node C1 bib-example.texi:l46 {References}
 |node_number:{3}
 |target_identifier:{References}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    >SOURCEMARKS
    >macro_expansion<start;7><p:1>
     >*macro_call@mybibnode C1
      >*brace_arg
    >value_expansion<start;3><p:1>{References}
     >*normal_command@value C1
      >*brace_arg C3
       >{ignorable_delimiter:{}
       >{normal_text:mybibrefnode}
       >{ignorable_delimiter:}}
    {normal_text:References}
    >SOURCEMARKS
    >value_expansion<end;3><p:10>
    >macro_expansion<end;7><p:10>
    {ignorable_space_after:\\n}
 *normal_command@chapter C4 bib-example.texi:l47 {References}
 |section_heading_number:{2}
 |section_level:{1}
 |section_number:{3}
  *arguments_line C1
   *line_arg C3
    {ignorable_leading_space: }
    {normal_text:References}
    {ignorable_space_after:\\n}
  {empty_line:\\n}
  *normal_command@itemize C4 bib-example.texi:l49
   *arguments_line C1
    *line_arg C3
     {ignorable_leading_space: }
     *normal_command@w C1 bib-example.texi:l49
      *brace_arg C2
       {ignorable_delimiter:{}
       {ignorable_delimiter:}}
     {ignorable_space_after:\\n}
   *before_item C1
    {empty_line:\\n}
    >SOURCEMARKS
    >macro_expansion<start;8><p:1>
     >*macro_call@mybibitem C1
      >*brace_arg C1
       >{raw:LaTeX2e}
    >ignored_conditional_block<3><p:1>
     >*normal_command@ifclear C5 bib-example.texi:l51:@mybibitem
      >*arguments_line C1
       >*line_arg C3
        >{ignorable_leading_space: }
        >{normal_text:mybiblist}
        >{ignorable_space_after:\\n}
      >{raw:@ifclear mybibtable\\n}
      >{raw:@set mybiblist true\\n}
      >{raw:@end ifclear\\n}
      >*normal_command@end C1 bib-example.texi:l51:@mybibitem
      >|text_arg:{ifclear}
       >*line_arg C3
        >{ignorable_leading_space: }
        >{normal_text:ifclear}
        >{ignorable_space_after:\\n}
    >expanded_conditional_command<start;2><p:1>
     >*normal_command@ifset C1 bib-example.texi:l51:@mybibitem
      >*arguments_line C1
       >*line_arg C3
        >{ignorable_leading_space: }
        >{normal_text:mybiblist}
        >{ignorable_space_after:\\n}
   *normal_command@item C4 bib-example.texi:l51:@mybibitem
   |item_number:{1}
    {ignorable_leading_space:\\n}
    *normal_command@anchor C1 bib-example.texi:l51:@mybibitem
    |target_identifier:{LaTeX2e}
     *brace_arg C3
      {ignorable_delimiter:{}
      {normal_text:LaTeX2e}
      {ignorable_delimiter:}}
    *paragraph C5
     {normal_text:[LaTeX2e]\\n}
     >SOURCEMARKS
     >expanded_conditional_command<end;2><p:10>
      >*normal_command@end C1 bib-example.texi:l51:@mybibitem
      >|text_arg:{ifset}
       >*line_arg C3
        >{ignorable_leading_space: }
        >{normal_text:ifset}
        >{ignorable_space_after:\\n}
     *normal_command@c C1
     >SOURCEMARKS
     >ignored_conditional_block<4>
      >*normal_command@ifset C3 bib-example.texi:l51:@mybibitem
       >*arguments_line C1
        >*line_arg C3
         >{ignorable_leading_space: }
         >{normal_text:mybibtable}
         >{ignorable_space_after:\\n}
       >{raw:@item @anchor{LaTeX2e}[LaTeX2e]\\n}
       >*normal_command@end C1 bib-example.texi:l51:@mybibitem
       >|text_arg:{ifset}
        >*line_arg C3
         >{ignorable_leading_space: }
         >{normal_text:ifset}
         >{ignorable_space_after:\\n}
     >macro_expansion<end;8>
      *line_following_arg C3
       {ignorable_leading_space: }
       {raw:%**else if}
       {ignorable_space_after:\\n}
     {normal_text: Leslie Lamport, LaTeX User\'s Guide and\\n}
     {normal_text:Reference Manual, 2nd edition, Addison-Wesley, Reading,\\n}
     {normal_text:Massachusetts, 1994.\\n}
    {empty_line:\\n}
   *normal_command@end C1 bib-example.texi:l55
   |text_arg:{itemize}
    *line_arg C3
     {ignorable_leading_space: }
     {normal_text:itemize}
     {ignorable_space_after:\\n}
  {empty_line:\\n}
 *normal_command@bye C1
  *line_following_arg C1
   {ignorable_leading_space:\\n}
 *after_end C1
  {raw:\\n}
';


$result_texis{'bib_example'} = '\\input texinfo   @c -*-texinfo-*-
@c % Copyright (C) 2004  Aaron S. Hawley

@c % Author: Aaron S. Hawley <ashawley@gnu.uvm.edu>
@c % Keywords: docs, texinfo, extensions, bib

@c % This file is free software; you can redistribute it and/or modify
@c % it under the terms of the GNU General Public License as published by
@c % the Free Software Foundation; either version 2, or (at your option)
@c % any later version.

@c % This file is distributed in the hope that it will be useful,
@c % but WITHOUT ANY WARRANTY; without even the implied warranty of
@c % MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
@c % GNU General Public License for more details.

@c % You should have received a copy of the GNU General Public License
@c % along with texi2html; see the file COPYING.  If not, write to
@c % the Free Software Foundation, Inc., 59 Temple Place - Suite 330,
@c % Boston, MA 02111-1307, USA.

@comment %**start of header
@settitle Texinfo with a Bibliography and References

@c \\input texinfo   @c -*-texinfo-*-
@c %% my-bib-macros.texi --- Texinfo macros providing a crude
@c %% bibliography and citation capability.

@c % Copyright (C) 2004  Aaron S. Hawley

@c % Author: Aaron S. Hawley <ashawley@gnu.uvm.edu>
@c % Keywords: docs, texinfo, extensions, bib

@c % This file is free software; you can redistribute it and/or modify
@c % it under the terms of the GNU General Public License as published by
@c % the Free Software Foundation; either version 2, or (at your option)
@c % any later version.

@c % This file is distributed in the hope that it will be useful,
@c % but WITHOUT ANY WARRANTY; without even the implied warranty of
@c % MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
@c % GNU General Public License for more details.

@c % You should have received a copy of the GNU General Public License
@c % along with texi2html; see the file COPYING.  If not, write to
@c % the Free Software Foundation, Inc., 59 Temple Place - Suite 330,
@c % Boston, MA 02111-1307, USA.

@c %% Commentary:

@c %%% Introduction

@c %% Creates references to a ``Bibliography\'\' or ``References\'\'
@c %% section of a Texinfo document, using Texinfo\'s
@c %% macro system.  Although not as terse a way to cite systems as is
@c %% found in document systems like TeX, the format is simpler and
@c %% the rendering  is easier for non-academic readers.

@c %

@c %%% Usage

@c %% References to cited works can be put in any section of a document.
@c %% The cited works must be put in either a Texinfo table (for
@c %% instance with ``@table @asis ... @end table\'\') or within a
@c %% Texinfo list (something like ``@enumerate ... @end enumerate\'\'
@c %% or ``@itemize @bullet ... @end itemize\'\').  They are created
@c %% with the command ``@mybibitem{REF-NAME}\'\'.  To cite a reference
@c %% with a @mybibitem use ``@mybibcite{REF-NAME}\'\'.

@c %% The beginning of a document must include (using the @include
@c %% command) the file my-bib-macros.texi, which should be made
@c %% available in the current directory of the parent file.  A single
@c %% call should be made to choose to use a list or a table.  The
@c %% command to chose is called @mybibuselist{NODE}, where NODE is
@c %% the node containing the location where the references are listed.

@c %

@c %%% Example

@c %% \\input texinfo   @c -*-texinfo-*-
@c %% @comment %**start of header
@c %% @setfilename my-file-with-bib.info
@c %% @settitle Texinfo with a Bibliography and References
@c %%
@c %% @include my-bib-macros.texi
@c %% @mybibuselist{References}
@c %%
@c %% @comment %**end of header
@c %%
@c %% @node Top
@c %% @top Top
@c %%
@c %% @menu
@c %% * Introduction::
@c %% * @mybibnode{}::
@c %%
@c %% @end menu
@c %%
@c %% @node Introduction
@c %% @chapter Introduction
@c %%
@c %% The ability of a documentation format to make cross references to a
@c %% bibliography, a feature of LaTeX @mybibcite{LaTeX2e}, isn\'t
@c %% currently supported in Texinfo.
@c %%
@c %% @node @mybibnode{}
@c %% @chapter References
@c %%
@c %% @itemize @asis
@c %%
@c %% @mybibitem{LaTeX2e} Leslie Lamport, LaTeX User\'s Guide and
@c %% Reference Manual, 2nd edition, Addison-Wesley, Reading,
@c %% Massachusetts, 1994.
@c %%
@c %% @end itemize
@c %%
@c %% @bye

@c %%

@c %% This example produces (in Info):

@c %%       1 Introduction
@c %%       **************
@c %%
@c %%       The ability of a documentation format to make cross
@c %%       references to a bibliography, a feature of LaTeX (See item
@c %%       [LaTeX2e] in *Note LaTeX2e: References.), is not currently
@c %%       supported in Texinfo.
@c %%
@c %%
@c %%       2 References
@c %%       ************
@c %%
@c %%       [LaTeX2e] Leslie Lamport, LaTeX User\'s Guide and Reference
@c %%       Manual, 2nd edition, Addison-Wesley, Reading,
@c %%       Massachusetts, 1994.

@c %% and (in printed output):

@c %%       1 Introduction
@c %%       **************
@c %%
@c %%       The ability of a documentation format to make cross
@c %%       references to a bibliography, a feature of LaTeX (See item
@c %%       [LaTeX2e] in Chapter 2 [References], page 3.), is not
@c %%       currently supported in Texinfo.
@c %%
@c %%
@c %%       2 References
@c %%       ************
@c %%
@c %%       [LaTeX2e] Leslie Lamport, LaTeX User\'s Guide and Reference
@c %%       Manual, 2nd edition, Addison-Wesley, Reading,
@c %%       Massachusetts, 1994.

@c %

@c %%% Notes

@c %% The pointers to references will be functional in hypertext
@c %% documentation (info, HTML, XML and others) and properly rendered
@c %% in print documents, because they are implemented with Texinfo\'s
@c %% cross referencing capabilities (using @anchor and @ref).  Failures
@c %% by an author to make proper references with ``my-bib-macros\'\' in
@c %% their document will give cross referencing errors by Texinfo
@c %% conversion tools.

@c %% Only one ``Reference\'\' section is allowed per document.

@c %% An improvement of this system would create cross references
@c %% (with @xref) at each cited work to all the originating cross
@c %% refererences.

@c %

@c %% Code:

@c % Configuration Options

@c %% @mybibsetrefnode : Defines the name of the node to contain
@c %% references.

@macro mybibsetrefnode{node}
@set mybibrefnode \\node\\
@end macro

@c %% @mybibnode{} : Macro to be placed at node containing references
@c %% and calls to @mybibcite{}

@macro mybibnode{}
@value{mybibrefnode}
@end macro

@c %% @mybibusetable : Whether each @mybibitem will be put in a
@c %% table.

@macro mybibusetable{node}
@set mybibtable true
@ifset mybiblist
@clear mybiblist
@end ifset
@mybibsetrefnode{\\node\\}
@end macro

@c %% @mybibuselist : Whether each @mybibitem will be put in a
@c %% list.

@macro mybibuselist{node}
@set mybiblist true
@ifset mybibtable
@clear mybibtable
@end ifset
@mybibsetrefnode{\\node\\}
@end macro


@c %% @mybibcite{REF} : Cites the cross reference REF.

@macro mybibcite{ref}
@ifclear mybibrefnode
@mybibmakeref{mybibsetrefnode was not used, \\ref\\}
@end ifclear
@c %**else if
@ifset mybibrefnode
@mybibmakeref{@mybibnode{}, \\ref\\}
@end ifset

@end macro

@macro mybibmakeref{node, ref}
(See item [\\ref\\] in @ref{\\node\\, \\ref\\}.)
@end macro

@c %% @mybibcite{REF} : Creates a cross referenced citation REF.

@macro mybibitem{ref}
@ifclear mybiblist
@ifclear mybibtable
@set mybiblist true
@end ifclear
@end ifclear
@ifset mybiblist
@item
@anchor{\\ref\\}[\\ref\\]
@end ifset
@c %**else if
@ifset mybibtable
@item @anchor{\\ref\\}[\\ref\\]
@end ifset

@end macro

@c %% my-bib-macros.texi ends here
@set mybiblist true
@set mybibrefnode References

@comment %**end of header

@node Top
@top Top

@menu
* Introduction::
* References::

@end menu

@node Introduction
@chapter Introduction

The ability of a documentation format to make cross references to a
bibliography, a feature of LaTeX @c %**else if
(See item [LaTeX2e] in @ref{References, LaTeX2e}.)
, isn\'t
currently supported in Texinfo.

@node References
@chapter References

@itemize @w{}

@item
@anchor{LaTeX2e}[LaTeX2e]
@c %**else if
 Leslie Lamport, LaTeX User\'s Guide and
Reference Manual, 2nd edition, Addison-Wesley, Reading,
Massachusetts, 1994.

@end itemize

@bye

';


$result_texts{'bib_example'} = '


















































Top
***

* Introduction::
* References::


1 Introduction
**************

The ability of a documentation format to make cross references to a
bibliography, a feature of LaTeX (See item [LaTeX2e] in References.)
, isn\'t
currently supported in Texinfo.

2 References
************


[LaTeX2e]
 Leslie Lamport, LaTeX User\'s Guide and
Reference Manual, 2nd edition, Addison-Wesley, Reading,
Massachusetts, 1994.


';

$result_errors{'bib_example'} = '* W bib-example.texi:l43:@mybibcite|@ifclear should only appear at the beginning of a line
 warning: @ifclear should only appear at the beginning of a line (possibly involving @mybibcite)

';

$result_nodes_list{'bib_example'} = '1|Top
 associated_section: Top
 associated_title_command: Top
 menus:
  Introduction
  References
 node_directions:
  next->Introduction
2|Introduction
 associated_section: 1 Introduction
 associated_title_command: 1 Introduction
 node_directions:
  next->References
  prev->Top
  up->Top
3|References
 associated_section: 2 References
 associated_title_command: 2 References
 node_directions:
  prev->Introduction
  up->Top
';

$result_sections_list{'bib_example'} = '1|Top
 associated_anchor_command: Top
 associated_node: Top
 toplevel_directions:
  next->Introduction
 section_children:
  1|Introduction
  2|References
2|Introduction
 associated_anchor_command: Introduction
 associated_node: Introduction
 section_directions:
  next->References
  up->Top
 toplevel_directions:
  next->References
  prev->Top
  up->Top
3|References
 associated_anchor_command: References
 associated_node: References
 section_directions:
  prev->Introduction
  up->Top
 toplevel_directions:
  prev->Introduction
  up->Top
';

$result_sectioning_root{'bib_example'} = 'level: -1
list:
 1|Top
';

$result_headings_list{'bib_example'} = '';

1;
