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

#include <stdio.h>
#include <string.h>

/* Avoid namespace conflicts. */
#define context perl_context

#define PERL_NO_GET_CONTEXT
#include "EXTERN.h"
#include "perl.h"
#include "XSUB.h"

#undef context

/*
#include "text.h"
#include "tree_types.h"
 */
#include "document_types.h"
#include "xs_utils.h"
#include "base_utils.h"
#include "utils.h"
/* CONVERTER CONVERTER_INITIALIZATION_INFO enum converter_format */
#include "converter_types.h"
/* TEXT_OPTIONS */
#include "convert_to_text.h"
#include "converter.h"
#include "get_perl_info.h"
#include "build_perl_info.h"
#include "build_converter_perl_info.h"


/* pass generic converter information to Perl for a converter that does
   not override the converter method (HTML, remaining converters). */

static HV *
build_expanded_formats (const EXPANDED_FORMAT *expanded_formats)
{
  size_t i;
  HV *expanded_hv;

  dTHX;

  expanded_hv = newHV ();
  for (i = 0; i < expanded_formats_number (); i++)
    {
      if (expanded_formats[i].expandedp)
        {
          const char *format = expanded_formats[i].format;
          hv_store (expanded_hv, format, strlen (format),
                    newSViv (1), 0);
        }
    }
  return expanded_hv;
}

void
pass_generic_converter_to_converter_sv (SV *converter_sv,
                                        const CONVERTER *converter)
{
  HV *converter_hv;
  HV *expanded_formats_hv;
  HV *translated_commands_hv;
  HV *deprecated_directories_hv;
  HV *output_files_hv;
  HV *unclosed_files_hv;
  HV *opened_files_hv;

  dTHX;

  converter_hv = (HV *)SvRV (converter_sv);

#define STORE(key, sv) hv_store (converter_hv, key, strlen (key), sv, 0);
  /* $converter->{'output_files'}
        = Texinfo::Convert::Utils::output_files_initialize(); */
  output_files_hv = newHV ();
  STORE("output_files", newRV_noinc ((SV *) output_files_hv));

  unclosed_files_hv = newHV ();
  opened_files_hv = newHV ();
  hv_store (output_files_hv, "unclosed_files", strlen ("unclosed_files"),
            newRV_noinc ((SV *) unclosed_files_hv), 0);
  hv_store (output_files_hv, "opened_files",
            strlen ("opened_files"),
            newRV_noinc ((SV *) opened_files_hv), 0);

  expanded_formats_hv
    = build_expanded_formats (converter->expanded_formats);
  STORE("expanded_formats", newRV_noinc ((SV *) expanded_formats_hv));

  translated_commands_hv
    = build_translated_commands (&converter->translated_commands);
  STORE("translated_commands", newRV_noinc ((SV *) translated_commands_hv));

  deprecated_directories_hv
    = build_deprecated_directories (&converter->deprecated_config_directories);
  STORE("deprecated_config_directories",
        newRV_noinc ((SV *) deprecated_directories_hv));

  /* store converter_descriptor in perl converter */
  /* NOTE unlikely IV overflow if PERL_QUAD_MAX < SIZE_MAX */
  STORE("converter_descriptor", newSViv ((IV)converter->converter_descriptor));

#undef STORE
}

void
pass_document_sv_to_converter_sv (SV *converter_sv, SV *document_in)
{
  HV *converter_hv;

  dTHX;

  converter_hv = (HV *)SvRV (converter_sv);

  if (document_in && SvOK (document_in))
    {
      hv_store (converter_hv, "document", strlen ("document"),
                newSVsv (document_in), 0);
    }

  hv_delete (converter_hv, "sorted_indices_by_letter",
             strlen ("sorted_indices_by_letter"), G_DISCARD);
  hv_delete (converter_hv, "sorted_indices_by_index",
             strlen ("sorted_indices_by_index"), G_DISCARD);
  hv_delete (converter_hv, "index_entries_sort_strings",
             strlen ("index_entries_sort_strings"), G_DISCARD);
}



/* generic functions for converters that override the whole converter method
   (plaintext, Info) */

SV *
build_new_converter_format (enum converter_format format, SV *class_sv,
                            SV *conf_sv)
{
  CONVERTER_INITIALIZATION_INFO *user_conf;
  CONVERTER *self;
  const char *key = "converter_descriptor";
  HV *converter_hv;
  HV *hv_stash;
  SV *converter_sv; 
  const char *converter_perl_class_name;
  const char *class_name;

  dTHX;

  user_conf = get_converter_info_from_sv (conf_sv, 0, 0);
  self = converter_converter (format, user_conf);

  if (user_conf)
    destroy_converter_initialization_info (user_conf);

  class_name = SvPV_nolen (class_sv);
  converter_perl_class_name
    = converter_format_perl_class_name (self->format);

  if (strcmp (class_name, converter_perl_class_name))
    {
      fprintf (stderr,
               "BUG: converter class %s and format %d class %s differ\n",
               class_name, format, converter_perl_class_name);
    }

  converter_hv = newHV ();
  hv_store (converter_hv, key, strlen (key),
            newSViv ((IV)self->converter_descriptor), 0);
  /* There does not seems to be a need to retain a reference to HV (which
     would have been done by calling newRV_inc).
     The case that could be problematic is when the converter is created
     by a call to Perl method from C.  However, in that case, at the end
     of call_module_converter (after FREETMPS/LEAVE) there is still one
     reference to the HV, as shown by debugging prints and it is only
     removed when the SV is released.
   */
  converter_sv = newRV_noinc ((SV *) converter_hv);
  hv_stash = gv_stashpv (converter_perl_class_name, GV_ADD);
  sv_bless (converter_sv, hv_stash);
  self->sv = converter_sv;

  /* hold a reference to the converter as long as we could access it, in
     case there is nothing else holding a reference, for instance when
     the converter is created by a call to Perl method from C */
  SvREFCNT_inc ((SV *) self->sv);
  return converter_sv;
}

