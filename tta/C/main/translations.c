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

/* In sync with Texinfo::Translations */

#include <config.h>

#include <string.h>
#include <stdio.h>
#include <stdlib.h>
#include <locale.h>
#include <errno.h>
#include <stddef.h>
#include <stdint.h>
/* for ssize_t */
#include <sys/types.h>
#include <sys/stat.h>

#ifdef ENABLE_NLS
#include <libintl.h>
#endif
/* also to have a definition of gettext in case ENABLE_NLS is not set */
#include "gettext.h"

#include "bcp47.h"

#include "text.h"
#include "command_ids.h"
#include "tree_types.h"
#include "document_types.h"
/* for CONVERTER_CACHE_TRANSLATE */
#include "converter_types.h"
#include "types_data.h"
#include "tree.h"
#include "extra.h"
#include "hashmap.h"
/* for fatal called from def_list_fns */
#include "base_utils.h"
/* read_flag_len */
#include "utils.h"
#include "errors.h"
#include "manipulate_tree.h"
#include "api_to_perl.h"
#include "debug.h"
#include "document.h"
#include "set_parser_conf.h"
#include "parser_api.h"
#include "call_perl_function.h"
/* for debugging */
#include "convert_to_texinfo.h"
#include "list_macros.h"
#include "translations.h"

#define _(String) gettext (String)

static char *working_locale = 0;
static char *locale_command = 0;

static int no_local_found_error_output = 0;

static const char *strings_textdomain = "texinfo_document";

static int use_external_translate_string;

/* Used to cache untranslated strings tree when there is no language
   set at all */
static LANG_TRANSLATION_TREE_LIST unknown_lang_translations;

/* This function should always be called and therefore can also be
   used more generally for initialization.

   USE_EXTERNAL_TRANSLATE_STRING_IN:
    -1: never call external (Perl) translate string
    0: default, use USE_LIBINTL_PERL_IN_XS value
    1: always call external (Perl) translate string

 This function is only called with USE_EXTERNAL_TRANSLATE_STRING_IN set to 0.
 */
void
set_output_strings_translate_method (int use_external_translate_string_in)
{
  if (use_external_translate_string_in != 0)
    use_external_translate_string = use_external_translate_string_in;
  else
    {
#ifndef USE_LIBINTL_PERL_IN_XS
      use_external_translate_string = 0;
#else
      use_external_translate_string = 1;
#endif
    }

  /* initialization */
  unknown_lang_translations.hash = new_c_hashmap (TXI_CONVERT_STRINGS_NR);
}

/* Need to be called only if output strings translation gettext call
   is done in C */
void
setup_output_strings_translations (const char *localesdir,
                                   const char *strings_textdomain_in)
{
  const char *textdomain_directory;
  if (strings_textdomain_in)
    strings_textdomain = strings_textdomain_in;

#ifdef ENABLE_NLS
  textdomain_directory = bindtextdomain (strings_textdomain, localesdir);

  if (!textdomain_directory)
    {
      fprintf (stderr, "bindtextdomain: error setting %s to `%s': %s\n",
               strings_textdomain, localesdir, strerror (errno));
    }
#endif
}

/* ALTIMP texi2any.pl and load_txi_modules.pl */
/* initialization of the library for output strings translations for
   parsing and conversion (generic), to be called once.

   Only called from C, from XS determination of locales_dir
   is done in Perl and passed through _XS_setup_output_strings XS.
 */
void
general_output_strings_setup (void)
{
  char *locales_dir;

  /* code in texinfo.pl */
  if (txi_paths_info.texinfo_uninstalled)
    {
      struct stat finfo;
      int not_found = 1;

      if (txi_paths_info.p.uninstalled.t2a_builddir)
        {
          xasprintf (&locales_dir, "%s/LocaleData",
                     txi_paths_info.p.uninstalled.t2a_builddir);

          if (stat (locales_dir, &finfo) == 0 && S_ISDIR (finfo.st_mode))
            {
              not_found = 0;
              setup_output_strings_translations (locales_dir, 0);
            }
          free (locales_dir);
        }

      if (not_found)
        fprintf (stderr, "Locales dir for document strings not found\n");
    }
  else if (txi_paths_info.p.installed.converter_datadir)
    {
      xasprintf (&locales_dir, "%s/locale",
                 txi_paths_info.p.installed.converter_datadir);
      setup_output_strings_translations (locales_dir, 0);
      free (locales_dir);
    }
}

/* return non-zero if locale is "C", "C.UTF-8" (or similar) or "POSIX" */
static int
locale_name_check (const char *line)
{
  return strcmp (line, "C") == 0
           || strncmp (line, "C.", 2) == 0
           || strcmp (line, "POSIX") == 0;
}

/* We use POSIX locale names only and not Windows locale names as
   Gnulib should map them */
