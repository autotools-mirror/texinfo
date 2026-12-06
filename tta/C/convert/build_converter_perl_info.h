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


SV *build_new_converter_format (enum converter_format format, SV *class_sv,
                                SV *conf_sv);
SV *build_format_converter_default (SV *converter_in, SV *conf_sv);

#endif
