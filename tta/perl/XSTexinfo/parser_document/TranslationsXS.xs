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

/* ALTIMP perl/Texinfo/TranslationsNonXS.pm */

/* Avoid namespace conflicts. */
#define context perl_context

#define PERL_NO_GET_CONTEXT
#include "EXTERN.h"
#include "perl.h"
#include "XSUB.h"

#undef context

#include "text.h"
#include "base_types.h"
/*
#include "xs_utils.h"
 */
#include "translations.h"
/* for newSVpv_utf8 */
#include "build_perl_info.h"
/* for get_lang_translation_sv */
#include "get_perl_info.h"

 /* See the NOTE in build_perl_info.c on use of functions related to
    memory allocation */

MODULE = Texinfo::Translations	PACKAGE = Texinfo::Translations

PROTOTYPES: ENABLE

void
_XS_setup_output_strings (localesdir, SV *strings_textdomain_sv=0)
       char *localesdir = (char *)SvPVbyte_nolen($arg);
    PREINIT:
       const char *strings_textdomain = "texinfo_document";
      CODE:
       if (strings_textdomain_sv && SvOK (strings_textdomain_sv))
         strings_textdomain = SvPVutf8_nolen (strings_textdomain_sv);
       setup_output_strings_translations (localesdir,
                                          strings_textdomain);

# not used because the tree is in Perl only and the tree is associated to
# the string in the array reference returned here, but the array reference
# is recreated here for each call, therefore the tree is not reused.
SV *
unused_cache_translate_string (string, SV *lang_translations, SV *translation_context_sv=0, SV *debug_level_sv=0)
      const char *string = (char *)SvPVutf8_nolen($arg);
    PREINIT:
        int debug_level = 0;
        TEXT result;
        AV *av;
     CODE:
        text_init (&result);
        if (debug_level_sv && SvOK (debug_level_sv))
          debug_level = SvIV (debug_level_sv);
        if (SvOK (lang_translations))
          {
            const char *translated_context_string = 0;
            const LANG_TRANSLATION *lang_translation
              = get_lang_translation_sv (lang_translations);

            if (lang_translation)
              {
                const TRANSLATION_TREE *translation_cache_result;

                if (translation_context_sv
                    && SvOK (translation_context_sv))
                  translated_context_string
                    = SvPVutf8_nolen (translation_context_sv);
                translation_cache_result
                   = cache_translate_string (string, lang_translation,
                                             translated_context_string,
                                             debug_level);
                result = translation_cache_result->translation;
              }
          }
        else
          { /* not truly useful, but we want to call for similar debug
               messages */
            cache_translate_string (string, 0, 0, debug_level);
          }
        av = newAV ();
        if (result.text)
          av_push (av, newSVpv_utf8 (result.text, result.end));
        else
          av_push (av, newSV (0));
        RETVAL = newRV_noinc ((SV *) av);
    OUTPUT:
         RETVAL

