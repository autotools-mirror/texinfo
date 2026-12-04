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

/* This file is in main and not in parsetexi because get_perl_info.c depends
   on it and also because it is used in the SWIG interface */

#include <config.h>
#include <stdlib.h>
#include <string.h>

/* fatal */
#include "base_utils.h"
/* clear_string_list wipe_values ... */
#include "utils.h"
#include "parser_conf.h"

/* Configuration values.  This global variable is used in the parser
   code. */
PARSER_CONF *global_parser_conf;

/* registered parser configurations */
static PARSER_CONF **parser_conf_list;
static size_t parser_conf_number;
static size_t parser_conf_space;

/* NOTE the registered parser configurations are never unallocated.
   The conf memory use is not important.

   The parser configuration is never registered nor reused when parsing
   is called from the C main program.

   When called from XS, there is no parser configuration allocated through
   a Parser setup from gdt (with accept_internalvalue set being used as
   an indication that the parser is setup from gdt, as seen in Perl code).
   Therefore, there is only one conf allocated per parsed file in the main
   Perl program, which means a very low need of memory for the confs.
   In the *.t tests there is one registered conf per test, but it is not
   an issue as it is for tests.

   When called from the SWIG interface, there is a parser configuration
   added when creating the parser, which should be removed when the parser
   is destroyed by the caller.  Still no parser configuration registered
   nor reused with gdt.
 */

/* called from XS and from the SWIG interface */
PARSER_CONF *
retrieve_parser_conf (size_t parser_conf_descriptor)
{
  if (parser_conf_descriptor <= parser_conf_number
      && parser_conf_list[parser_conf_descriptor -1] != 0)
    return parser_conf_list[parser_conf_descriptor -1];
  return 0;
}

/* called from XS and from the SWIG interface */
PARSER_CONF *
register_conf (void)
{
  size_t parser_conf_index;
  size_t i;
  int slot_found = 0;

  PARSER_CONF *parser_conf = (PARSER_CONF *) malloc (sizeof (PARSER_CONF));
  for (i = 0; i < parser_conf_number; i++)
    {
      if (parser_conf_list[i] == 0)
        {
          slot_found = 1;
          parser_conf_index = i;
          break;
        }
    }
  if (!slot_found)
    {
      if (parser_conf_number == parser_conf_space)
        {
          parser_conf_list = realloc (parser_conf_list,
                         (parser_conf_space += 5) * sizeof (PARSER_CONF *));
          if (!parser_conf_list)
            fatal ("realloc failed");
        }
      parser_conf_index = parser_conf_number;
      parser_conf_number++;
    }
  parser_conf_list[parser_conf_index] = parser_conf;

  memcpy (parser_conf, global_parser_conf, sizeof (PARSER_CONF));
  global_parser_conf = parser_conf;
  global_parser_conf->descriptor = parser_conf_index + 1;

  /*
  fprintf (stderr, "Register parser_conf: %zu\n", parser_conf->descriptor);
   */

  return parser_conf;
}

void
clear_parser_conf (PARSER_CONF *parser_conf)
{
  wipe_values (&parser_conf->values);
  clear_string_list (&parser_conf->include_directories);
  free (parser_conf->documentlanguage);
  free (parser_conf->input_file_name_encoding);
  free (parser_conf->locale_encoding);
  free (parser_conf->command_line_encoding);
}

static void
free_parser_conf (PARSER_CONF *parser_conf)
{
  clear_parser_conf (parser_conf);
  free_string_list (&parser_conf->include_directories);
  free (parser_conf->values.list);
}

/* called from the SWIG interface */
void
unregister_parser_conf_descriptor (size_t parser_conf_descriptor)
{
  PARSER_CONF *parser_conf = retrieve_parser_conf (parser_conf_descriptor);
  if (parser_conf)
    {
      free_parser_conf (parser_conf);
      /* if global_parser_conf was not reset, it would be accessed while still
         pointing to released memory after parser_conf is free'd. */
      if (parser_conf == global_parser_conf)
        global_parser_conf = 0;
      free (parser_conf);
      parser_conf_list[parser_conf_descriptor -1] = 0;
    }
}

/* called from XS and from the SWIG interface */
void
apply_conf (PARSER_CONF *parser_conf)
{
   /* the lists will be overwritten, so they need to be freed, not
       only cleared */
  if (global_parser_conf && !global_parser_conf->descriptor)
    free_parser_conf (global_parser_conf);
  global_parser_conf = parser_conf;
}