void
switch_messages_locale (void)
{
  char *locale = 0;
  int setenv_status = 1;

  if (working_locale)
    {
      /* Note that running "setlocale (LC_MESSAGES, working_locale)" directly
         may not work depending on platform and/or gettext version.
         Similarly, setting LANG instead of LC_ALL may not work.
       */
      setenv_status = setenv ("LC_ALL", working_locale, 1);
      locale = setlocale (LC_MESSAGES, "");
    }
  if (!locale || setenv_status)
    {
      setenv_status = setenv ("LC_ALL", "en_US.UTF-8", 1);
      locale = setlocale (LC_MESSAGES, "");
    }
  if (!locale || setenv_status)
    {
      setenv_status = setenv ("LC_ALL", "en_US", 1);
      locale = setlocale (LC_MESSAGES, "");
    }
#ifndef _WIN32
  if ((!locale || setenv_status) && !locale_command)
    {
      FILE *p;
    /* we ignore the errors as we have a more general warning message below
       and we are not really interested by locale errors */
      locale_command = "locale -a 2>/dev/null";

      p = popen (locale_command, "r");
      if (p)
        {
          size_t n = 0;

          while (1)
            {
              char *line = 0;
              ssize_t ret = getline (&line, &n, p);
              if (ret == (ssize_t) -1)
                {
                  free (line);
                  pclose (p);
                  break;
                }
              line[ret - 1] = '\0';   /* Remove trailing newline. */
              if (locale_name_check (line))
                {
                  free (line);
                  continue;
                }
              setenv_status = setenv ("LC_ALL", line, 1);
              locale = setlocale (LC_MESSAGES, "");
              if (locale && !setenv_status)
                {
                  free (line);
                  pclose (p);
                  break;
                }
            }
        }
    }
#else
  /* fr locale may be present in general on Windows */
  if (!locale || setenv_status)
    {
      setenv_status = setenv ("LC_ALL", "fr_FR.UTF-8", 1);
      locale = setlocale (LC_MESSAGES, "");
    }
  if (!locale || setenv_status)
    {
      setenv_status = setenv ("LC_ALL", "fr_FR", 1);
      locale = setlocale (LC_MESSAGES, "");
    }
#endif
  if (locale)
    {
  /* check that the locale set is not "C"/"POSIX" as we want to set
     to other locales for LANGUAGE.  The locale returned by setlocale
     can be these one of these locales even if the locale passed
     in argument is not */
      if (!locale_name_check (locale))
        {
          free (working_locale);
          working_locale = strdup (locale);
        }
      else if (!working_locale)
        {
          /* There is no access to converter/document/... so the warning
             is unconditionally output here and now.  This may be
             annoying if the user cannot fix the issue, but let's wait for
             actual cases */
          fprintf (stderr, "%s\n",
 _("Cannot switch to a locale compatible with document strings translations"));
          free (working_locale);
          working_locale = strdup (locale);
        }
    }
  else
    {
      if (!no_local_found_error_output)
        {
          fprintf (stderr, "%s\n",
 _("Cannot find a locale compatible with document strings translations"));
          no_local_found_error_output = 1;
        }
    }
}

/* STRING in input must never be NULL */
TEXT
translate_string (const char *string, const char *language_env,
                  const char *translation_context)
{
  char *saved_LANGUAGE;
  char *saved_LANG;
  char *saved_LC_ALL;
  char *saved_LC_MESSAGES;

  TEXT translated_string;
  text_init (&translated_string);

  if (!language_env || !strlen (language_env))
    {
      text_append (&translated_string, string);
      return translated_string;
    }

#ifndef ENABLE_NLS
  if (use_external_translate_string < 0)
    {
      text_append (&translated_string, string);
      return translated_string;
    }
  else
    {
      TEXT ext_translated_string = call_translations_translate_string (string,
                                        language_env, translation_context);
      if (!ext_translated_string.text)
        {
          text_append (&translated_string, string);
          return translated_string;
        }
      else
        return ext_translated_string;
    }
#else
  if (use_external_translate_string > 0)
    {
      TEXT ext_translated_string = call_translations_translate_string (string,
                                        language_env, translation_context);
      if (ext_translated_string.text)
        return ext_translated_string;
    }

  /* with the following code valgrind reports issues in perl memory */

  /* if a code calls setlocale and accesses global locale while perl
     uses per thread locale, the result is unpredictable.  So we switch to
     global locales as we use setlocale */
  call_switch_to_global_locale ();

  /*
  We need to set LC_MESSAGES to a valid locale other than "C" or "POSIX"
  for translation via LANGUAGE to work.  (The locale is "C" if the
  tests are being run.)
  LC_MESSAGES was reported not to exist for Perl on MS-Windows, however
  the locale-h gnulib module should define it (and also define setlocale).
   */

  /* In
   https://www.gnu.org/software/gettext/manual/html_node/The-LANGUAGE-variable.html
    Note: The variable LANGUAGE is ignored if the locale is set to ‘C’. In
    other words, you have to first enable localization, by setting LANG (or
    LC_ALL) to a value other than ‘C’, before you can use a language priority
    list through the LANGUAGE variable.

   We set LANG and then LC_MESSAGES to a valid locale in
   switch_messages_locale to have LANGUAGE work in that case. */

  saved_LANG = getenv ("LANG");
  if (saved_LANG)
    saved_LANG = strdup (saved_LANG);

  saved_LC_ALL = getenv ("LC_ALL");
  if (saved_LC_ALL)
    saved_LC_ALL = strdup (saved_LC_ALL);

  saved_LC_MESSAGES = setlocale (LC_MESSAGES, NULL);

  if (saved_LC_MESSAGES)
    saved_LC_MESSAGES = strdup (saved_LC_MESSAGES);

  switch_messages_locale ();

  saved_LANGUAGE = getenv ("LANGUAGE");

  if (saved_LANGUAGE)
    {
      saved_LANGUAGE = strdup (saved_LANGUAGE);
    }

  textdomain (strings_textdomain);
  bind_textdomain_codeset (strings_textdomain, "utf-8");


  /* May need to call SetEnvironmentVariable in the _UCRT case
     as mentioned here:
    https://www.gnu.org/software/gettext/FAQ.html#windows_setenv
     However, the setenv Gnulib module seems to do that already */
  if (setenv ("LANGUAGE", language_env, 1) != 0)
    {
      fprintf (stderr,
              "translate_string: setenv `%s' error for string `%s': %s\n",
              language_env, string, strerror (errno));
    }

  /* pgettext only works with string litterals, so use pgettext_expr */
  if (translation_context)
    {
      const char *translated_str = pgettext_expr (translation_context, string);
      text_append (&translated_string, translated_str);
    }
  else
    {
      const char *translated_str = gettext (string);
      text_append (&translated_string, translated_str);
    }

  /*
  fprintf (stderr, "TRANSLATED(%s): '%s' (%s) '%s'\n", language_env,
                    string, translation_context, translated_string.text);
  */

  if (saved_LANGUAGE)
    {
      setenv ("LANGUAGE", saved_LANGUAGE, 1);
      free (saved_LANGUAGE);
    }
  else
    unsetenv ("LANGUAGE");

  if (saved_LANG)
    {
      setenv ("LANG", saved_LANG, 1);
      free (saved_LANG);
    }
  else
    unsetenv ("LANG");

  if (saved_LC_ALL)
    {
      setenv ("LC_ALL", saved_LC_ALL, 1);
      free (saved_LC_ALL);
    }
  else
    unsetenv ("LC_ALL");

  if (saved_LC_MESSAGES)
    {
      setlocale (LC_MESSAGES, saved_LC_MESSAGES);
      free (saved_LC_MESSAGES);
    }
  else
    setlocale (LC_MESSAGES, "");

  call_sync_locale ();

  return translated_string;
#endif
}

static char *
lang_info_bcp47_locale (const DOCUMENT_LANG_INFO *lang_info)
{
  TEXT bcp47_text;

  text_init (&bcp47_text);

  if (!lang_info->lang)
    {
      text_append (&bcp47_text, "");
      return bcp47_text.text;
    }

  text_append (&bcp47_text, lang_info->lang);

  if (lang_info->script)
    {
      text_append_n (&bcp47_text, "-", 1);
      text_append (&bcp47_text, lang_info->script);
    }
  if (lang_info->region)
    {
      text_append_n (&bcp47_text, "-", 1);
      text_append (&bcp47_text, lang_info->region);
    }
  if (lang_info->variants.number > 0)
    {
      char *variants = join_string_list (&lang_info->variants, "-");
      text_append_n (&bcp47_text, "-", 1);
      text_append (&bcp47_text, variants);
      free (variants);
    }
  return bcp47_text.text;
}

static void
destroy_document_lang_info (DOCUMENT_LANG_INFO *lang_info)
{
  free (lang_info->lang);
  free (lang_info->region);
  free (lang_info->script);
  free_string_list (&lang_info->variants);
  free (lang_info->bcp47_locale);
  free (lang_info);
}

static void
init_lang_translation (LANG_TRANSLATION *lang_translation)
{
  char xpg_locale[BCP47_MAX];
  DOCUMENT_LANG_INFO *lang_info = lang_translation->info;

  /* taken from gnulib tests, not sure why this value */
  memset (xpg_locale, 0x77, BCP47_MAX);

  bcp47_to_xpg (xpg_locale, lang_info->bcp47_locale, 0);
  if (lang_info->lang && strcmp (xpg_locale, lang_info->lang))
    {
  /* NOTE gettext should already try the main language if it follows the
     optional logic proposed in POSIX gettext description.  We nevertheless
     add the main language if the gettext implementation does not or does
     not get the main language. */

      xasprintf (&lang_translation->language_env, "%s:%s", xpg_locale,
                                         lang_info->lang);
    }
  else
    lang_translation->language_env = strdup (xpg_locale);

  lang_translation->translations = 0;
}

static DOCUMENT_LANG_INFO *
new_lang_info_copy (const DOCUMENT_LANG_INFO *lang_info)
{
  DOCUMENT_LANG_INFO *info
    = (DOCUMENT_LANG_INFO *) malloc (sizeof (DOCUMENT_LANG_INFO));
  memset (info, 0, sizeof (DOCUMENT_LANG_INFO));
  if (lang_info->lang)
    info->lang = strdup (lang_info->lang);
  if (lang_info->region)
    info->region = strdup (lang_info->region);
  if (lang_info->script)
    info->script = strdup (lang_info->script);
  copy_strings (&info->variants, &lang_info->variants);

  info->bcp47_locale = strdup (lang_info->bcp47_locale);

  return info;
}

static void
free_lang_translation_tree_list (LANG_TRANSLATION_TREE_LIST *translations)
{
  size_t i;

  clear_c_hashmap (translations->hash);
  free (translations->hash);
  for (i = 0; i < translations->number; i++)
    {
      TRANSLATION_TREE *translation_tree = translations->list[i];
      free (translation_tree->translated);
      free (translation_tree->translation.text);
      if (translation_tree->tree)
        destroy_element_and_children (translation_tree->tree);
      free (translation_tree);
    }
  free (translations->list);
}

static void
free_lang_translation (LANG_TRANSLATION *lang_translation)
{
  destroy_document_lang_info (lang_translation->info);
  free (lang_translation->language_env);
  if (lang_translation->translations)
    {
      free_lang_translation_tree_list (lang_translation->translations);
      free (lang_translation->translations);
    }
}

void
free_translation_cache (LANG_TRANSLATION **translation_cache)
{
  if (translation_cache)
    {
      size_t i;

      for (i = 0; translation_cache[i]; i++)
        {
          free_lang_translation (translation_cache[i]);
          free (translation_cache[i]);
        }
      free (translation_cache);
    }
}

static LANG_TRANSLATION *
find_lang_translation (LANG_TRANSLATION * const *lang_translations,
                       const char *bcp47_locale,
                       size_t *out_index)
{
  size_t i = 0;

  if (lang_translations)
    {
      for (i = 0; lang_translations[i]; i++)
        {
          if (!strcmp (lang_translations[i]->info->bcp47_locale,
                       bcp47_locale))
            return lang_translations[i];
        }
    }

  *out_index = i;
  return 0;
}

LANG_TRANSLATION **converters_translation_cache;

static const LANG_TRANSLATION *
store_new_lang_translation (LANG_TRANSLATION *** lang_translations_ptr,
                            size_t idx, size_t cache_size,
                            LANG_TRANSLATION *lang_translation)
{
  LANG_TRANSLATION **lang_translations;

  *lang_translations_ptr = (LANG_TRANSLATION **)
    realloc (*lang_translations_ptr,
             (idx+2) * sizeof (LANG_TRANSLATION *));

  lang_translations = *lang_translations_ptr;

  lang_translations[idx+1] = 0;
  lang_translations[idx] = lang_translation;

  lang_translations[idx]->translations = (LANG_TRANSLATION_TREE_LIST *)
     malloc (sizeof(LANG_TRANSLATION_TREE_LIST));
  memset (lang_translations[idx]->translations, 0,
           sizeof (LANG_TRANSLATION_TREE_LIST));

  lang_translations[idx]->translations->hash = new_c_hashmap (cache_size);

  return lang_translations[idx];
}

/* transfer info */
const LANG_TRANSLATION *
set_lang_info_translation (LANG_TRANSLATION ***lang_translations_ptr,
                           DOCUMENT_LANG_INFO *lang_info,
                           size_t cache_size)
{
  size_t i;
  LANG_TRANSLATION *result;
  const LANG_TRANSLATION *found_lang_translation;

  lang_info->bcp47_locale = lang_info_bcp47_locale (lang_info);

  found_lang_translation = find_lang_translation (*lang_translations_ptr,
                                            lang_info->bcp47_locale, &i);

  if (found_lang_translation)
    {
      destroy_document_lang_info (lang_info);
      return found_lang_translation;
    }

  result = (LANG_TRANSLATION *) malloc (sizeof (LANG_TRANSLATION));
  result->info = lang_info;
  init_lang_translation (result);

  return store_new_lang_translation (lang_translations_ptr, i, cache_size,
                                     result);
}

/* setup lang translation based on extra information associated to
   ELEMENT setup by the Parser, which only happens for elements with
   strings in english set by the Parser (definition category alias
   for example).
 */
const LANG_TRANSLATION *
new_element_language_translation (LANG_TRANSLATION ***lang_translations_ptr,
                                  const ELEMENT *element,
                                  size_t cache_size)
{
  const char *documentlanguage
    = lookup_extra_string (element, AI_key_documentlanguage);
  char *lang;
  int lang_is_valid;
  int region_is_valid;
  char *region_code;
  DOCUMENT_LANG_INFO *lang_info;
  const char *documentscript;
  const STRING_LIST *language_variants;

  if (!documentlanguage)
    return NULL;

  lang = analyze_documentlanguage_argument (documentlanguage,
                                          &region_code,
                                          &lang_is_valid, &region_is_valid);
  if (!lang)
    return NULL;

  lang_info = (DOCUMENT_LANG_INFO *) malloc (sizeof (DOCUMENT_LANG_INFO));
  memset (lang_info, 0, sizeof (DOCUMENT_LANG_INFO));

  lang_info->lang = lang;
  if (region_code)
    lang_info->region = region_code;

  documentscript = lookup_extra_string (element, AI_key_documentscript);
  language_variants
    = lookup_extra_string_list (element, AI_key_documentlanguagevariant);

  if (documentscript)
    {
      int script_is_valid;
      const char *script = analyze_documentscript_argument (documentscript,
                                                         &script_is_valid);
      if (script && strcmp (script, ""))
        lang_info->script = strdup (script);
    }

  if (language_variants)
    copy_strings (&lang_info->variants, language_variants);

  return set_lang_info_translation (lang_translations_ptr, lang_info,
                                    cache_size);
}

/* if the lang translation is not found, copy the LANG_INFO to setup
   a new lang translation.  This is not used in general, only from
   HTML to setup translation info for user-defined customization function
   based on the current lang translation lang info.
 */
const LANG_TRANSLATION *
set_lang_info_copy_translation (LANG_TRANSLATION ***lang_translations_ptr,
                                const DOCUMENT_LANG_INFO *lang_info,
                                size_t cache_size)
{
  size_t i;
  LANG_TRANSLATION *result;
  const LANG_TRANSLATION *found_lang_translation
    = find_lang_translation (*lang_translations_ptr,
                             lang_info->bcp47_locale, &i);

  if (found_lang_translation)
    return found_lang_translation;

  result = (LANG_TRANSLATION *) malloc (sizeof (LANG_TRANSLATION));

  result->info = new_lang_info_copy (lang_info);

  init_lang_translation (result);

  return store_new_lang_translation (lang_translations_ptr, i, cache_size,
                                     result);
}

const LANG_TRANSLATION *
set_translations_documentlanguage (LANG_TRANSLATION ***lang_translations,
                                   const char *documentlanguage,
                                   const LANG_TRANSLATION *current_lang_translations,
                                   size_t cache_size)
{
  const LANG_TRANSLATION *lang_translation;
  char *region_code;
  int lang_is_valid, region_is_valid;
  DOCUMENT_LANG_INFO *lang_info;

  char *lang = analyze_documentlanguage_argument (documentlanguage,
                                          &region_code,
                                          &lang_is_valid, &region_is_valid);

  if (!lang)
    return current_lang_translations;

  lang_info = (DOCUMENT_LANG_INFO *) malloc (sizeof (DOCUMENT_LANG_INFO));
  memset (lang_info, 0, sizeof (DOCUMENT_LANG_INFO));

  lang_info->lang = lang;
  if (region_code)
    lang_info->region = region_code;

  lang_translation
    = set_lang_info_translation (lang_translations, lang_info,
                                 cache_size);

  return lang_translation;
}

const LANG_TRANSLATION *
set_translations_documentscript (LANG_TRANSLATION ***lang_translations,
                                 const char *documentscript,
                                 const LANG_TRANSLATION *current_lang_translations,
                                 size_t cache_size)
{
  const LANG_TRANSLATION *lang_translation;
  int script_is_valid;
  DOCUMENT_LANG_INFO *lang_info;

  const char *script = analyze_documentscript_argument (documentscript,
                                                        &script_is_valid);

  if (!script)
    return current_lang_translations;

  lang_info = (DOCUMENT_LANG_INFO *) malloc (sizeof (DOCUMENT_LANG_INFO));
  memset (lang_info, 0, sizeof (DOCUMENT_LANG_INFO));

  if (current_lang_translations)
    {
      const DOCUMENT_LANG_INFO *current_lang_info
        = current_lang_translations->info;

      if (current_lang_info->lang)
        lang_info->lang = strdup (current_lang_info->lang);
      if (current_lang_info->region)
        lang_info->region = strdup (current_lang_info->region);
      copy_strings (&lang_info->variants, &current_lang_info->variants);
    }

  if (strcmp (script, ""))
    lang_info->script = strdup (script);

  lang_translation
    = set_lang_info_translation (lang_translations, lang_info,
                                 cache_size);

  return lang_translation;
}

const LANG_TRANSLATION *
set_translations_documentlanguagevariant (LANG_TRANSLATION ***lang_translations,
                                 const STRING_LIST *documentlanguagevariant,
                                 const LANG_TRANSLATION *current_lang_translations,
                                 size_t cache_size)
{
  const LANG_TRANSLATION *lang_translation;
  DOCUMENT_LANG_INFO *lang_info;

  if (!documentlanguagevariant)
    return current_lang_translations;

  lang_info = (DOCUMENT_LANG_INFO *) malloc (sizeof (DOCUMENT_LANG_INFO));
  memset (lang_info, 0, sizeof (DOCUMENT_LANG_INFO));

  if (current_lang_translations)
    {
      const DOCUMENT_LANG_INFO *current_lang_info
        = current_lang_translations->info;

      if (current_lang_info->lang)
        lang_info->lang = strdup (current_lang_info->lang);
      if (current_lang_info->region)
        lang_info->region = strdup (current_lang_info->region);
      if (current_lang_info->script)
        lang_info->script = strdup (current_lang_info->script);
    }

  copy_strings (&lang_info->variants, documentlanguagevariant);

  lang_translation
    = set_lang_info_translation (lang_translations, lang_info,
                                 cache_size);

  return lang_translation;
}

/* Returns a lang translation corresponding to the state at the
   end of the preamble.
   PREAMBLE_LANG should hold the succession of values and
   command names related to language set in the preamble, usually
   taken from document global information.
   SET_DOCUMENTLANGUAGE and SET_DOCUMENTSCRIPT are supposed to
   to be values set from the command-line or similar.
 */
const LANG_TRANSLATION *
set_preamble_language_commands (PREAMBLE_LANG_CMD_LIST *preamble_lang,
                                LANG_TRANSLATION ***lang_translations,
                                const char *set_documentlanguage,
                                const char *set_documentscript,
                                size_t cache_size)
{
  const LANG_TRANSLATION *cur_lang_trans = NULL;

  if (set_documentlanguage)
    cur_lang_trans = set_translations_documentlanguage (lang_translations,
                          set_documentlanguage, cur_lang_trans, cache_size);
  if (set_documentscript)
    cur_lang_trans = set_translations_documentscript (lang_translations,
                          set_documentscript, cur_lang_trans, cache_size);

  if (preamble_lang && preamble_lang->number > 0)
    {
      size_t i;
      for (i = 0; i < preamble_lang->number; i++)
        {
          const PREAMBLE_LANG_CMD *preamble_lang_cmd = &preamble_lang->list[i];

          if (preamble_lang_cmd->cmd == CM_documentlanguagevariant)
            {
              cur_lang_trans
                = set_translations_documentlanguagevariant (lang_translations,
                           preamble_lang_cmd->plc.lang_variants,
                           cur_lang_trans, cache_size);
            }
          else if (preamble_lang_cmd->cmd == CM_documentlanguage)
            {
              cur_lang_trans
                = set_translations_documentlanguage (lang_translations,
                             preamble_lang_cmd->plc.lang_string,
                             cur_lang_trans, cache_size);
            }
          else
            {
              cur_lang_trans
                      = set_translations_documentscript (lang_translations,
                             preamble_lang_cmd->plc.lang_string,
                             cur_lang_trans, cache_size);
            }
        }
    }

  return cur_lang_trans;
}

/* Returns a lang_transtation set to the pre-conversion statues.
   Typically used to reset current lang translation after
   having set to end of preamble with set_preamble_language_commands.
   SET_DOCUMENTLANGUAGE and SET_DOCUMENTSCRIPT are supposed to
   to be values set from the command-line or similar.
 */
const LANG_TRANSLATION *
reset_lang_translation_from_customization (
                                LANG_TRANSLATION ***lang_translations,
                                const char *set_documentlanguage,
                                const char *set_documentscript,
                                size_t cache_size)
{
  const LANG_TRANSLATION *cur_lang_trans
    = set_translations_documentlanguage (lang_translations,
                                         set_documentlanguage,
                                         NULL, cache_size);

  cur_lang_trans = set_translations_documentscript (lang_translations,
                                         set_documentscript,
                                         cur_lang_trans, cache_size);

  return cur_lang_trans;
}

static TRANSLATION_TREE *
new_translation_tree (const char *translated)
{
  TRANSLATION_TREE *result = (TRANSLATION_TREE *) malloc
                                 (sizeof (TRANSLATION_TREE));
  memset (result, 0, sizeof (TRANSLATION_TREE));
  result->translated = strdup (translated);
  return result;
}

TRANSLATION_TREE *
add_translation_tree (LANG_TRANSLATION_TREE_LIST *translations,
                      const char *translated)
{
  uintptr_t translation_nr;
  TRANSLATION_TREE *result;

  if (translations->number >= translations->space)
    {
      translations->list = (TRANSLATION_TREE **)
        realloc (translations->list,
                 (translations->space += 5) * sizeof (TRANSLATION_TREE *));
    }
  result = new_translation_tree (translated);
  translations->list[translations->number] = result;

  translations->number++;
  translation_nr = translations->number;
  c_hashmap_register (translations->hash, translated, (void *)translation_nr);

  return result;
}

TRANSLATION_TREE *
cache_translate_string (const char *string,
                        const LANG_TRANSLATION *lang_translation,
                        const char *translation_context,
                        int debug_level)
{
  const char *translation_context_str;
  LANG_TRANSLATION_TREE_LIST *translations;
  char *translated_context_string;
  TRANSLATION_TREE *result;
  uintptr_t string_nr;
  int found;

  if (!lang_translation)
    {/* if the language is unknown, unknown_lang_translations translations
        tree list is used and the context is not useful */
      string_nr = (uintptr_t) c_hashmap_value (unknown_lang_translations.hash,
                                               string, &found);
      if (found)
        {
          if (debug_level >= 2)
            fprintf (stderr, "C|CacheT [] hit '%s-%s'\n",
                     string, translation_context ? translation_context : "");
          return unknown_lang_translations.list[string_nr -1];
        }

      if (debug_level >= 2)
        fprintf (stderr, "C|CacheT [] new '%s-%s'\n", string,
              translation_context ? translation_context : "");

      return add_translation_tree (&unknown_lang_translations, string);
    }

  translations = lang_translation->translations;

  if (translation_context)
    translation_context_str = translation_context;
  else
    translation_context_str = "";

  xasprintf (&translated_context_string, "%s-%s",
             string, translation_context_str);

  string_nr = (uintptr_t) c_hashmap_value (translations->hash,
                                           translated_context_string, &found);
  if (found)
    {
      result = translations->list[string_nr -1];
      if (debug_level >= 2)
        fprintf (stderr, "C|CacheT [%s] hit '%s' '%s'\n",
                 lang_translation->info->bcp47_locale,
                 translated_context_string, result->translation.text);
      free (translated_context_string);
      return result;
    }

  result = add_translation_tree (translations, translated_context_string);

  if (strcmp (lang_translation->language_env, ""))
    {
      TEXT translated_string
        = translate_string (string, lang_translation->language_env,
                            translation_context);
      result->translation = translated_string;
      if (debug_level >= 2)
        fprintf (stderr, "C|CacheT [%s] new '%s' '%s'\n",
                 lang_translation->info->bcp47_locale,
                 translated_context_string, translated_string.text);
    }
  else if (debug_level >= 2)
    fprintf (stderr, "C|CacheT [%s] new '%s' ''\n",
                 lang_translation->info->bcp47_locale,
                 translated_context_string);


  free (translated_context_string);

  return result;
}

TEXT
replace_substrings (const TEXT string,
                    const NAMED_STRING_ELEMENT_LIST *replaced_substrings)
{
  TEXT substituted;

  if (!replaced_substrings)
    {
      TEXT result;
      text_init (&result);
      text_append_n (&result, string.text, string.end);
      return result;
    }

  text_init (&substituted);
  text_append (&substituted, "");

  const char *p = string.text;
  while (*p)
    {
      const char *q = strchr (p, '{');
      if (q)
        {
          int found = 0;
          size_t flag_len;

          if (q - p)
            text_append_n (&substituted, p, q - p);

          p = q;
          /* past { */
          q++;
          flag_len = read_flag_len (q);
          if (flag_len)
            {
              if (*(q + flag_len) == '}')
                {
                  size_t i;
                  char *flag = strndup (q, flag_len);

                  /* past } */
                  q += flag_len +1;
                  for (i = 0; i < replaced_substrings->number; i++)
                    {
                      if (!strcmp (replaced_substrings->list[i].name,
                                   flag))
                        {
                          text_append (&substituted,
                                     replaced_substrings->list[i].string);
                          found = 1;
                          break;
                        }
                    }
                  free (flag);
                }
            }
          if (!found)
            text_append_n (&substituted, p, q - p);
          p = q;
        }
      else
        {
          text_append (&substituted, p);
          break;
        }
    }
  return substituted;
}

ELEMENT *
substitute_substrings_in_tree (ELEMENT *tree,
                        const NAMED_STRING_ELEMENT_LIST *replaced_substrings);

static void
substitute_element_array (ELEMENT_LIST *list,
                          const NAMED_STRING_ELEMENT_LIST *replaced_substrings)
{
  size_t idx = 0;

  for (; idx < list->number; idx++)
    {
      ELEMENT *e = list->list[idx];
      if (! (type_data[e->type].flags & TF_text))
        {
          if (e->e.c->cmd == CM_txiinternalvalue)
            {
              const char *name = e->e.c->contents.list[0]->e.c->contents.list[0]
                                                            ->e.text->text;
              size_t i;
              for (i = 0; i < replaced_substrings->number; i++)
                {
                  if (!strcmp (name, replaced_substrings->list[i].name))
                    {
                      list->list[idx] = replaced_substrings->list[i].element;
                      destroy_element_and_children (e);
                      break;
                    }
                }
            }
          else
            substitute_substrings_in_tree (e, replaced_substrings);
        }
    }
}

ELEMENT *
substitute_substrings_in_tree (ELEMENT *tree,
                   const NAMED_STRING_ELEMENT_LIST *replaced_substrings)
{
  if (tree->e.c->contents.number > 0)
    substitute_element_array (&tree->e.c->contents, replaced_substrings);

  return tree;
}

DOCUMENT *
replace_convert_substrings (const TEXT *translated_string,
                            NAMED_STRING_ELEMENT_LIST *replaced_substrings,
                            int debug_level)
{
  size_t i;
  size_t errors_count;
  TEXT texinfo_line;
  int parser_debug_level = 0;
  DOCUMENT *document;

  if (replaced_substrings)
    {
    /* setup the strings to be replaced using the input replaced_substrings
       structure, which should only contain elements */
      for (i = 0; i < replaced_substrings->number; i++)
        {
          TEXT text;
          text_init (&text);
          text_append (&text, "@txiinternalvalue{");
          text_append (&text, replaced_substrings->list[i].name);
          text_append (&text, "}");
          replaced_substrings->list[i].string = strdup (text.text);
          free (text.text);
        }

      texinfo_line = replace_substrings (*translated_string,
                                         replaced_substrings);

      for (i = 0; i < replaced_substrings->number; i++)
        free (replaced_substrings->list[i].string);
    }

  /* set parser debug level to one less than debug_level */
  if (debug_level > 0)
    parser_debug_level = debug_level - 1;

  /* same as creating a new parser in Perl */
  reset_parser (parser_debug_level);

  parser_conf_set_DEBUG (parser_debug_level);

  /*
   accept @txiinternalvalue as a valid Texinfo command, used to mark
   location in tree of substituted brace enclosed strings.
   */
  parser_conf_set_accept_internalvalue (1);
  parser_conf_set_NO_INDEX (1);
  parser_conf_set_NO_USER_COMMANDS (1);

  /* show debug messages if debug > 1 to avoid seeing spurious
     differences between C and Perl debugging output, as C and
     Perl do not share translation caches, therefore when translations happen
     both in C and in Perl there will be more translations than when
     translation happen only in C or only in Perl */
  if (replaced_substrings)
    {
      if (debug_level > 1)
        fprintf (stderr, "C|IN TR PARSER subst '%s'\n", texinfo_line.text);
      document = parse_string (texinfo_line.text, 1);
    }
  else
    {
      if (debug_level > 1)
        fprintf (stderr, "C|IN TR PARSER '%s'\n", translated_string->text);
      document = parse_string (translated_string->text, 1);
    }

  errors_count = count_errors (&document->parser_error_messages);
  if (errors_count > 0)
    {
      ERROR_MESSAGE_LIST *error_messages = &document->parser_error_messages;
      fprintf (stderr, "translation %zu error(s)\n", errors_count);
      fprintf (stderr, "translated string: %s\n", translated_string->text);
      if (replaced_substrings)
        fprintf (stderr, "Texinfo code: %s\n", texinfo_line.text);
      fprintf (stderr, "Error messages: \n");
      for (i = 0; i < error_messages->number; i++)
        fprintf (stderr, "%s", error_messages->list[i].error_line);
    }
  wipe_document_parser_errors (document);

  if (replaced_substrings)
    free (texinfo_line.text);

  return document;
}

/* Return a tree translated by gdt.  The document associated to the tree is
   removed and the small strings associated to the tree are merged with
   DOCUMENT small strings.  It is possible to pass 0 for the DOCUMENT
   if one knows that there won't be small strings (the general case) */
