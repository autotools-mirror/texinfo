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

/* ALTIMP perl/Texinfo/StructuringNonXS.pm */

/* Avoid namespace conflicts. */
#define context perl_context

#define PERL_NO_GET_CONTEXT
#include "EXTERN.h"
#include "perl.h"
#include "XSUB.h"

#undef context

#include "document_types.h"
#include "structure_list.h"
#include "xs_utils.h"
#include "structuring.h"
/* print_document_listoffloats */
#include "document.h"
#include "get_perl_info.h"
/* newSVpv_utf8 */
#include "build_perl_info.h"

 /* See the NOTE in build_perl_info.c on use of functions related to
    memory allocation */

MODULE = Texinfo::Structuring	PACKAGE = Texinfo::Structuring

PROTOTYPES: ENABLE

# interface for structuring, only used in t/z_misc *.t specific tests.  Otherwise
# should never be called directly, only through complete_transform_document

void
associate_internal_references (SV *document_in)
    PREINIT:
        DOCUMENT *document = 0;
    CODE:
        document = get_sv_document_document (document_in,
                                     "associate_internal_references");
        if (document)
          associate_internal_references (document);


void
sectioning_structure (SV *document_in)
    PREINIT:
        DOCUMENT *document = 0;
     CODE:
        document = get_sv_document_document (document_in,
                                             "sectioning_structure");
        if (document)
          {
            sectioning_structure (document);
          }

void
label_targets (SV *document_in)
    PREINIT:
        DOCUMENT *document = 0;
     CODE:
        document = get_sv_document_document (document_in,
                                             "label_targets");
        if (document)
          label_targets (document);

void
insert_nodes_for_sectioning_commands (SV *document_in, SV *warn_duplicate_section_target_sv=0)
    PREINIT:
        DOCUMENT *document = 0;
    CODE:
        document = get_sv_document_document (document_in,
                               "insert_nodes_for_sectioning_commands");
        if (document)
          {
            int warn_duplicate_section_target = -1;
            if (warn_duplicate_section_target_sv
                && SvOK (warn_duplicate_section_target_sv))
              warn_duplicate_section_target
                 = SvIV (warn_duplicate_section_target_sv);

            insert_nodes_for_sectioning_commands (document,
                                      warn_duplicate_section_target);
          }

# next functions used for tests/debugging
SV *
print_sections_list (SV *document_in)
   PREINIT:
        const DOCUMENT *document = 0;
        SV *result_sv = 0;
     CODE:
        document = get_sv_document_document (document_in,
                                             "print_sections_list");
        if (document)
          {
            char *result = print_sections_list (document);
            result_sv = newSVpv_utf8 (result, 0);
            non_perl_free (result);
          }
        if (result_sv)
          RETVAL = result_sv;
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

SV *
print_nodes_list (SV *document_in)
   PREINIT:
        const DOCUMENT *document = 0;
        SV *result_sv = 0;
     CODE:
        document = get_sv_document_document (document_in,
                                             "print_nodes_list");
        if (document)
          {
            char *result = print_nodes_list (document);
            result_sv = newSVpv_utf8 (result, 0);
            non_perl_free (result);
          }
        if (result_sv)
          RETVAL = result_sv;
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

SV *
print_headings_list (SV *document_in)
   PREINIT:
        const DOCUMENT *document = 0;
        SV *result_sv = 0;
     CODE:
        document = get_sv_document_document (document_in,
                                             "print_headings_list");
        if (document)
          {
            char *result = print_headings_list (document);
            result_sv = newSVpv_utf8 (result, 0);
            non_perl_free (result);
          }
        if (result_sv)
          RETVAL = result_sv;
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

SV *
print_sectioning_root (SV *document_in)
   PREINIT:
        const DOCUMENT *document = 0;
        SV *result_sv = 0;
     CODE:
        document = get_sv_document_document (document_in,
                                             "print_sectioning_root");
        if (document)
          {
            char *result = print_sectioning_root (document);
            result_sv = newSVpv_utf8 (result, 0);
            non_perl_free (result);
          }
        if (result_sv)
          RETVAL = result_sv;
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

SV *
print_document_listoffloats (SV *document_in)
    PREINIT:
        DOCUMENT *document = 0;
     CODE:
        document = get_sv_document_document (document_in,
                                             "print_document_listoffloats");
        if (document)
          {
            char *listoffloats_str = print_document_listoffloats (document);
            if (listoffloats_str)
              {
                RETVAL = newSVpv_utf8 (listoffloats_str, 0);
                non_perl_free (listoffloats_str);
              }
            else
              RETVAL = newSV (0);
          }
        else
          RETVAL = newSV (0);

    OUTPUT:
        RETVAL



