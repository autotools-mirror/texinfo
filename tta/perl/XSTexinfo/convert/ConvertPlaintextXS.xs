/* Copyright 2023-2026 Free Software Foundation, Inc.

   This program is free software: you can redistribute it and/or modify
   it under the terms of the GNU General Public License as published by
   the Free Software Foundation, either version 3 of the License, or
   (at your option) any later version.

   This program is distributed in the hope that it will be useful,
   but WITHOUT ANY WARRANTY; without even the implied warranty of
   MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
   GNU General Public License for more details.

   You should have received a copy of the GNU General Public License
   along with this program.  If not, see <https://www.gnu.org/licenses/>.  */

/* ALTIMP perl/Texinfo/Convert/Plaintext.pm */

#define context perl_context

#define PERL_NO_GET_CONTEXT
#include "EXTERN.h"
#include "perl.h"
#include "XSUB.h"

#undef context

#include "text.h"
#include "converter_types.h"
/* for bug */
#include "base_utils.h"
/* for non_perl_* */
#include "xs_utils.h"
/* for xasprintf */
#include "utils.h"
#include "converter.h"
#include "convert_to_plaintext.h"
#include "build_perl_info.h"
#include "get_perl_info.h"
#include "build_converter_perl_info.h"
#include "get_converter_perl_info.h"

MODULE = Texinfo::Convert::Plaintext	PACKAGE = Texinfo::Convert::Plaintext

# there is always a check on prototypes in XSLoader.  So it is simpler if
# they are enabled, and they can/may need to be overriden in a declaration
PROTOTYPES: ENABLE

# C data initialization independent of customization and of Perl
# default variables.
# Let C code initialize the library if called from C (mandatory_xs_sv set).
int
init (SV *, SV *, SV *, SV *, SV *mandatory_xs_sv)
      CODE:
        if (!SvOK (mandatory_xs_sv) || !SvIV (mandatory_xs_sv))
          plaintext_format_setup (COF_plaintext);
        RETVAL = 1;
    OUTPUT:
        RETVAL

SV *
converter (SV *class, SV *conf_sv=0)
      CODE:
        RETVAL = build_new_converter_format (COF_plaintext, class, conf_sv);
    OUTPUT:
        RETVAL

# handle only the case of calling from a class, calling from a converter
# should not happen, as the calling function is overriden
SV *
converter_defaults (SV *converter_in, SV *conf_sv=0)
      CODE:
        RETVAL = build_format_converter_default (converter_in, conf_sv);
    OUTPUT:
        RETVAL

SV *
output (SV *converter_in, SV *document_in)
      PREINIT:
        CONVERTER *self;
        DOCUMENT *document;
        TEXT result;
      CODE:
        document = get_converter_and_document_from_sv (converter_in,
                                                     document_in, &self);
        result = plaintext_output (self, document);

        build_output_files_information (converter_in,
                                        &self->output_files_information);

        /* consider that the files information is now a responsibility of
           Perl */

        clear_output_files_information (&self->output_files_information);

        if (result.text)
          {
            RETVAL = newSVpv_utf8 (result.text, result.end);
            non_perl_free (result.text);
          }
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

SV *
convert (SV *converter_in, SV *document_in)
      PREINIT:
        DOCUMENT *document;
        CONVERTER *self;
        TEXT result;
      CODE:
        document = get_converter_and_document_from_sv (converter_in,
                                                     document_in, &self);

        result = plaintext_convert (self, document);

        if (result.text)
          {
            RETVAL = newSVpv_utf8 (result.text, result.end);
            non_perl_free (result.text);
          }
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL


