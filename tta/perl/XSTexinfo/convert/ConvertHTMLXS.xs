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

/* ALTIMP perl/Texinfo/Convert/HTML.pm */

/* used for malloc and free in the same function (2 functions) */
#include <stdlib.h>
#include <stdio.h>
#include <string.h>

/* Avoid namespace conflicts. */
#define context perl_context

#define PERLIO_NOT_STDIO 0

#define PERL_NO_GET_CONTEXT
#include "EXTERN.h"
#include "perl.h"
#include "XSUB.h"

#undef context

#include "text.h"
#include "element_types.h"
#include "command_ids.h"
#include "tree_types.h"
#include "document_types.h"
#include "converter_types.h"
#include "html_converter_state.h"
#include "html_converter_types.h"
#include "option_types.h"
/* non_perl_free */
#include "xs_utils.h"
#include "builtin_commands.h"
/* message_list_document_error */
#include "errors.h"
/*
#include "convert_to_texinfo.h"
 */
/* for command_location_names new_string_list ... */
#include "utils.h"
#include "command_stack.h"
/*
#include "document.h"
 */
/* find_perl_converter_class_converter_format
  converter_defaults destroy_converter_initialization_info */
#include "converter.h"
#include "get_perl_info.h"
#include "build_perl_info.h"
#include "build_html_perl_state.h"
#include "get_converter_perl_info.h"
#include "build_html_perl_info.h"
#include "html_conversion_state.h"
#include "convert_html.h"
#include "format_html.h"
/* html_setup_global_texts_direction_names ... */
#include "html_prepare_converter.h"
#include "html_conversion_api.h"
#include "html_converter_api.h"
#include "get_html_perl_info.h"

 /* See the NOTE in build_perl_info.c on use of functions related to
    memory allocation */

/* names of enum count_elements_in_filename_type, should be kept in sync */
static const char *count_elements_in_filename_type_names[] = {
 "total", "remaining", "current"};

MODULE = Texinfo::Convert::HTML	PACKAGE = Texinfo::Convert::HTML

# there is always a check on prototypes in XSLoader.  So it is simpler if
# they are enabled, and they can/may need to be overriden in a declaration
PROTOTYPES: ENABLE

# HTML C data initialization independent of customization and of Perl
# default variables.
# Let C code initialize the library if called from C (mandatory_xs_sv set).
int
init (SV *, SV *, SV *, SV *, SV *mandatory_xs_sv)
      CODE:
        if (!SvOK (mandatory_xs_sv) || !SvIV (mandatory_xs_sv))
          html_format_setup (COF_html);
        RETVAL = 1;
    OUTPUT:
        RETVAL

# this function is called with a class name or a converter as first
# argument.  In Perl code, the first argument is not used in the functions,
# it is only used to locate the method to call through inheritance.
# Here, if the argument is a converter, a C converter is created, the
# result of converter_defaults is stored in the converter and an empty
# hash is returned to avoid building to Perl and then getting from Perl
# in generic_converter_init.
#
# NOTE this function is generic, but should only be used for formats
# setting option defaults in C that do not already override the main
# converter method, therefore it is unlikely to be useful for another
# format.
SV *
converter_defaults (SV *converter_in, SV *conf_sv=0)
      PREINIT:
        CONVERTER_INITIALIZATION_INFO *conf;
        CONVERTER_INITIALIZATION_INFO *format_defaults;
        CONVERTER *self = 0;
        const char *class_name = 0;
        enum converter_format converter_format;
      CODE:

        if (SvOK (converter_in))
          {
            if (SvROK (converter_in))
              {
                HV *stash = SvSTASH (SvRV (converter_in));
                class_name = HvNAME (stash);
                self = get_or_create_sv_converter (converter_in, class_name);
              }
            else
              class_name = SvPV_nolen (converter_in);
          }

        converter_format
          = find_perl_converter_class_converter_format (class_name);

        /* Do not pass class_name to avoid error messages, there will
           be an error messages in generic_converter_init (as in Perl)
         */
        conf = get_converter_info_from_sv (conf_sv, 0, 0);

        format_defaults = converter_defaults (converter_format, conf);

        if (conf)
          destroy_converter_initialization_info (conf);

        if (self)
          {
            /* store format_defaults in the C converter */
            const char *key = "converter_descriptor";
            HV *converter_hv = (HV *)SvRV (converter_in);

            self->format_defaults = format_defaults;

           /* the converter needs to be found, nothing else to pass to
              Perl */
           /* NOTE unlikely IV overflow if PERL_QUAD_MAX < SIZE_MAX */
            hv_store (converter_hv, key, strlen (key),
                      newSViv ((IV)self->converter_descriptor), 0);

            RETVAL = newSV (0);
          }
        else
          {
       /* no converter, return format_defaults built to Perl for the class */
       /* NOTE we only return options, not other information that could be in
          CONVERTER_INITIALIZATION_INFO, as when called on a class, it
          is what is expected */
            RETVAL
              = build_sv_options_from_options_list (&format_defaults->conf);
            destroy_converter_initialization_info (format_defaults);
          }
    OUTPUT:
        RETVAL

void
_html_converter_initialize_beginning (SV *converter_in)
      PREINIT:
        CONVERTER *self;
      CODE:
        self = get_sv_converter (converter_in,
                                 "_html_converter_initialize_beginning");
        if (self)
          {
            html_converter_initialize_beginning (self);
            html_pass_htmlxref (&self->html_converter->htmlxref,
                                converter_in);
          }

void
_XS_html_converter_get_customization (SV *converter_in, SV *default_formatting_references, SV *default_css_string_formatting_references, SV *default_commands_open, SV *default_commands_conversion, SV *default_css_string_commands_conversion, SV *default_types_open, SV *default_types_conversion, SV *default_css_string_types_conversion, SV *default_output_units_conversion, SV *default_special_unit_body, SV *customized_upper_case_commands, SV *customized_code_types, SV *customized_pre_class_types, SV *customized_accent_entities, SV *customized_style_commands, SV *customized_no_arg_commands_formatting, SV *customized_special_unit_info, SV *customized_direction_strings)
      PREINIT:
        CONVERTER *self;
      CODE:
        self = get_sv_converter (converter_in,
                                 "_XS_html_converter_get_customization");

        /* initialize first the special unit info, as the special unit
           directions are needed for the remainder of initialization.
           Therefore special unit Perl customization needs to be read
           and special unit initialization in C code needs to be run
           too before doing the remaining */
        html_converter_init_special_unit_varieties (self);
        html_converter_init_special_unit_sv (converter_in,
                                             customized_special_unit_info);
        html_converter_init_special_units_info (self);
        /* calls html_set_main_units_direction_names */
        html_converter_get_customization_sv (converter_in,
                         default_formatting_references,
                         default_css_string_formatting_references,
                         default_commands_open,
                         default_commands_conversion,
                         default_css_string_commands_conversion,
                         default_types_open,
                         default_types_conversion,
                         default_css_string_types_conversion,
                         default_output_units_conversion,
                         default_special_unit_body,
                         customized_upper_case_commands,
                         customized_code_types,
                         customized_pre_class_types,
                         customized_accent_entities,
                         customized_style_commands,
                         customized_no_arg_commands_formatting,
                         customized_direction_strings);

        html_converter_customize (self);

   /* at that point, the format specific informations, in particular the
      direction names is available, such that the directions can be set
      in customization variables needing them (icons, buttons). */
   /* fill options using information in associated Perl data */
        html_fill_sv_options (self->conf, self);
   /* fill options with C only information not associated with Perl data */
        html_fill_options_directions (self->conf, self);

# Not used by output or convert.  May be called on a converter when
# output nor convert are used.  Happens in tests.
void
conversion_initialization (SV *converter_in, const char *context, SV *document_in=0)
      PREINIT:
        DOCUMENT *document;
        CONVERTER *self;
      CODE:
        /* if a converter is properly initialized, the XS converter should
           always be found when XS is used */
        document = get_converter_and_document_from_sv (converter_in,
                                                     document_in, &self);

        html_conversion_initialization (self, context, document);

        html_pass_conversion_initialization (self, converter_in);

# override for the whole output function
SV *
output (SV *converter_in, SV *document_in)
      PREINIT:
        CONVERTER *self;
        DOCUMENT *document;
        char *paths[5];
        int status;
        TEXT result;
        int i;
        const char *output_file;
        const char *destination_directory;
        const char *output_filename;
        const char *document_name;
      CODE:
        document = get_converter_and_document_from_sv (converter_in,
                                                     document_in, &self);

        html_conversion_initialization (self, "_output", document);

        html_pass_conversion_initialization (self, converter_in);

        text_init (&result);

        status = html_setup_output (self, paths);
        if (!status)
          {
            memset (paths, 0, 5 * sizeof (char *));
            goto finalization;
          }

        html_pass_converter_setup_state (self, converter_in);

        output_file = paths[0];
        destination_directory = paths[1];
        output_filename = paths[2];
        document_name = paths[3];

        html_prepare_conversion_units (self);
        HTML_CONVERTER_STATE *self_html = self->html_converter;

        if (self_html->external_references_number > 0)
          store_output_units_texinfo_tree (self, converter_in);
        else
          set_document_units_handle (self, converter_in);

        /* calls Perl customization functions, so need to be done after
           building output units to be able to retrieve
           output units references in Perl */
        html_prepare_conversion_units_targets (self, document_name);

        /* _translate_names */
        html_translate_names (self);
        build_html_formatting_state (self);

        html_prepare_units_directions_files (self,
                   output_file, destination_directory, output_filename,
                                document_name);

        if (self->html_converter->external_references_number > 0)
          store_output_units_texinfo_tree (self, converter_in);

        status = html_prepare_converted_output_info (self, output_file,
                                                     output_filename);

        if (!status)
          goto finalization;

        if (self->document)
          {
            result = html_convert_output (self, self->document->tree,
                        output_file, destination_directory, output_filename,
                        document_name);

            build_html_formatting_state (self);
          }

        if (!result.text)
          goto finalization;

        if (result.end > 0 && !strlen (output_file))
          {
            if (self->conf->TEST.o.integer <= 0 )
              {
    /* This case is unlikely to happen, as there is no output file
       only if formatting is called as convert, which only happens in tests.
     */
                html_do_js_files (self);
              }
            goto finalization;
          }

        /* output to a file only */
        text_destroy (&result);

        status = html_finish_output (self, output_file, destination_directory);

      finalization:
        for (i = 0; i < 5; i++)
          {
            non_perl_free (paths[i]);
          }
        html_conversion_finalization (self);

        /* do that as late as possible, to pass all the files */
        build_output_files_information (converter_in,
                                        &self->output_files_information);

        /* consider that the files information is now a responsibility of
           Perl */

        clear_output_files_information (&self->output_files_information);

        html_check_transfer_state_finalization (self);

        if (result.text)
          {
            RETVAL = newSVpv_utf8 (result.text, result.end);
            non_perl_free (result.text);
          }
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

# override for the whole convert function
SV *
convert (SV *converter_in, SV *document_in)
      PREINIT:
        DOCUMENT *document;
        CONVERTER *self;
        TEXT result;
      CODE:
        document = get_converter_and_document_from_sv (converter_in,
                                                     document_in, &self);

        html_conversion_initialization (self, "_convert", document);

        html_pass_conversion_initialization (self, converter_in);

        html_setup_convert (self);
        html_pass_converter_setup_state (self, converter_in);

        html_prepare_conversion_units (self);

        if (self->html_converter->external_references_number > 0)
          store_output_units_texinfo_tree (self, converter_in);
        else
          set_document_units_handle (self, converter_in);

        /* calls Perl customization functions, so need to be done after
           building output units to be able to retrieve
           output units references in Perl */
        html_prepare_conversion_units_targets (self, 0);

        html_setup_output_simple_page (self, "");

        /* setup global targets.  It is not clearly relevant to have those
           global targets when called as convert, but the Top global
           unit directions is often referred to in code, so at least this
           global target needs to be setup.
           Since the relative directions are not set, this leads to lone
           global direction buttons such as [Contents] or [Index] appearing
           in otherwise empty navigation headings if those global directions
           are set and present in the buttons, as is the case in the default
           buttons.  For example in converters_tests/ref_in_sectioning
           or converters_tests/sections_and_printindex.
         */
        html_prepare_output_units_global_targets (self);

        if (self->html_converter->external_references_number > 0)
          store_output_units_texinfo_tree (self, converter_in);

        /* _translate_names */
        /* setup untranslated strings */
        html_translate_names (self);
        build_html_formatting_state (self);

        html_prepare_direction_icons (self);
        html_prepare_simpletitle (self);

        /* title.  Not often set in the default case, as convert() is only
           used in the *.t tests, and a title requires both simpletitle_tree
           and SHOW_TITLE set, with the default formatting function.
         */
        html_prepare_title_titlepage (self, "", "");

        /* main conversion here */
        result = html_convert_convert (self, self->document->tree);
        build_html_formatting_state (self);

        html_conversion_finalization (self);

        html_check_transfer_state_finalization (self);

        RETVAL = newSVpv_utf8 (result.text, result.end);
        non_perl_free (result.text);
    OUTPUT:
        RETVAL

SV *
output_internal_links (SV *converter_in)
     PREINIT:
        CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in, "output_internal_links");
        if (self)
          {
            char *result = html_output_internal_links (self);
            RETVAL = newSVpv_utf8 (result, 0);
            non_perl_free (result);
          }
        else
          RETVAL = newSV(0);
    OUTPUT:
        RETVAL


# Diverse overriden functions, implementing the texi2any HTML Perl
# customization API, in particular through overriding conversion functions
# setting the state.

void
_new_document_context (SV *converter_in, char *context_name, ...)
      PROTOTYPE: $$;$$$
      PREINIT:
        CONVERTER *self;
        const char *document_global_context = 0;
        const char *block_command_name = 0;
        unsigned long context_type = 0;
        enum command_id block_command = 0;
      CODE:
        self = get_sv_converter (converter_in, "_new_document_context");
        if (items > 2 && SvOK(ST(2)))
          context_type = SvIV (ST(2));
        if (items > 3 && SvOK(ST(3)))
          document_global_context = SvPVutf8_nolen (ST(3));
        if (items > 4 && SvOK(ST(4)))
          block_command_name = SvPVutf8_nolen (ST(4));
        if (block_command_name)
          block_command = lookup_builtin_command (block_command_name);

        if (self)
          {
            html_new_document_context (self, context_name, context_type,
                                       document_global_context, block_command);
          }

void
_pop_document_context (SV *converter_in)
      PREINIT:
        CONVERTER *self;
      CODE:
        self = get_sv_converter (converter_in, "_pop_document_context");
        if (self)
          {
            html_pop_document_context (self);
          }

int
_open_command_update_context (SV *converter_in, char *command_name)
     PREINIT:
        CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "_open_command_update_context");
        RETVAL = 0;
        if (self)
          {
            enum command_id cmd = lookup_builtin_command (command_name);
            RETVAL = html_open_command_update_context (self, cmd);
          }
    OUTPUT:
        RETVAL

void
_convert_command_update_context (SV *converter_in, char *command_name)
     PREINIT:
        CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "_convert_command_update_context");
        if (self)
          {
            enum command_id cmd = lookup_builtin_command (command_name);
            html_convert_command_update_context (self, cmd);
          }

void
_open_type_update_context (SV *converter_in, char *type_name)
     PREINIT:
        CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "_open_type_update_context");
        if (self)
          {
            enum element_type type = find_element_type (type_name);
            html_open_type_update_context (self, type);
          }

void
_convert_type_update_context (SV *converter_in, char *type_name)
     PREINIT:
        CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "_convert_type_update_context");
        if (self)
          {
            enum element_type type = find_element_type (type_name);
            html_convert_type_update_context (self, type);
          }

void
_set_code_context (SV *converter_in, int code)
     PREINIT:
        CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "_set_code_context");
        if (self)
          html_set_code_context (self, code);

void
_pop_code_context (SV *converter_in)
     PREINIT:
        CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "_pop_code_context");
        if (self)
          html_pop_code_context (self);

void
_set_string_context (SV *converter_in)
     PREINIT:
        CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "_set_string_context");
        if (self)
          html_set_string_context (self);

void
_unset_string_context (SV *converter_in)
     PREINIT:
        CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "_unset_string_context");
        if (self)
          html_unset_string_context (self);

void
_set_raw_context (SV *converter_in)
     PREINIT:
        CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "_set_raw_context");
        if (self)
          html_set_raw_context (self);

void
_unset_raw_context (SV *converter_in)
     PREINIT:
        CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "_unset_raw_context");
        if (self)
          html_unset_raw_context (self);

void
_set_multiple_conversions (SV *converter_in, SV *multiple_pass_sv)
     PREINIT:
        CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "_set_multiple_conversions");
        if (self)
          {
            char *multiple_pass;
            if (SvOK (multiple_pass_sv))
              multiple_pass = SvPVutf8_nolen (multiple_pass_sv);
            else
              multiple_pass = 0;
            html_set_multiple_conversions (self, multiple_pass);
          }

void
_unset_multiple_conversions (SV *converter_in)
     PREINIT:
        CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "_unset_multiple_conversions");
        if (self)
          html_unset_multiple_conversions (self);

SV *
multi_expanded_region (SV *converter_in)
     PREINIT:
        CONVERTER *self;
        const char *multi_expanded = 0;
     CODE:
        self = get_sv_converter (converter_in,
                                 "multi_expanded_region");
        if (self)
          multi_expanded = html_multi_expanded_region (self);

        if (multi_expanded)
          RETVAL = newSVpv_utf8 (multi_expanded, 0);
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL


SV *
_debug_print_html_contexts (SV *converter_in)
     PREINIT:
        const CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "_debug_print_html_contexts");
        if (self)
          {
            char *result = debug_print_html_contexts (self);
            RETVAL = newSVpv_utf8 (result, 0);
            non_perl_free (result);
          }
        else
          RETVAL = newSVpv_utf8 ("", 0);
    OUTPUT:
        RETVAL

SV *
get_info (SV *converter_in, const char *converter_info)
     PREINIT:
        const CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "get_info");
        RETVAL = pass_sv_converter_info (self, converter_info, converter_in);
    OUTPUT:
        RETVAL

int
in_math (SV *converter_in)
     PREINIT:
        const CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "in_math");
        RETVAL = html_in_math (self);
    OUTPUT:
        RETVAL

int
in_preformatted_context (SV *converter_in)
     PREINIT:
        const CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "in_preformatted_context");
        RETVAL = html_in_preformatted_context (self);
    OUTPUT:
        RETVAL

int
inside_preformatted (SV *converter_in)
     PREINIT:
        const CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "inside_preformatted");
        RETVAL = html_inside_preformatted (self);
    OUTPUT:
        RETVAL

int
in_upper_case (SV *converter_in)
     PREINIT:
        const CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "in_upper_case");
        RETVAL = html_in_upper_case (self);
    OUTPUT:
        RETVAL

int
in_non_breakable_space (SV *converter_in)
     PREINIT:
        const CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "in_non_breakable_space");
        RETVAL = html_in_non_breakable_space (self);
    OUTPUT:
        RETVAL

int
in_space_protected (SV *converter_in)
     PREINIT:
        const CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "in_space_protected");
        RETVAL = html_in_space_protected (self);
    OUTPUT:
        RETVAL

int
in_code (SV *converter_in)
     PREINIT:
        const CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "in_code");
        RETVAL = html_in_code (self);
    OUTPUT:
        RETVAL

int
in_string (SV *converter_in)
     PREINIT:
        const CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "in_string");
        RETVAL = html_in_string (self);
    OUTPUT:
        RETVAL

int
in_verbatim (SV *converter_in)
     PREINIT:
        const CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "in_verbatim");
        RETVAL = html_in_verbatim (self);
    OUTPUT:
        RETVAL

int
in_raw (SV *converter_in)
     PREINIT:
        const CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "in_raw");
        RETVAL = html_in_raw (self);
    OUTPUT:
        RETVAL

int
in_multiple_conversions (SV *converter_in)
     PREINIT:
        const CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "in_multiple_conversions");
        RETVAL = html_in_multiple_conversions (self);
    OUTPUT:
        RETVAL

int
paragraph_number (SV *converter_in)
     PREINIT:
        const CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "paragraph_number");
        RETVAL = html_paragraph_number (self);
    OUTPUT:
        RETVAL

int
preformatted_number (SV *converter_in)
     PREINIT:
        const CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "preformatted_number");
        RETVAL = html_preformatted_number (self);
    OUTPUT:
        RETVAL

const char *
top_block_command (SV *converter_in)
     PREINIT:
        const CONVERTER *self;
        enum command_id cmd;
     CODE:
        self = get_sv_converter (converter_in,
                                 "top_block_command");
        cmd = html_top_block_command (self);
        RETVAL = builtin_command_name (cmd);
    OUTPUT:
        RETVAL

SV *
preformatted_classes_stack (SV *converter_in)
     PREINIT:
        const CONVERTER *self;
        const COMMAND_OR_TYPE_STACK *preformatted_classes_stack;
        AV *preformatted_classes_av;
        size_t i;
     CODE:
        self = get_sv_converter (converter_in,
                                 "preformatted_classes_stack");
        preformatted_classes_stack = html_preformatted_classes_stack (self);
        preformatted_classes_av = newAV();
        for (i = 0; i < preformatted_classes_stack->number; i++)
          {
            const COMMAND_OR_TYPE *cmd_or_type
              = &preformatted_classes_stack->list[i];
            const char *pre_class = 0;
            if (cmd_or_type->variety == CTV_type_command)
              pre_class = command_data[cmd_or_type->ct.cmd].cmdname;
            else if (cmd_or_type->variety == CTV_type_type)
              pre_class
                = self->html_converter->pre_class_types[cmd_or_type->ct.type];
            SV *class_sv
              = newSVpv_utf8 (pre_class, 0);
            av_push (preformatted_classes_av, class_sv);
          }
        RETVAL = newRV_noinc ((SV *)preformatted_classes_av);
    OUTPUT:
        RETVAL

const char *
in_align (SV *converter_in)
     PREINIT:
        const CONVERTER *self;
        enum command_id cmd;
     CODE:
        self = get_sv_converter (converter_in, "in_align");
        cmd = html_in_align (self);
        RETVAL = builtin_command_name (cmd);
    OUTPUT:
        RETVAL

SV *
current_filename (SV *converter_in)
     PREINIT:
        const CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in, "current_filename");
        RETVAL = newSVpv_utf8 (self->html_converter->current_filename.filename,
                               0);
    OUTPUT:
        RETVAL

SV *
current_output_unit (SV *converter_in)
     PREINIT:
        CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in, "current_output_unit");
        HTML_CONVERTER_STATE *self_html = self->html_converter;

        if (!self_html->current_output_unit)
          RETVAL = newSV (0);
        else
          {
            store_output_units_texinfo_tree (self, converter_in);

            if (!self_html->current_output_unit->hv)
              {
                fprintf (stderr,
                         "BUG: XS current_output_unit No hv: %zu %s\n",
                         self_html->current_output_unit->index,
                         self_html->current_output_unit->unit_filename);
                RETVAL = newSV (0);
              }
            else
              RETVAL = newRV_inc ((SV *) self_html->current_output_unit->hv);
          }
    OUTPUT:
        RETVAL

SV *
count_elements_in_filename (SV *converter_in, const char *spec, filename)
        const char *filename = SvPVutf8_nolen($arg);
     PREINIT:
        IV count = -1;
        const CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "count_elements_in_filename");
        if (self)
          {
            int i;
            for (i = 0; count_elements_in_filename_type_names[i]; i++)
              if (!strcmp (spec, count_elements_in_filename_type_names[i]))
                break;
            if (!count_elements_in_filename_type_names[i])
              {
                fprintf (stderr, "ERROR: unknown count type: %s\n", spec);
              }
            else
              {
                count = (IV) html_count_elements_in_filename (self, i,
                                                              filename);
              }
          }
         if (count >= 0)
          RETVAL = newSViv (count);
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

SV *
is_format_expanded (SV *converter_in, format)
        const char *format = SvPVutf8_nolen($arg);
     PREINIT:
        CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "is_format_expanded");
        if (self)
          {
            int expanded = format_expanded_p (self->expanded_formats, format);
            RETVAL = newSViv ((IV)expanded);
          }
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

void
register_file_information (SV *converter_in, key, int value)
        const char *key = SvPVutf8_nolen($arg);
     PREINIT:
        CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "register_file_information");
        if (self)
          {
            const char *stored_key = add_string (&self->small_strings, key);
            html_register_file_information (self, stored_key, value);
          }

void
get_file_information (SV *converter_in, key, ...)
        const char *key = SvPVutf8_nolen($arg);
    PROTOTYPE: $$;$
     PREINIT:
        CONVERTER *self;
        SV *filename_sv = 0;
        int found = 0;
        int result = 0;
        SV *found_sv;
        SV *result_sv;
     PPCODE:
        self = get_sv_converter (converter_in,
                                 "get_file_information");
        if (items > 2 && SvOK(ST(2)))
          filename_sv = ST(2);
        if (self)
          {
            const char *filename = 0;
            int status;
            if (filename_sv)
              filename = SvPVutf8_nolen (filename_sv);
            result = html_get_file_information (self, key, filename, &status);
            if (status >= 0)
              found = 1;
          }
        found_sv = newSViv ((IV)found);
        if (found)
          result_sv = newSViv ((IV)result);
        else
          result_sv = newSV (0);

        EXTEND(SP, 2);
        PUSHs(sv_2mortal(found_sv));
        PUSHs(sv_2mortal(result_sv));

SV *
command_id (SV *converter_in, SV *element_sv)
     PREINIT:
        CONVERTER *self;
        const char *id = 0;
        const ELEMENT *element;
     CODE:
        element = element_converter_from_sv (converter_in, element_sv,
                                             "command_id", &self);
        if (element)
          id = html_command_id (self, element);

        if (id)
          RETVAL = newSVpv_utf8 (id, 0);
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

SV *
command_contents_target (SV *converter_in, SV *element_sv, cmdname)
        const char *cmdname = SvPVutf8_nolen($arg);
     PREINIT:
        CONVERTER *self;
        const char *id = 0;
        const ELEMENT *element;
     CODE:
        element = element_converter_from_sv (converter_in, element_sv,
                                             "command_contents_target",
                                             &self);
        if (element)
          {
            enum command_id cmd = lookup_builtin_command (cmdname);
            id = html_command_contents_target (self, element, cmd);
          }

        if (id)
          RETVAL = newSVpv_utf8 (id, 0);
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

SV *
footnote_location_target (SV *converter_in, SV *element_sv)
     PREINIT:
        CONVERTER *self;
        const char *id = 0;
        const ELEMENT *element;
     CODE:
        element = element_converter_from_sv (converter_in, element_sv,
                                             "footnote_location_target",
                                             &self);
        if (element)
          id = html_footnote_location_target (self, element);

        if (id)
          RETVAL = newSVpv_utf8 (id, 0);
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

SV *
command_filename (SV *converter_in, SV *element_sv)
     PREINIT:
        CONVERTER *self;
        const char *filename = 0;
        const ELEMENT *element;
     CODE:
        element = element_converter_from_sv (converter_in, element_sv,
                                             "command_filename",
                                             &self);
        if (element)
          {
            const FILE_NUMBER_NAME *file_number_name
              = html_command_filename (self, element);
            if (file_number_name)
              {
                filename = file_number_name->filename;
              }
          }

        if (filename)
          RETVAL = newSVpv_utf8 (filename, 0);
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

SV *
command_root_element_command (SV *converter_in, SV *element_sv)
     PREINIT:
        CONVERTER *self;
        const ELEMENT *root_element_command = 0;
        const ELEMENT *element;
     CODE:
        element = element_converter_from_sv (converter_in, element_sv,
                                          "command_root_element_command",
                                             &self);
        if (element)
          {
            root_element_command
              = html_command_root_element_command (self, element);
          }

        if (root_element_command)
          RETVAL = newSVsv ((SV *) root_element_command->sv);
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

SV *
command_node (SV *converter_in, SV *element_sv)
     PREINIT:
        CONVERTER *self;
        const ELEMENT *node_element = 0;
        const ELEMENT *element;
     CODE:
        element = element_converter_from_sv (converter_in, element_sv,
                                             "command_node", &self);
        if (element)
          node_element = html_command_node (self, element);

        if (node_element)
          RETVAL = newSVsv ((SV *) node_element->sv);
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

SV *
_internal_command_href (SV *converter_in, SV *element_sv, SV *source_filename_sv=0, SV *specified_target_sv=0)
     PREINIT:
        CONVERTER *self;
        char *href = 0;
        const ELEMENT *element;
     CODE:
        element = element_converter_from_sv (converter_in, element_sv,
                                        "_internal_command_href", &self);

        if (element)
          {
            const char *source_filename = 0;
            const char *specified_target = 0;
            if (source_filename_sv && SvOK (source_filename_sv))
              source_filename = SvPVutf8_nolen (source_filename_sv);
            if (specified_target_sv && SvOK (specified_target_sv))
              specified_target = SvPVutf8_nolen (specified_target_sv);
            href = html_internal_command_href (self, element, source_filename,
                                               specified_target);
          }

        if (href)
          {
            RETVAL = newSVpv_utf8 (href, 0);
            non_perl_free (href);
          }
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

SV *
command_contents_href (SV *converter_in, SV *element_sv, cmdname, SV *source_filename_sv=0)
        const char *cmdname = SvPVutf8_nolen($arg);
     PREINIT:
        CONVERTER *self;
        char *href = 0;
        const ELEMENT *element;
     CODE:
        element = element_converter_from_sv (converter_in, element_sv,
                                        "command_contents_href", &self);

        if (element)
          {
            enum command_id cmd = lookup_builtin_command (cmdname);
            const char *source_filename = 0;
            if (source_filename_sv && SvOK (source_filename_sv))
              source_filename = SvPVutf8_nolen(source_filename_sv);
            href = html_command_contents_href (self, element, cmd,
                                               source_filename);
          }

        if (href)
          {
            RETVAL = newSVpv_utf8 (href, 0);
            non_perl_free (href);
          }
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

SV *
footnote_location_href (SV *converter_in, SV *element_sv, SV *source_filename_sv=0, SV *specified_target_sv=0, SV *target_filename_sv=0)
     PREINIT:
        CONVERTER *self;
        char *href = 0;
        const ELEMENT *element;
     CODE:
        element = element_converter_from_sv (converter_in, element_sv,
                                        "footnote_location_href", &self);
        if (element)
          {
            const char *source_filename = 0;
            const char *specified_target = 0;
            const char *target_filename_in = 0;
            if (source_filename_sv && SvOK(source_filename_sv))
              source_filename = SvPVutf8_nolen (source_filename_sv);
            if (specified_target_sv && SvOK(specified_target_sv))
              specified_target = SvPVutf8_nolen (specified_target_sv);
            if (target_filename_sv && SvOK(target_filename_sv))
              target_filename_in = SvPVutf8_nolen (target_filename_sv);

            href = html_footnote_location_href (self, element, source_filename,
                                         specified_target, target_filename_in);
          }

        if (href)
          {
            RETVAL = newSVpv_utf8 (href, 0);
            non_perl_free (href);
          }
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

SV *
_internal_command_text (SV *converter_in, SV *element_sv, const char *type)
     PREINIT:
        CONVERTER *self;
        char *text = 0;
        const ELEMENT *element;
     CODE:
        element = element_converter_from_sv (converter_in, element_sv,
                                        "_internal_command_text", &self);
        if (element)
          {
            int j;
            enum html_text_type text_type = 0;
            for (j = 0; j < HTT_section +1; j++)
              {
                if (!strcmp (html_command_text_type_name[j], type))
                  {
                    text_type = j;
                    break;
                  }
              }
            text
              = html_internal_command_text (self, element, text_type);
          }

        if (text)
          {
            RETVAL = newSVpv_utf8 (text, 0);
            non_perl_free (text);
          }
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

SV *
_internal_command_name (SV *converter_in, SV *element_sv, const char *type)
     PREINIT:
        CONVERTER *self;
        char *text = 0;
        const ELEMENT *element;
     CODE:
        element = element_converter_from_sv (converter_in, element_sv,
                                     "_internal_command_name", &self);
        if (element)
          {
            int j;
            enum html_text_type text_type = 0;
            for (j = 0; j < HTT_section +1; j++)
              {
                if (!strcmp (html_command_text_type_name[j], type))
                  {
                    text_type = j;
                    break;
                  }
              }
            text
              = html_internal_command_name (self, element, text_type);
          }

        if (text)
          {
            RETVAL = newSVpv_utf8 (text, 0);
            non_perl_free (text);
          }
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

SV *
command_description (SV *converter_in, SV *element_sv, const char *type=0)
     PREINIT:
         CONVERTER *self;
         char *text = 0;
         const ELEMENT *element;
     CODE:
         element = element_converter_from_sv (converter_in, element_sv,
                                         "command_description", &self);
         if (element)
           {
             int j;
             enum html_text_type text_type = 0;
             for (j = 0; j < HTT_string +1; j++)
               {
                 if (!strcmp (html_command_text_type_name[j], type))
                   {
                     text_type = j;
                     break;
                   }
               }
             text
               = html_command_description (self, element, text_type);
           }

         if (text)
           {
             RETVAL = newSVpv_utf8 (text, 0);
             non_perl_free (text);
           }
         else
           RETVAL = newSV (0);
    OUTPUT:
         RETVAL

SV *
unit_is_top_output_unit (SV *converter_in, SV *output_unit_sv)
     PREINIT:
        CONVERTER *self;
        int result = 0;
     CODE:
        self = get_sv_converter (converter_in,
                                 "unit_is_top_output_unit");
        HTML_CONVERTER_STATE *self_html = self->html_converter;
        if (self && self->document
            && self_html->output_units_descriptors[OUDT_units])
          {
            OUTPUT_UNIT *output_unit
              = get_output_unit_from_sv (self->document,
                           self_html->output_units_descriptors[OUDT_units],
                                         output_unit_sv);
            if (output_unit)
              result = html_unit_is_top_output_unit (self, output_unit);
          }
        RETVAL = newSViv ((IV) result);
    OUTPUT:
         RETVAL

# second argument is type_name
SV *
get_special_unit_info_varieties (SV *converter_in, SV *)
     PREINIT:
        CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "get_special_unit_info_varieties");
        if (self)
          {
            /* we ignore the type_name as the varieties are the same for
               all the types */
            AV *varieties_av = build_string_list
              (&self->html_converter->special_unit_varieties, svt_char);
            RETVAL = newRV_noinc ((SV *) varieties_av);
          }
        else
          /* Note that it is not expected by callers to get something else
             than a list */
          RETVAL = newSV (0);
    OUTPUT:
         RETVAL

