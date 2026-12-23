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
#include <stddef.h>
#include <string.h>

/* Avoid namespace conflicts. */
#define context perl_context

#define PERL_NO_GET_CONTEXT
#include "EXTERN.h"
#include "perl.h"
#include "XSUB.h"

#undef context

#include "tree_types.h"
#include "converter_types.h"
#include "html_converter_state.h"
/* for command_data */
#include "builtin_commands.h"
/* for HMSF_* */
#include "utils.h"
/* next two could be interesting for debugging */
/*
#include "debug.h"
#include "convert_to_texinfo.h"
 */
/* newSVpv_utf8 element_to_perl_hash */
#include "build_perl_info.h"
/* for html_conversion_context_type_names */
#include "convert_html.h"
#include "build_html_perl_state.h"

 /* See the NOTE in build_perl_info.c on use of functions related to
    memory allocation */

static const char *lang_trans_key = "current_lang_translations";

#define FETCH(key) key##_sv = hv_fetch (converter_hv, #key, strlen (#key), 0);
/* Set the information set/modified by *_translate_names and pass
   current_lang_translations.

   current_lang_translations is not set in translate_names.  However
   translate_names is called after the current_lang_translations
   initialization, and is also called each time current_lang_translations
   changes.  Therefore needing to pass current_lang_translations and
   translated names happens at the same time and can be driven by the
   same indicators (in practice set by translate_names).
 */
static void
build_html_translated_names (HV *converter_hv, CONVERTER *converter)
{
  HTML_CONVERTER_STATE *self_html = converter->html_converter;
  SV **no_arg_commands_formatting_sv;

  dTHX;

  /* setup current_lang_translations, passing lang info */
  if (converter->current_lang_translations)
    {
      SV *translations_cache_sv
        = get_sv ("Texinfo::Translations::converters_translation_cache", 0);
      HV *translations_cache_hv = (HV *)SvRV (translations_cache_sv);
      SV **translations_lang_sv;
      const char *bcp47_locale
        = converter->current_lang_translations->info->bcp47_locale;
      size_t bcp47_locale_len = strlen (bcp47_locale);

      translations_lang_sv = hv_fetch (translations_cache_hv,
                                 bcp47_locale, bcp47_locale_len, 0);

      if (translations_lang_sv)
        {
           hv_store (converter_hv, lang_trans_key, strlen (lang_trans_key),
                     newSVsv (*translations_lang_sv), 0);
        }
      else
        {
          AV *current_lang_translations_av = newAV ();
          HV *lang_info_hv
            = build_lang_info (converter->current_lang_translations->info);
          HV *translations_lang_hv = newHV ();

          av_push (current_lang_translations_av,
                   newRV_noinc ((SV *) lang_info_hv));

          av_push (current_lang_translations_av,
                   newSVpv_byte (
                converter->current_lang_translations->language_env, 0));

          av_push (current_lang_translations_av, 
                   newRV_noinc ((SV *)translations_lang_hv));

          hv_store (translations_cache_hv, bcp47_locale, bcp47_locale_len,
                    newRV_noinc ((SV *) current_lang_translations_av), 0);

          hv_store (converter_hv, lang_trans_key, strlen (lang_trans_key),
                    newRV_inc ((SV *) current_lang_translations_av), 0);
        }
    }

  /* pass all the information for each context for translated commands */
  if (self_html->no_arg_formatted_cmd_translated.number)
    {
      size_t j;
      HV *no_arg_commands_formatting_hv;
      FETCH(no_arg_commands_formatting);
      no_arg_commands_formatting_hv
        = (HV *) SvRV (*no_arg_commands_formatting_sv);
      for (j = 0; j < self_html->no_arg_formatted_cmd_translated.number; j++)
        {
          int k;
          enum command_id cmd
            = self_html->no_arg_formatted_cmd_translated.list[j];
          const char *cmdname = command_data[cmd].cmdname;
          HTML_NO_ARG_COMMAND_FORMATTING *no_arg_cmd_formatting
            = &self_html->html_no_arg_command_conversion[cmd];
          SV **no_arg_command_sv
             = hv_fetch (no_arg_commands_formatting_hv,
                         cmdname, strlen (cmdname), 0);
          HV *no_arg_command_hv = (HV *) SvRV (*no_arg_command_sv);

          for (k = 0; k < NO_ARG_COMMAND_CONTEXT_NR; k++)
            {
              HTML_NO_ARG_COMMAND_CONVERSION *no_arg_cmd_context
                  = &no_arg_cmd_formatting->context_formatting[k];

              const char *context_name = html_conversion_context_type_names[k];
              SV **context_sv = hv_fetch (no_arg_command_hv,
                                 context_name, strlen (context_name), 0);
              HV *context_hv = (HV *) SvRV (*context_sv);

 #define REPLACE_STR(key,variable_hv,variable) \
              if (variable->key) \
                {               \
                  hv_store (variable_hv, #key, strlen (#key), \
                            newSVpv_utf8 (variable->key, 0), 0); \
                }   \
              else if (hv_exists (variable_hv, #key, strlen (#key))) \
                hv_delete (variable_hv, #key, strlen (#key), G_DISCARD);

              REPLACE_STR(text, context_hv, no_arg_cmd_context)
              REPLACE_STR(translated_converted, context_hv, no_arg_cmd_context)
            }

          REPLACE_STR(translated_to_convert, no_arg_command_hv,
                      no_arg_cmd_formatting)

 #undef REPLACE_STR
          if (no_arg_cmd_formatting->translated_tree)
            {
              ELEMENT *translated_tree
               = no_arg_cmd_formatting->translated_tree;
              if (!translated_tree->sv)
                element_to_perl_hash (translated_tree, 1);
              hv_store (no_arg_command_hv, "translated_tree",
                        strlen ("translated_tree"),
                        newSVsv ((SV *) translated_tree->sv), 0);
            }
          else if (hv_exists (no_arg_command_hv, "translated_tree",
                              strlen ("translated_tree")))
            hv_delete (no_arg_command_hv, "translated_tree",
                       strlen ("translated_tree"), G_DISCARD);
        }

      memset (self_html->no_arg_formatted_cmd_translated.list, 0,
              self_html->no_arg_formatted_cmd_translated.number
                   * sizeof (enum command_id));
      self_html->no_arg_formatted_cmd_translated.number = 0;
    }

#undef FETCH

}

void
build_html_formatting_state (CONVERTER *converter)
{
  HTML_CONVERTER_STATE *self_html = converter->html_converter;
  HV *converter_hv;
  unsigned long flags;

  dTHX;

  flags = self_html->modified_state;

  if (!flags)
    return;

  if (self_html->external_references_number <= 0)
    {
      self_html->modified_state = 0;
      return;
    }

  converter_hv = (HV *) SvRV ((SV *) converter->sv);

#define STORE(key, value) hv_store (converter_hv, key, strlen (key), value, 0)

  if (flags & HMSF_current_root)
    {
      if (!self_html->current_root_command)
        STORE("current_root_command", newSV (0));
      else
        STORE("current_root_command",
          newSVsv ((SV *) self_html->current_root_command->sv));
    }

  if (flags & HMSF_current_node)
    {
      if (!self_html->current_node)
        STORE("current_node", newSV (0));
      else
        STORE("current_node",
           newSVsv ((SV *) self_html->current_node->sv));
    }

#undef STORE

  if (flags & HMSF_translations)
    build_html_translated_names (converter_hv, converter);

  self_html->modified_state = 0;
}

