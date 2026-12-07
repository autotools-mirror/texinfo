/* build_converter_perl_info.h - declarations for build_converter_perl_info.c */
#ifndef BUILD_CONVERTER_PERL_INFO_H
#define BUILD_CONVERTER_PERL_INFO_H

/*
#include <stddef.h>
 */

#include "EXTERN.h"
#include "perl.h"

/*
#include "tree_types.h"
#include "option_types.h"
#include "document_types.h"
 */
#include "converter_types.h"

struct TEXT_OPTIONS;

SV *build_sv_converter_info_from_converter_initialization_info (
                             const CONVERTER_INITIALIZATION_INFO *conf);

void pass_generic_converter_to_converter_sv (SV *converter_sv,
                                             const CONVERTER *converter);
void pass_document_sv_to_converter_sv (SV *converter_sv, SV *document_in);


SV *build_new_converter_format (enum converter_format format, SV *class_sv,
                                SV *conf_sv);
SV *build_format_converter_default (SV *converter_in, SV *conf_sv);


void pass_converter_text_options (const CONVERTER *converter,
                                  SV *converter_sv);

#endif