SV *
special_unit_info (SV *converter_in, type_name, special_unit_variety)
        const char *type_name = SvPVutf8_nolen($arg);
        const char *special_unit_variety = SvPVutf8_nolen($arg);
     PREINIT:
        CONVERTER *self;
        const char *text = 0;
     CODE:
        self = get_sv_converter (converter_in,
                                 "special_unit_info");
        if (self)
          {
            int j;
            enum special_unit_info_type type = SUI_type_none;

            for (j = 0; j < SPECIAL_UNIT_INFO_TYPE_NR; j++)
              {
                if (!strcmp (special_unit_info_type_names[j], type_name))
                  {
                    type = j;
                    break;
                  }
              }

            if (type == SUI_type_none)
              {
                message_list_document_error (&self->error_messages,
                                             self->conf, 0,
                                  "unknown special unit info: %s",
                                   type_name);
              }
            else
              {
                text = html_special_unit_info (self, type,
                                               special_unit_variety);
              }
          }

         if (text)
           RETVAL = newSVpv_utf8 (text, 0);
         else
           RETVAL = newSV (0);
    OUTPUT:
         RETVAL

SV *
special_unit_info_text (SV *converter_in, type_name, special_unit_variety, SV *context_type_sv=0)
        const char *type_name = SvPVutf8_nolen($arg);
        const char *special_unit_variety = SvPVutf8_nolen($arg);
     PREINIT:
        CONVERTER *self;
        char *text = 0;
     CODE:
        self = get_sv_converter (converter_in,
                                 "special_unit_info_text");
        if (self)
          {
            int j;
            enum direction_string_context context_type = 0;
            enum special_unit_info_tree type = SUIT_type_none;

            for (j = 0; j < SPECIAL_UNIT_INFO_TREE_NR; j++)
              {
                if (!strcmp (special_unit_info_tree_names[j], type_name))
                  {
                    type = j;
                    break;
                  }
              }

            if (type == SUIT_type_none)
              {
                message_list_document_error (&self->error_messages,
                                             self->conf, 0,
                                  "unknown special unit info tree: %s",
                                   type_name);
              }
            else
              {
                if (context_type_sv && SvOK (context_type_sv))
                  {
                    const char *context_type_name
                       = SvPVutf8_nolen(context_type_sv);

                    if (!strcmp (context_type_name, "string"))
                      context_type = TDS_context_string;
                  }
                text
                  = html_special_unit_info_text (self, type,
                                                 special_unit_variety,
                                                 context_type);
              }
          }

         if (text)
           {
             RETVAL = newSVpv_utf8 (text, 0);
             non_perl_free (text);
           }
         else
           RETVAL = newSV (0);
    OUTPUT:
         RETVAL

SV *
direction_string (SV *converter_in, direction_name, string_type_name, SV* context_name_sv=0)
        const char *direction_name = SvPVutf8_nolen($arg);
        const char *string_type_name = SvPVutf8_nolen($arg);

     PREINIT:
        CONVERTER *self;
        const char *result = 0;
     CODE:
        self = get_sv_converter (converter_in,
                                 "direction_string");
        if (self)
          {
            enum direction_string_context context = TDS_context_normal;
            enum direction_string_type DS_type;
            int DS_type_found = -1;

            if (context_name_sv && SvOK (context_name_sv))
              {
                const char *context_name
                    = SvPVutf8_nolen(context_name_sv);
                if (!strcmp (context_name, "string"))
                  context = TDS_context_string;
              }

            for (DS_type = 0; DS_type < TDS_TYPE_MAX_NR; DS_type++)
              {
                const char *type_name = direction_string_type_names[DS_type];
                if (!strcmp (string_type_name, type_name))
                  {
                    DS_type_found = DS_type;
                    break;
                  }
              }
            if (DS_type_found == -1)
              {
                message_list_document_error (&self->error_messages,
                                             self->conf, 0,
                                  "unknown direction string type: %s",
                                   string_type_name);
              }
            else
              {
                static const char *first_in_file_str = "FirstInFile";
                const size_t first_in_file_len = strlen ("FirstInFile");
                int direction;

                /* remove leading FirstInFile */
                if (strlen (direction_name) > first_in_file_len
                    && !memcmp (first_in_file_str, direction_name,
                                first_in_file_len))
                  direction_name += first_in_file_len; 

                direction
                  = html_get_direction_index (self, direction_name);
                if (direction < 0)
                  {/* be silent as in Perl
                    message_list_document_error (&self->error_messages,
                                             self->conf, 0,
                                  "unknown direction: %s",
                                   direction_name);
                    */
                  }
                else
                  {
                    result = html_direction_string (self, direction,
                                                    DS_type_found, context);
                  }
              }
          }

        if (result)
          RETVAL = newSVpv_utf8 (result, 0);
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

SV *
global_direction_unit (SV *converter_in, direction_name)
        const char *direction_name = SvPVutf8_nolen($arg);
     PREINIT:
        CONVERTER *self;
        const OUTPUT_UNIT *output_unit = 0;
     CODE:
        self = get_sv_converter (converter_in,
                                 "global_direction_unit");
        if (self)
          {
            HTML_CONVERTER_STATE *self_html = self->html_converter;

            if (self_html->global_units_direction_names.number == 0)
              html_setup_global_units_direction_names (self);
            store_output_units_texinfo_tree (self, converter_in);

            output_unit
              = html_find_direction_name_global_unit (self, direction_name);
          }
        if (output_unit && output_unit->hv)
          RETVAL = newRV_inc ((SV *) output_unit->hv);
        /* should not happen */
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

SV *
global_direction_text (SV *converter_in, direction_name)
        const char *direction_name = SvPVutf8_nolen($arg);
     PREINIT:
        CONVERTER *self;
        int found = 0;
     CODE:
        self = get_sv_converter (converter_in,
                                 "global_direction_text");
        if (self)
          {
            HTML_CONVERTER_STATE *self_html = self->html_converter;
            if (self_html->global_texts_direction_names.number == 0)
              html_setup_global_texts_direction_names (self);
            if (string_exists_in_sorted_string_list
                  (&self_html->global_texts_direction_names,
                   direction_name))
              found = 1;
          }
        if (found)
          RETVAL = newSViv ((IV) 1);
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

# TODO: this interface is never called in the test suite, although it
# could be called in Perl _convert for @documentlanguage* and
# @documentscript.  When XS is used, Perl _convert is only called through
# Perl convert_tree, which, in turn is only called from user-defined
# customization code.  Therefore, as long as convert_tree is never called
# in user-defined functions on a tree with one of those commands, it should
# not be called.  In general, the user-defined functions call convert_tree
# on brace commands, line commands arguments, menus or translated strings.
# The commands should never appear in those situations, which explains
# why this function is never called.
void
_translate_names (SV *converter_in)
  PREINIT:
        CONVERTER *self = 0;
     CODE:
        self = get_sv_converter (converter_in, "_translate_names");

        /* TODO if this function is called, the C current_lang_translations
           should probably be reset based on converter_in, or all the
           functions that modify current_lang_translations should be
           overriden */
        html_translate_names (self);
        build_html_formatting_state (self);

void
_XS_set_shared_conversion_state (SV *converter_in, cmdname, state_name, ...)
        const char *cmdname = SvPVutf8_nolen($arg);
        const char *state_name = SvPVutf8_nolen($arg);
     PREINIT:
        CONVERTER *self;
        SV **args_sv = 0;
        int args_nr = 0;
     CODE:
        self = get_sv_converter (converter_in,
                                 "_XS_set_shared_conversion_state");
        args_nr = items - 3;
        if (args_nr > 0)
          {
            int i;
            args_sv = (SV **) malloc (args_nr * sizeof (SV *));
            for (i = 0; i < args_nr; i++)
              {
                args_sv[i] = ST(i+3);
              }
          }
        html_set_shared_conversion_state (self, converter_in,
                               cmdname, state_name, args_nr, args_sv);
        free (args_sv);

