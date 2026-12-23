/* html_converter_api.h - selected functions for the html converter API */
#ifndef HTML_CONVERTER_API_H
#define HTML_CONVERTER_API_H

/* Copyright 2010-2026 Free Software Foundation, Inc.

   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <https://www.gnu.org/licenses/>. */

/* High-level API of HTML converter */

#include "text.h"
#include "tree_types.h"
#include "base_types.h"
#include "document_types.h"
#include "converter_types.h"

/* in html_prepare_converter.c */
void html_format_setup (enum converter_format format);
char *html_builtin_default_css_text (void);

/* in html_converter_init_options.c */
CONVERTER_INITIALIZATION_INFO *html_converter_defaults (
                              enum converter_format format,
                              const CONVERTER_INITIALIZATION_INFO *conf);

/* implemented in html_converter_api.c using html_conversion_api.h functions */
void html_converter_initialize (CONVERTER *converter);

/* in convert_html.c */
TEXT html_convert_tree (CONVERTER *self, const ELEMENT *tree);
ELEMENT *html_cdt_tree (const char *string, CONVERTER *self,
               NAMED_STRING_ELEMENT_LIST *replaced_substrings,
               const char *translation_context);
ELEMENT *html_element_cdt_tree (const char *string, const ELEMENT *element,
                       CONVERTER *self,
                       NAMED_STRING_ELEMENT_LIST *replaced_substrings,
                       const char *translation_context);

/* implemented in html_converter_api.c using html_conversion_api.h functions */
TEXT html_output (CONVERTER *converter, DOCUMENT *document);
TEXT html_convert (CONVERTER *converter, DOCUMENT *document);

/* in html_converter_finish.c */
void html_release_output_units (CONVERTER *self);

void html_free_converter (CONVERTER *self);

/* in format_html.c */
char *html_output_internal_links (CONVERTER *self);

#endif