ELEMENT *
gdt_tree (const char *string, DOCUMENT *document,
          const LANG_TRANSLATION *lang_translation,
          NAMED_STRING_ELEMENT_LIST *replaced_substrings,
          const char *translation_context, int debug_level,
          CONVERTER_CACHE_TRANSLATE *translation_function)
{
  TRANSLATION_TREE *translated_string_tree;
  ELEMENT *result_tree;

  if (translation_function)
    translated_string_tree
      = translation_function->cache_translate_string_fn (
             translation_function->converter, string, lang_translation,
                                translation_context);
  else
    translated_string_tree
      = cache_translate_string (string, lang_translation,
                                translation_context, debug_level);

  if (!translated_string_tree->tree)
    {
      DOCUMENT *translation_document;
      const TEXT translated_text = translated_string_tree->translation;
      const TEXT *replaced_text;
      TEXT string_text;

      if (!translated_text.text)
        {
          text_init (&string_text);
          text_append (&string_text, string);
          replaced_text = &string_text;
        }
      else
        replaced_text = &translated_text;

      if (debug_level >= 2)
        fprintf (stderr, "C|TreeT convert '%s'\n", replaced_text->text);

      translation_document
        = replace_convert_substrings (replaced_text, replaced_substrings,
                                      debug_level);
      translated_string_tree->tree
        = unregister_document_merge_with_document (translation_document,
                                                   document);

      /* The following line could be removed, but it could be more efficient
         if the tree is copied many time to avoid setting parents. Parent
         information is not relevant for the @-commands appearing in all
         the existing translated strings.
       */
      tree_remove_parents (translated_string_tree->tree);
      if (!translated_text.text)
        free (string_text.text);
    }
  else if (debug_level >= 2)
    fprintf (stderr, "C|TreeT reuse '%s'\n", string);

  result_tree = copy_element_tree (translated_string_tree->tree, 0);

  /* the caller should have made sure that the
     inserted elements do not appear elsewhere in the tree as
     they will also appear in result_tree after substituting them,
     or that they are removed from result_tree before destroying the tree.
     If result_tree is destroyed, which should be since it will not
     be deallocated otherwise, the inserted elements will be destroyed
     too.
   */
  if (replaced_substrings)
    substitute_substrings_in_tree (result_tree, replaced_substrings);

  if (debug_level > 0)
    {
      char *result_texi = convert_to_texinfo (result_tree);
      const TEXT translated_text = translated_string_tree->translation;
      const char *translated_string;

      if (!translated_text.text)
        translated_string = string;
      else
        translated_string = translated_text.text;

      fprintf (stderr, "C|RESULT GDT: '%s' '%s' '%s'\n", string,
                                     translated_string, result_texi);
      free (result_texi);
    }

  return result_tree;
}

TEXT
gdt_string (const char *string, const LANG_TRANSLATION *lang_translation,
            NAMED_STRING_ELEMENT_LIST *replaced_substrings,
            const char *translation_context, int debug_level,
            CONVERTER_CACHE_TRANSLATE *translation_function)
{
  TRANSLATION_TREE *translated_string_tree;
  TEXT translated_text;
  TEXT string_text;
  TEXT *replaced_text;
  TEXT result;

  if (translation_function)
    translated_string_tree
      = translation_function->cache_translate_string_fn (
             translation_function->converter, string, lang_translation,
                                translation_context);
  else
    translated_string_tree
      = cache_translate_string (string, lang_translation,
                                translation_context, debug_level);

  translated_text = translated_string_tree->translation;

  if (!translated_text.text)
    {
      text_init (&string_text);
      text_append (&string_text, string);
      replaced_text = &string_text;
    }
  else
   replaced_text = &translated_text;

  if (debug_level >= 2)
    fprintf (stderr, "C|StringT '%s'\n", replaced_text->text);

  result = replace_substrings (*replaced_text, replaced_substrings);
  if (!translated_text.text)
    free (string_text.text);
  return result;
}

ELEMENT *
pgdt_tree (const char *translation_context, const char *string,
           DOCUMENT *document, const LANG_TRANSLATION *lang_translation,
           NAMED_STRING_ELEMENT_LIST *replaced_substrings,
           int debug_level)
{
  return gdt_tree (string, document, lang_translation, replaced_substrings,
                   translation_context, debug_level, 0);
}

NAMED_STRING_ELEMENT_LIST *
new_named_string_element_list (void)
{
  NAMED_STRING_ELEMENT_LIST *result
    = malloc (sizeof (NAMED_STRING_ELEMENT_LIST));
  result->number = 0;
  result->space = 0;
  result->list = 0;

  return result;
}

def_list_fns (NAMED_STRING_ELEMENT_LIST, named_string_element,
              NAMED_STRING_ELEMENT, 1)

/* arguments to be freed by the caller, even name as it is a constant
   string in general */
/* STRING is not modified, but cannot be const, as the string
   NAMED_STRING_ELEMENT field is not const because it can be used
   temporarily to store strings for substitution when elements are used
   and not strings.
 */
void
add_string_to_named_string_element_list (NAMED_STRING_ELEMENT_LIST *nsel,
                                         const char *name, char *string)
{
  NAMED_STRING_ELEMENT new_string = { 0 };
  new_string.name = name;
  new_string.string = string;

  add_(named_string_element) (nsel, new_string);
}

/* arguments to be freed by the caller, even name as it is a constant
   string in general */
void
add_element_to_named_string_element_list (NAMED_STRING_ELEMENT_LIST *nsel,
                                          const char *name, ELEMENT *element)
{
  NAMED_STRING_ELEMENT new_element = { 0 };
  new_element.name = name;
  new_element.element = element;

  add_(named_string_element) (nsel, new_element);
}

void
destroy_named_string_element_list (NAMED_STRING_ELEMENT_LIST *nsel)
{
  if (nsel->space > 0)
    free (nsel->list);
  free (nsel);
}