SV *
_XS_get_shared_conversion_state (SV *converter_in, cmdname, state_name, ...)
        const char *cmdname = SvPVutf8_nolen($arg);
        const char *state_name = SvPVutf8_nolen($arg);
     PREINIT:
        CONVERTER *self;
        SV **args_sv = 0;
        int args_nr = 0;
     CODE:
        self = get_sv_converter (converter_in,
                                 "_XS_get_shared_conversion_state");
        args_nr = items - 3;
        if (args_nr > 0)
          {
            int i;
            args_sv = (SV **) malloc (args_nr * sizeof (SV *));
            for (i = 0; i < args_nr; i++)
              {
                args_sv[i] = ST(i+3);
              }
          }
        RETVAL = html_get_shared_conversion_state (self, converter_in,
                                    cmdname, state_name, args_nr, args_sv);
        free (args_sv);
    OUTPUT:
        RETVAL

void
register_opened_section_level (SV *converter_in, filename, int level, close_string)
        const char *filename = SvPVutf8_nolen($arg);
        const char *close_string = SvPVutf8_nolen($arg);
     PREINIT:
        CONVERTER *self;
     CODE:
        self = get_sv_converter (converter_in,
                                 "register_opened_section_level");
        if (self)
          {
            html_register_opened_filename_section_level (self, filename,
                                                         level, close_string);
          }

SV *
close_registered_sections_level (SV *converter_in, filename, int level)
        const char *filename = SvPVutf8_nolen($arg);
     PREINIT:
        CONVERTER *self;
        AV *closed_elements_av;
     CODE:
        self = get_sv_converter (converter_in,
                                 "close_registered_sections_level");
        closed_elements_av = newAV ();
        if (self)
          {
            STRING_LIST *closed_elements
              = html_close_registered_filename_sections_level (self,
                                                            filename, level);

            if (closed_elements->number > 0)
              {
                size_t i;
                for (i = 0; i < closed_elements->number; i++)
                  {
                    SV *close_string_sv
                         = newSVpv_utf8 (closed_elements->list[i], 0);
                    av_push (closed_elements_av, close_string_sv);
                  }
              }
            destroy_string_list (closed_elements);
          }
        RETVAL = newRV_noinc ((SV *) closed_elements_av);
    OUTPUT:
        RETVAL

void
set_global_direction (SV *converter_in, direction, ...)
        const char *direction = SvPVutf8_nolen($arg);
    PROTOTYPE: $$;$
    PREINIT:
        CONVERTER *self;
        const char *node_name = 0;
    CODE:
        self = get_sv_converter (converter_in,
                                 "set_global_direction");
        if (items > 2 && SvOK(ST(2)))
          node_name = SvPVutf8_nolen(ST(2));

        if (self)
          {
            html_set_global_direction (self,
                &self->html_converter->customized_global_units_directions,
                direction, node_name);
          }

SV *
html_attribute_class (SV *converter_in, element, ...)
        const char *element = SvPVutf8_nolen($arg);
    PROTOTYPE: $$;$
    PREINIT:
        CONVERTER *self;
        SV *classes_sv = 0;
        STRING_LIST *classes = 0;
    CODE:
        self = get_sv_converter (converter_in,
                                 "html_attribute_class");
        if (items > 2 && SvOK(ST(2)))
          classes_sv = ST(2);

        if (self)
          {
            char *result;
            if (classes_sv)
              {
                classes = new_string_list ();
                add_svav_to_string_list (classes_sv, classes, svt_char);
              }
            result = html_attribute_class (self, element, classes);
            if (classes)
              destroy_string_list (classes);
            RETVAL = newSVpv_utf8 (result, 0);
            non_perl_free (result);
          }
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

SV *
html_get_css_elements_classes (SV *converter_in, ...)
    PROTOTYPE: $;$
    PREINIT:
        CONVERTER *self;
        SV *filename_sv = 0;
        AV *css_selector_av;
    CODE:
        self = get_sv_converter (converter_in,
                                 "html_get_css_elements_classes");
        if (items > 1 && SvOK(ST(1)))
          filename_sv = ST(1);

        css_selector_av = newAV ();

        if (self)
          {
            STRING_LIST *result;
            const char *filename = 0;
            if (filename_sv)
              filename = SvPVutf8_nolen (filename_sv);
            result = html_get_css_elements_classes (self, filename);
            if (result)
              {
                if (result->number)
                  {
                    size_t i;
                    for (i = 0; i < result->number; i++)
                      {
                        SV *selector_sv
                           = newSVpv_utf8 (result->list[i], 0);
                        av_push (css_selector_av, selector_sv);
                      }
                  }
                destroy_string_list (result);
              }
          }
        RETVAL = newRV_noinc ((SV *) css_selector_av);
    OUTPUT:
        RETVAL

void
css_add_info (SV *converter_in, char *spec, css_info)
        const char *css_info = SvPVutf8_nolen($arg);
    PREINIT:
        CONVERTER *self;
    CODE:
        self = get_sv_converter (converter_in,
                                 "css_add_info");
        if (self)
          {
            enum css_info_type type = html_get_css_info_spec (spec);
            html_css_add_info (self, type, css_info);
          }

void
css_set_selector_style (SV *converter_in, css_info, SV *css_style_sv)
        const char *css_info = SvPVutf8_nolen($arg);
    PREINIT:
        CONVERTER *self;
    CODE:
        self = get_sv_converter (converter_in,
                                 "css_set_selector_style");
        if (self)
          {
            const char *css_style = 0;
            if (SvOK (css_style_sv))
              css_style = SvPVutf8_nolen (css_style_sv);

            HTML_CONVERTER_STATE *self_html = self->html_converter;
            html_css_set_selector_style (&self_html->css_element_class_styles,
                                         css_info, css_style);
          }

SV *
css_get_info (SV *converter_in, char *spec)
    PREINIT:
        CONVERTER *self;
        AV *result_av = 0;
    CODE:
        self = get_sv_converter (converter_in,
                                 "css_add_info");
        if (self)
          {
            const STRING_LIST *result;
            enum css_info_type type = html_get_css_info_spec (spec);
            result = html_css_get_info (self, type);
            if (result)
              result_av = build_string_list (result, svt_char);
           }
        if (!result_av)
          result_av = newAV ();
        RETVAL = newRV_noinc ((SV *) result_av);
    OUTPUT:
        RETVAL

SV *
css_get_selector_style (SV *converter_in, css_info)
        const char *css_info = SvPVutf8_nolen($arg);
    PREINIT:
        CONVERTER *self;
        const char *css_style = 0;
    CODE:
        self = get_sv_converter (converter_in,
                                 "css_get_selector_style");
        if (self)
          {
            css_style = html_css_get_selector_style (self, css_info);
          }
        if (css_style)
          RETVAL = newSVpv_utf8 (css_style, 0);
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

