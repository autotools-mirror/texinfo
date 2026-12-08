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

#include <config.h>
#include <string.h>
#include <stdlib.h>
#include <stdio.h>

#include "tree_types.h"
/* for new_list */
#include "tree.h"
/* for fatal */
#include "base_utils.h"
/* for directions_length */
#include "utils.h"
#include "debug.h"
#include "extra.h"

KEY_PAIR *
get_associated_info_key (ASSOCIATED_INFO *a, enum ai_key_name key)
{
  size_t i;
  for (i = 0; i < a->info_number; i++)
    {
      if (a->info[i].key == key)
        {
          destroy_key_pair_value (&a->info[i]);
          break;
        }
    }
  if (i == a->info_number)
    {
      if (a->info_number == a->info_space)
        {
          a->info = realloc (a->info,
                              (a->info_space += 5) * sizeof (KEY_PAIR));
          if (!a->info)
            fatal ("realloc failed");
        }
      a->info_number++;

      a->info[i].key = key;
    }

  return &a->info[i];
}

static int
check_key_type_or_abort (enum ai_key_name key, enum extra_type type,
                         const char *error_string)
{
  enum extra_type k_type = associated_info_table[key].type;

  if (k_type != type)
    {
      char *msg;
      xasprintf (&msg, "Bad type for %s: %s: %d", error_string,
                associated_info_table[key].name, k_type);
      fatal (msg);
      free (msg);
      return 0;
    }
  else
    return 1;
}

void
add_extra_string_list (ELEMENT *e, enum ai_key_name key, STRING_LIST *value)
{
  if (!value) return;

  if (check_key_type_or_abort (key, extra_string_list, "add_extra_string_list"))
    {
      KEY_PAIR *k = get_associated_info_key (&e->e.c->extra_info, key);
      k->k.string_list = value;
    }
}

void
add_extra_integer_list (ELEMENT *e, enum ai_key_name key, INTEGER_LIST *value)
{
  if (!value) return;

  if (check_key_type_or_abort (key, extra_integer_list, "add_extra_integer_list"))
    {
      KEY_PAIR *k = get_associated_info_key (&e->e.c->extra_info, key);
      k->k.integer_list = value;
    }
}

void
add_extra_index_entry (ELEMENT *e, enum ai_key_name key,
                       INDEX_ENTRY_LOCATION *value)
{
  if (!value) return;

  if (check_key_type_or_abort (key, extra_index_entry, "add_extra_index_entry"))
    {
      KEY_PAIR *k = get_associated_info_key (&e->e.c->extra_info, key);
      k->k.index_entry = value;
    }
}

void
add_extra_string (ELEMENT *e, enum ai_key_name key, char *value)
{
  if (check_key_type_or_abort (key, extra_string, "add_extra_string"))
    {
      KEY_PAIR *k = get_associated_info_key (&e->e.c->extra_info, key);
      k->k.string = value;
    }
}

void
add_extra_string_dup (ELEMENT *e, enum ai_key_name key, const char *value)
{
  if (check_key_type_or_abort (key, extra_string, "add_extra_string"))
    {
      KEY_PAIR *k = get_associated_info_key (&e->e.c->extra_info, key);
      k->k.string = strdup (value);
    }
}

void
add_extra_integer (ELEMENT *e, enum ai_key_name key, int value)
{
  if (check_key_type_or_abort (key, extra_integer, "add_extra_integer"))
    {
      KEY_PAIR *k = get_associated_info_key (&e->e.c->extra_info, key);
      k->k.integer = value;
    }
}

static KEY_PAIR *
lookup_associated_info (const ASSOCIATED_INFO *a, enum ai_key_name key)
{
  size_t i;
  for (i = 0; i < a->info_number; i++)
    {
      if (a->info[i].key == key)
        return &a->info[i];
    }
  return 0;
}

KEY_PAIR *
lookup_extra (const ELEMENT *e, enum ai_key_name key)
{
  return lookup_associated_info (&e->e.c->extra_info, key);
}

char *
lookup_extra_string (const ELEMENT *e, enum ai_key_name key)
{
  if (check_key_type_or_abort (key, extra_string, "lookup_extra_string"))
    {
      const KEY_PAIR *k = lookup_extra (e, key);
      if (k)
        return k->k.string;
    }
  return 0;
}

/* *ret is negative if not found or not an integer */
int
lookup_extra_integer (const ELEMENT *e, enum ai_key_name key, int *ret)
{
  if (check_key_type_or_abort (key, extra_integer, "lookup_extra_integer"))
    {
      const KEY_PAIR *k = lookup_extra (e, key);
      if (!k)
        {
          *ret = -1;
          return 0;
        }
      *ret = 0;
      return k->k.integer;
    }
  else
    *ret = -2;

  return 0;
}

const STRING_LIST *
lookup_extra_string_list (const ELEMENT *e, enum ai_key_name key)
{
  if (check_key_type_or_abort (key, extra_string_list,
                               "lookup_extra_string_list"))
    {
      const KEY_PAIR *k = lookup_extra (e, key);
      if (k)
        return k->k.string_list;
    }
  return 0;
}

const INTEGER_LIST *
lookup_extra_integer_list (const ELEMENT *e, enum ai_key_name key)
{
  if (check_key_type_or_abort (key, extra_integer_list,
                               "lookup_extra_integer_list"))
    {
      const KEY_PAIR *k = lookup_extra (e, key);
      if (k)
        return k->k.integer_list;
    }
  return 0;
}

const INDEX_ENTRY_LOCATION *
lookup_extra_index_entry (const ELEMENT *e, enum ai_key_name key)
{
  if (check_key_type_or_abort (key, extra_index_entry,
                               "lookup_extra_index_entry"))
    {
      const KEY_PAIR *k = lookup_extra (e, key);
      if (k)
        return k->k.index_entry;
    }
  return 0;
}