/* For a converter that overrides the converter method, converter_defaults
   is only called from Perl with a class argument; the method that calls
   with a converter argument is overriden */

SV *
build_format_converter_default (SV *converter_in, SV *conf_sv)
{
  CONVERTER_INITIALIZATION_INFO *conf;
  CONVERTER_INITIALIZATION_INFO *format_defaults;
  const char *class_name = 0;
  enum converter_format converter_format;
  SV *result_sv;

  dTHX;

  if (SvOK (converter_in))
    {
      if (SvROK (converter_in))
        {
          HV *converter_hv = (HV *) SvRV (converter_in);
          HV *stash = SvSTASH ((SV *) converter_hv);
          char *message;
          class_name = HvNAME (stash);

          xasprintf (&message, "unexpected converter %p: %s",
                     converter_hv, class_name);
          bug (message);
          non_perl_free (message);
        }
      else
        class_name = SvPV_nolen (converter_in);
    }

  converter_format
    = find_perl_converter_class_converter_format (class_name);

  conf = get_converter_info_from_sv (conf_sv, 0, 0);

  format_defaults = converter_defaults (converter_format, conf);

  if (conf)
    destroy_converter_initialization_info (conf);

 /* no converter, return format_defaults built to Perl for the class */
 /* NOTE we only return options, not other information that could be in
    CONVERTER_INITIALIZATION_INFO, as when called on a class, it
    is what is expected */
  result_sv = build_sv_options_from_options_list (&format_defaults->conf);
  destroy_converter_initialization_info (format_defaults);

  return result_sv;
}



static SV *
build_convert_text_options (TEXT_OPTIONS *text_options)
{
  HV *text_options_hv;
  HV *expanded_formats_hv;
  HV *translated_commands_hv;

  dTHX;

  text_options_hv = newHV ();

#define STORE(key, sv) hv_store (text_options_hv, key, strlen (key), sv, 0)

  if (text_options->ASCII_GLYPH)
    STORE("ASCII_GLYPH", newSViv (1));

  if (text_options->DEBUG)
    STORE("DEBUG", newSViv (1));

  if (text_options->DOC_ENCODING_FOR_INPUT_FILE_NAME)
    STORE("DOC_ENCODING_FOR_INPUT_FILE_NAME", newSViv (1));

  if (text_options->NUMBER_SECTIONS)
    STORE("NUMBER_SECTIONS", newSViv (1));

  if (text_options->TEST)
    STORE("TEST", newSViv (1));

  if (text_options->sort_string)
    STORE("sort_string", newSViv (1));

  if (text_options->encoding)
    STORE("enabled_encoding", newSVpv_utf8 (text_options->encoding, 0));

  if (text_options->set_case)
    STORE("set_case", newSViv (text_options->set_case));

  if (text_options->code_state)
    STORE("_code_state", newSViv (text_options->code_state));

  if (text_options->INPUT_FILE_NAME_ENCODING)
    STORE("INPUT_FILE_NAME_ENCODING",
           newSVpv_utf8 (text_options->INPUT_FILE_NAME_ENCODING, 0));

  if (text_options->LOCALE_ENCODING)
    STORE("LOCALE_ENCODING",
           newSVpv_utf8 (text_options->LOCALE_ENCODING, 0));

  if (text_options->COMMAND_LINE_ENCODING)
    STORE("COMMAND_LINE_ENCODING",
           newSVpv_utf8 (text_options->COMMAND_LINE_ENCODING, 0));

  expanded_formats_hv = build_expanded_formats (text_options->expanded_formats);
  STORE("expanded_formats", newRV_noinc ((SV *)expanded_formats_hv));

  if (text_options->include_directories.number > 0)
    {
      AV *av = build_string_list (&text_options->include_directories, svt_byte);
      STORE("INCLUDE_DIRECTORIES", newRV_noinc ((SV *) av));
    }

  translated_commands_hv
    = build_translated_commands (&text_options->translated_commands);
  STORE("translated_commands", newRV_noinc ((SV *) translated_commands_hv));

  if (text_options->converter && text_options->converter->sv)
    {
      STORE("converter", newSVsv (text_options->converter->sv));
    }
#undef STORE

  return newRV_noinc ((SV *)text_options_hv);
}

void
pass_converter_text_options (const CONVERTER *converter, SV *converter_sv)
{
  HV *converter_hv;

  dTHX;

  converter_hv = (HV *)SvRV (converter_sv);

  if (converter && converter->convert_text_options)
    {
      SV *text_options_sv
       = build_convert_text_options (converter->convert_text_options);
      hv_store (converter_hv,
                "convert_text_options", strlen("convert_text_options"),
                text_options_sv, 0);
    }
}