void
register_footnote (SV *converter_in, SV *command, footid, docid, int number_in_doc, footnote_location_filename, ...)
        const char *footid = SvPVutf8_nolen($arg);
        const char *docid = SvPVutf8_nolen($arg);
        const char *footnote_location_filename = SvPVutf8_nolen($arg);
      PROTOTYPE: $$$$$$$
      PREINIT:
        CONVERTER *self;
        ELEMENT *footnote = 0;
      CODE:
        self = get_sv_converter (converter_in,
                                 "register_footnote");
        if (self && self->document)
          {
            /* This code is about the same as get_perl_info.c
               find_element_from_sv, but simpler as we already know
               which command we are searching for */
            /* find footnote in XS using index in global commands */
            ELEMENT_LIST *footnotes
               = &self->document->global_commands.footnotes;
            HV *command_hv = (HV *) SvRV (command);
            SV **extra_sv
                = hv_fetch (command_hv, "extra", strlen ("extra"), 0);
            if (extra_sv)
              {
                HV *extra_hv = (HV *) SvRV (*extra_sv);
                SV **global_command_number_sv
                   = hv_fetch (extra_hv, "global_command_number",
                               strlen ("global_command_number"), 0);
                if (global_command_number_sv)
                  {
                    size_t global_command_number
                      = (size_t) SvIV (*global_command_number_sv);
                    if (global_command_number > 0
                        && global_command_number - 1 < footnotes->number)
                      {
                        const char *multi_expanded_region = 0;

                        footnote = footnotes->list[global_command_number - 1];

                        if (items > 7 && SvOK(ST(7)))
                          multi_expanded_region = SvPVutf8_nolen (ST(7));

                        html_register_footnote (self, footnote, footid, docid,
                                   number_in_doc, footnote_location_filename,
                                                      multi_expanded_region);
                      }
                  }
              }
          }
        if (!footnote)
          fprintf (stderr, "BUG: footnote not found\n");

SV *
get_pending_footnotes (SV *converter_in)
      PREINIT:
        CONVERTER *self;
        AV *pending_footnotes_av;
      CODE:
        self = get_sv_converter (converter_in,
                                 "get_pending_footnotes");
        pending_footnotes_av = newAV ();
        HTML_CONVERTER_STATE *self_html = self ? self->html_converter : NULL;

        if (self_html && self_html->pending_footnotes.number)
          {
            HTML_PENDING_FOOTNOTE_STACK *stack
             = &self_html->pending_footnotes;

            build_pending_footnotes (pending_footnotes_av,
                                     stack);

            html_clear_pending_footnotes (stack);
          }
        RETVAL = newRV_noinc ((SV *) pending_footnotes_av);
   OUTPUT:
        RETVAL

void
register_pending_formatted_inline_content (SV *converter_in, category, ...)
        const char *category = SvPVutf8_nolen($arg);
      PROTOTYPE: $$$
      PREINIT:
        CONVERTER *self;
        const char *inline_content = 0;
     CODE:
        self = get_sv_converter (converter_in,
                      "register_pending_formatted_inline_content");
        if (self)
          {
            if (items > 2 && SvOK(ST(2)))
              inline_content = SvPVutf8_nolen (ST(2));

            html_register_pending_formatted_inline_content (self,
                                                category, inline_content);
          }

SV *
cancel_pending_formatted_inline_content (SV *converter_in, category)
        const char *category = SvPVutf8_nolen($arg);
      PREINIT:
        CONVERTER *self;
        char *inline_content = 0;
     CODE:
        self = get_sv_converter (converter_in,
                         "cancel_pending_formatted_inline_content");
        if (self)
          {
            inline_content
             = html_cancel_pending_formatted_inline_content (self, category);
          }
        if (inline_content)
          {
            RETVAL = newSVpv_utf8 (inline_content, 0);
            non_perl_free (inline_content);
          }
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

SV *
get_pending_formatted_inline_content (SV *converter_in)
      PREINIT:
        CONVERTER *self;
        char *inline_content = 0;
     CODE:
        self = get_sv_converter (converter_in,
                                 "get_pending_formatted_inline_content");
        if (self)
          {
            inline_content = html_get_pending_formatted_inline_content (self);
          }
        if (inline_content)
          {
            RETVAL = newSVpv_utf8 (inline_content, 0);
            non_perl_free (inline_content);
          }
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

void
associate_pending_formatted_inline_content (SV *converter_in, SV *element_sv, inline_content)
        const char *inline_content = SvPVutf8_nolen($arg);
      PREINIT:
        CONVERTER *self;
      CODE:
        self = get_sv_converter (converter_in,
                      "associate_pending_formatted_inline_content");
        if (self)
          {
            html_associate_pending_formatted_inline_content (self,
                                 0, SvRV (element_sv), inline_content);
          }

SV *
get_associated_formatted_inline_content (SV *converter_in, SV *element_sv)
      PREINIT:
        CONVERTER *self;
      CODE:
        self = get_sv_converter (converter_in,
                      "get_associated_formatted_inline_content");
        if (self)
          {
            char *inline_content
             = html_get_associated_formatted_inline_content (self,
                                                  0, SvRV (element_sv));
            RETVAL = newSVpv_utf8 (inline_content, 0);
            non_perl_free (inline_content);
          }
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

int
command_is_in_referred_command_stack (SV *converter_in, SV *element_sv)
      PREINIT:
        CONVERTER *self;
        int found = 0;
     CODE:
        self = get_sv_converter (converter_in,
                              "command_is_in_referred_command_stack");
        if (self)
          {
            const HV *element_hv = (HV *) SvRV (element_sv);
            found = command_is_in_referred_command_stack (
                     &self->html_converter->referred_command_stack, 0,
                     (const void *)element_hv);
          }
        RETVAL = found;
    OUTPUT:
        RETVAL

int
_check_htmlxref_already_warned (SV *converter_in, manual_name, SV *source_info_sv)
        const char *manual_name = SvPVutf8_nolen($arg);
      PREINIT:
        CONVERTER *self;
        SOURCE_INFO *source_info = 0;
     CODE:
        self = get_sv_converter (converter_in,
                                 "_check_htmlxref_already_warned");
        if (SvOK (source_info_sv))
          source_info = get_source_info (source_info_sv);

        RETVAL = html_check_htmlxref_already_warned (self, manual_name,
                                                     source_info);
        if (source_info)
          {
            non_perl_free (source_info->macro);
            non_perl_free (source_info->file_name);
            non_perl_free (source_info);
          }
    OUTPUT:
        RETVAL



# currently not used, convert_tree is not called on trees registered in XS
SV *
unused_convert_tree (SV *converter_in, SV *tree_in, explanation)
        const char *explanation = SvPVbyte_nolen($arg);
  PROTOTYPE: $$;$
  PREINIT:
        CONVERTER *self = 0;
        DOCUMENT *document = 0;
        SV *result_sv = 0;
     CODE:
        self = get_sv_converter (converter_in, 0);
        if (self)
          {
            document = get_sv_tree_document (tree_in, 0);
            if (document)
              {
                TEXT result = html_convert_tree_explanation (self,
                                            document->tree, explanation);
                result_sv = newSVpv_utf8 (result.text, result.end);
                non_perl_free (result.text);
              }
          }
        if (result_sv)
          RETVAL = result_sv;
        else
          RETVAL = newSV (0);
    OUTPUT:
        RETVAL

