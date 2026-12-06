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
#include "base_utils.h"
#include "utils.h"
/* CONVERTER CONVERTER_INITIALIZATION_INFO enum converter_format */
#include "converter_types.h"
#include "converter.h"
#include "get_perl_info.h"
#include "build_perl_info.h"
#include "build_converter_perl_info.h"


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
          free (message);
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



