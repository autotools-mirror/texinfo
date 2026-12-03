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

/* abstractions useful to setup interfaces, in practice the SWIG interface
   in util/swig/texinfo.i.  The functions defined here should not be used
   in texi2any.c nor in Perl XS interfaces used in texi2any.  Functions
   directly useful should not be in this file, but, for example in tree.c
   or utils.c.  Therefore, if a function here become used in texi2any it
   should be moved elsewhere.

   All the functions defined here and in swig_* files should have a
   txi_ext_ prefix to avoid clashing with Texinfo C libraries names
   (including future names).
 */

#include <config.h>

#include <stddef.h>
#include <stdlib.h>
#include <string.h>

#include "element_types.h"
#include "types_data.h"
#include "source_mark_types.h"
#include "tree_types.h"
#include "document_types.h"
#include "swig_error_messages_types.h"
#include "text.h"
/* for fatal */
#include "base_utils.h"
#include "tree.h"
#include "extra.h"
/* get_cmd_global_uniq_command lookup_index_entry */
#include "utils.h"
#include "builtin_commands.h"
#include "errors.h"
/* add_source_mark */
#include "manipulate_tree.h"
/* register_label_in_list */
#include "targets.h"
#include "document.h"
#include "convert_to_text.h"
#include "swig_element_data.h"
#include "swig_text_options.h"
#include "swig_interface.h"

#define cm_flag(name) \
int \
txi_ext_element_command_is_##name (ELEMENT *element) \
{ \
  enum command_id cmd; \
 \
  if (type_data[element->type].flags & TF_text) \
    return 0; \
  cmd = element_builtin_data_cmd (element); \
  return command_data[cmd].flags & CF_##name; \
}
  TXI_CM_FLAGS_LIST
#undef cm_flag

#define cm_oflag(name) \
int \
txi_ext_element_command_is_##name (ELEMENT *element) \
{ \
  enum command_id cmd; \
 \
  if (type_data[element->type].flags & TF_text) \
    return 0; \
  cmd = element_builtin_data_cmd (element); \
  return command_data[cmd].other_flags & CF_##name; \
}
  TXI_CM_OTHER_FLAGS_LIST
#undef cm_oflag

static const char *brace_command_data_type_name[] = {
#define tcc_cmd_category(type, cat, uppercat) #type,
   TXI_CMD_CATEGORY_BRACE
#undef tcc_cmd_category
};

static const char *nobrace_command_data_type_name[] = {
#define tcc_cmd_category(type, cat, uppercat) #type,
   TXI_CMD_CATEGORY_NOBRACE
#undef tcc_cmd_category
};

static const char *block_command_data_type_name[] = {
#define tcc_cmd_category(type, cat, uppercat) #type,
   TXI_CMD_CATEGORY_BLOCK
#undef tcc_cmd_category
};

static const char *line_command_data_type_name[] = {
#define tcc_cmd_category(type, cat, uppercat) #type,
   TXI_CMD_CATEGORY_LINE
#undef tcc_cmd_category
};

#define ty_flag(name)  \
int \
txi_ext_element_type_is_##name (ELEMENT *element) \
{ \
  return type_data[element->type].flags & TF_##name; \
}
  TXI_TY_FLAGS_LIST
#undef ty_flag


const char *
txi_ext_element_command_data_name (const ELEMENT *element)
{
  if (type_data[element->type].flags & TF_text)
    return 0;
  enum command_id cmd = element_builtin_data_cmd (element);
  if (cmd)
    {
      int cmd_data_type = command_data[cmd].data;
      if (command_data[cmd].flags & CF_brace)
        return brace_command_data_type_name[cmd_data_type];
      else if (command_data[cmd].flags & CF_line)
        return line_command_data_type_name[cmd_data_type];
      else if (command_data[cmd].flags & CF_nobrace)
        return nobrace_command_data_type_name[cmd_data_type];
      else if (command_data[cmd].flags & CF_block)
        return block_command_data_type_name[cmd_data_type];
    }

  return 0;
}

const char *
txi_ext_element_type (const ELEMENT *element)
{
  return type_data[element->type].name;
}

const char *
txi_ext_element_text (const ELEMENT *element)
{
  if (type_data[element->type].flags & TF_text)
    return element->e.text->text;

  return 0;
}

const char *
txi_ext_element_cmdname (const ELEMENT *element)
{
  if (!(type_data[element->type].flags & TF_text))
    return element_command_name (element);

  return 0;
}

ELEMENT *
txi_ext_element_list_element_by_index (ELEMENT_LIST *element_list,
                                       int index)
{
  if (!element_list || element_list->number == 0)
    return 0;

  if (index < 0)
    index = (int) element_list->number + index;

  if (index < 0 || (size_t) index >= element_list->number)
    return 0;

  return element_list->list[index];
}

int
txi_ext_element_list_elements_number (ELEMENT_LIST *element_list)
{
  return element_list->number;
}

const ELEMENT *
txi_ext_const_element_list_element_by_index (CONST_ELEMENT_LIST *element_list,
                                     int index)
{
  if (!element_list || element_list->number == 0)
    return 0;

  if (index < 0)
    index = (int) element_list->number + index;

  if (index < 0 || (size_t) index >= element_list->number)
    return 0;

  return element_list->list[index];
}

int
txi_ext_const_element_list_elements_number (CONST_ELEMENT_LIST *element_list)
{
  return element_list->number;
}

char *
txi_ext_string_list_string_by_index (STRING_LIST *string_list, int index)
{
  if (!string_list || string_list->number == 0)
    return 0;

  if (index < 0)
    index = (int) string_list->number + index;

  if (index < 0 || (size_t) index >= string_list->number)
    return 0;

  return string_list->list[index];
}

int
txi_ext_string_list_strings_number (STRING_LIST *string_list)
{
  return string_list->number;
}

int
txi_ext_integer_list_integer_by_index (INTEGER_LIST *integer_list, int index)
{
  if (!integer_list || integer_list->number == 0)
    return 0;

  if (index < 0)
    index = (int) integer_list->number + index;

  if (index < 0 || (size_t) index >= integer_list->number)
    return 0;

  return integer_list->list[index];
}

int
txi_ext_integer_list_integers_number (INTEGER_LIST *integer_list)
{
  return integer_list->number;
}

int
txi_ext_element_children_number (const ELEMENT *element)
{
  if (type_data[element->type].flags & TF_text)
    return 0;

  return element->e.c->contents.number;
}

ELEMENT *
txi_ext_element_get_child (const ELEMENT *element, int index)
{
  if (type_data[element->type].flags & TF_text)
    return 0;

  return txi_ext_element_list_element_by_index (&element->e.c->contents,
                                                index);
}

int
txi_ext_element_source_marks_number (const ELEMENT *element)
{
  if (element->source_mark_list)
    return element->source_mark_list->number;

  return 0;
}

const SOURCE_MARK *
txi_ext_element_get_source_mark (const ELEMENT *element, int index)
{
  SOURCE_MARK_LIST *source_mark_list = element->source_mark_list;

  if (source_mark_list && source_mark_list->number == 0)
    return 0;

  if (index < 0)
    index = (int) source_mark_list->number - index;

  if (index < 0 || (size_t) index >= source_mark_list->number)
    return 0;

  return source_mark_list->list[index];
}

ELEMENT *
txi_ext_element_parent (const ELEMENT *element)
{
  if (type_data[element->type].flags & TF_text)
    return 0;

  return element->e.c->parent;
}

const SOURCE_INFO *
txi_ext_element_source_info (const ELEMENT *element)
{
  if (type_data[element->type].flags & TF_text)
    return 0;

  return &element->e.c->source_info;
}

/* same as in parsetexi/source_marks.c */
static const char *source_marks_names[SM_type_expanded_conditional_command +1] =
{
    0,
  #define sm_type(name) #name,
    SM_TYPES_LIST
  #undef sm_type
};

const char *
txi_ext_source_mark_get_type (const SOURCE_MARK *source_mark)
{
  return source_marks_names[source_mark->type];
}

/* should remain in sync with enum source_mark_status source_mark_types.h */
static const char *source_mark_status_names[] = {"none", "start", "end"};

const char *
txi_ext_source_mark_get_status (const SOURCE_MARK *source_mark)
{
  return source_mark_status_names[source_mark->status];
}

int
txi_ext_element_attribute_integer (const ELEMENT *element,
                                   const char *attribute,
                                   int *ret)
{
  enum ai_key_name key = find_associated_info_key (attribute);

  if (key)
    {
      enum extra_type k_type = associated_info_table[key].type;

      switch (k_type)
        {
        case extra_integer:
          {
          const KEY_PAIR *k = lookup_extra (element, key);
          if (k)
            {
              *ret = 0;
              return k->k.integer;
            }
          break;
          }
        case extra_flag:
          {
          if (element->flags & associated_info_table[key].data)
            {
              *ret = 0;
              return 1;
            }
          break;
          }
        default:
          break;
        }
    }
  *ret = -1;
  return 0;
}

const char *
txi_ext_element_attribute_string (const ELEMENT *element,
                                  const char *attribute)
{
  enum ai_key_name key = find_associated_info_key (attribute);

  if (key)
    {
      enum extra_type k_type = associated_info_table[key].type;

      switch (k_type)
        {
      case extra_string:
          {
          const KEY_PAIR *k = lookup_extra (element, key);
          if (k)
            return k->k.string;
          break;
          }
        default:
          break;
        }
    }

  return 0;
}

ELEMENT *
txi_ext_element_attribute_element (const ELEMENT *element,
                                   const char *attribute)
{
  enum ai_key_name key = find_associated_info_key (attribute);

  if (key)
    {
      enum extra_type k_type = associated_info_table[key].type;

      switch (k_type)
        {
        case extra_element_oot:
        case extra_container:
          {
          const KEY_PAIR *k = lookup_extra (element, key);
          if (k)
            return k->k.element;
          break;
          }
        default:
          break;
        }
    }

  return 0;
}

const STRING_LIST *
txi_ext_element_attribute_string_list (const ELEMENT *element,
                                       const char *attribute)
{
  enum ai_key_name key = find_associated_info_key (attribute);

  if (key)
    {
      enum extra_type k_type = associated_info_table[key].type;
      if (k_type == extra_string_list)
        {
          return lookup_extra_string_list (element, key);
        }
    }
  return 0;
}

const INTEGER_LIST *
txi_ext_element_attribute_integer_list (const ELEMENT *element,
                                       const char *attribute)
{
  enum ai_key_name key = find_associated_info_key (attribute);

  if (key)
    {
      enum extra_type k_type = associated_info_table[key].type;
      if (k_type == extra_integer_list)
        {
          return lookup_extra_integer_list (element, key);
        }
    }
  return 0;
}

const INDEX_ENTRY *
txi_ext_element_index_entry (DOCUMENT *document, ELEMENT *element)
{
  const INDEX_ENTRY_LOCATION *index_entry_info
           = lookup_extra_index_entry (element,
                                       AI_key_index_entry);

  if (index_entry_info)
    {
      const INDEX_ENTRY *result = 0;
      INDEX_ENTRY_AND_INDEX *idx_info
          = lookup_index_entry (index_entry_info,
                                &document->indices_info);
      if (idx_info->index_entry)
        result = idx_info->index_entry;

      free (idx_info);

      return result;
    }
  return 0;
}

#define store_flag(flag) \
  if (element->flags & EF_##flag) \
    add_string (result, #flag); \

STRING_LIST *
txi_ext_enumerate_element_attributes (const ELEMENT *element)
{
  STRING_LIST *result = new_string_list ();
  if (type_data[element->type].flags & TF_text)
    {
      store_flag (inserted);
      return result;
    }

  const ASSOCIATED_INFO *a = &element->e.c->extra_info;

  if (a->info_number > 0)
    {
      size_t i;

      for (i = 0; i < a->info_number; i++)
        {
          const KEY_PAIR *k = &a->info[i];
          enum ai_key_name key = k->key;
          enum extra_type k_type = associated_info_table[key].type;
          const char *key_name;

          if (k_type == extra_none)
            continue;

          key_name = associated_info_table[key].name;
          add_string (result, key_name);
        }
    }

  /* node */
  store_flag(isindex)
  store_flag(added)
  /* node, anchor, float */
  store_flag(is_target)
  /* def_line for block/line for @def*x */
  store_flag(omit_def_name_space)
  /* @def*x */
  store_flag(not_after_command)
  /* @*table */
  store_flag(command_as_argument_kbd_code)
  store_flag(invalid_syntax)
  /* kbd */
  store_flag(code)
  /* ET_paragraph */
  store_flag(indent)
  /* ET_paragraph */
  store_flag(noindent)
  /* ET_def_category */
  store_flag(inserted)

  return result;
}

#undef add_flag_key

const INDEX *
txi_ext_index_entry_index_info (DOCUMENT *document, INDEX_ENTRY *index_entry)
{
  const char *entry_index_name = index_entry->index_name;
  return indices_info_index_by_name (&document->indices_info,
                                     entry_index_name);
}

/* new document */

void
txi_ext_document_add_default_indices (DOCUMENT *document)
{
  /* same data in parsetexi/indices.c init_index_commands */
  static const struct DEFAULT_INDEX_CODE {char *name; int in_code;}
   *p, default_indices[] = {
    {"cp", 0},
    {"fn", 1},
    {"vr", 1},
    {"ky", 1},
    {"pg", 1},
    {"tp", 1},
    {0, 0},
  };

  for (p = default_indices; p->name; p++)
    document_add_index (document, p->name, p->in_code);
}

void
txi_ext_document_set_merged_index (DOCUMENT *document,
                        const char *from_index, const char *to_index)
{
  INDEX *from_idx = indices_info_index_by_name (&document->indices_info,
                                                from_index);

  if (!from_idx)
    from_idx = document_add_index (document, from_index, 0);

  INDEX *to_idx = indices_info_index_by_name (&document->indices_info,
                                              to_index);

  if (!to_idx)
    to_idx = document_add_index (document, to_index, 0);

  from_idx->merged_in = to_idx;
}

void
txi_ext_document_set_index_in_code (DOCUMENT *document,
                         const char *index_name, int in_code)
{
  INDEX *idx = indices_info_index_by_name (&document->indices_info,
                                           index_name);

  if (!idx)
    idx = document_add_index (document, index_name, 0);

  idx->in_code = in_code;
}

void
txi_ext_document_register_target_label (DOCUMENT *document,
                                        ELEMENT *target_element)
{
  const char *normalized
    = lookup_extra_string (target_element, AI_key_identifier);

  if (normalized)
    register_label_in_list (&document->labels_list, target_element,
                            normalized);
}

void
txi_ext_document_add_global_multi_command (DOCUMENT *document,
                                           ELEMENT *element)
{
  enum command_id cmd = element_builtin_data_cmd (element);
  ELEMENT_LIST *element_list = 0;
  GLOBAL_COMMANDS *global_commands_ref = &document->global_commands;

  if (!(command_data[cmd].flags & CF_global))
    return;

  switch (cmd)
    {
#define GLOBAL_CASE(cmx) \
     case CM_##cmx: \
       element_list = &global_commands_ref->cmx; \
       break;

     case CM_footnote:
       element_list = &global_commands_ref->footnotes;
       break;

     case CM_float:
       element_list = &global_commands_ref->floats;
       break;

#include "global_multi_commands_case.c"

#undef GLOBAL_CASE
     default:
       return;
    }
  add_(element) (element_list, element);
  // NOTE we could check/reset AI_key_global_command_number here
}

void
txi_ext_document_set_global_uniq_command (DOCUMENT *document,
                                           ELEMENT *element)
{
  enum command_id cmd = element_builtin_data_cmd (element);
  GLOBAL_COMMANDS *global_commands_ref = &document->global_commands;

  if (!(command_data[cmd].flags & CF_global_unique))
    return;

  switch (cmd)
    {
#define GLOBAL_UNIQUE_CASE(cmd) \
     case CM_##cmd: \
       global_commands_ref->cmd = element; \
       break;

#include "global_unique_commands_case.c"

#undef GLOBAL_UNIQUE_CASE
     default:
       return ;
    }
}

char *
txi_ext_working_encoding (const char *input_encoding_name)
{
  /* do similar normalization as in parser */
  int possible_encoding = 0;
  const char *input_encoding;
  char *normalized_text = normalize_encoding_name (input_encoding_name,
                                                   &possible_encoding);
  input_encoding = map_encoding_name (normalized_text);
  if (input_encoding)
    {
      free (normalized_text);
      normalized_text = strdup (input_encoding);
    }

  /* check that the encoding is handled by iconv */
  const ENCODING_CONVERSION *conversion
   = get_encoding_conversion (normalized_text, &input_conversions);
  if (conversion)
    return normalized_text;
  else
    {
      free (normalized_text);
      return 0;
    }
}

void
txi_ext_document_set_global_information (DOCUMENT *document,
            const char *input_file_name, const char *input_directory,
            const char *input_encoding_name,
            const STRING_LIST *included_files)
{
  free (document->global_info.input_file_name);
  if (input_file_name)
    document->global_info.input_file_name = strdup (input_file_name);
  else
    document->global_info.input_file_name = 0;
  free (document->global_info.input_directory);
  if (input_directory)
    document->global_info.input_directory = strdup (input_directory);
  else
    document->global_info.input_directory = 0;
  if (input_encoding_name)
    {
      char *working_encoding = txi_ext_working_encoding (input_encoding_name);
      if (working_encoding)
        {
          free (document->global_info.input_encoding_name);
          document->global_info.input_encoding_name = working_encoding;
        }
    }
  if (included_files)
    {
      clear_string_list (&document->global_info.included_files);
      copy_strings (&document->global_info.included_files, included_files);
    }
}

/* New element and element modification */

ELEMENT *
txi_ext_store_new_element (DOCUMENT *document, const char *type_name,
                           const char *command_name)
{
  ELEMENT *e = new_element_from_names (type_name, command_name);

  if (e)
    add_to_element_list (&document->additional_elements, e);

  return e;
}

void
txi_ext_element_reset_text (ELEMENT *element)
{
  if (type_data[element->type].flags & TF_text)
    {
      text_reset (element->e.text);
      text_append (element->e.text, "");
    }
}

void
txi_ext_element_append_text (ELEMENT *element, const char *text)
{
  if (type_data[element->type].flags & TF_text)
    text_append (element->e.text, text);
}

SOURCE_INFO *
txi_ext_new_source_info (const char *file_name, const char *macro,
                         DOCUMENT *document)
{
  SOURCE_INFO *source_info = (SOURCE_INFO *) malloc (sizeof (SOURCE_INFO));
  memset (source_info, 0, sizeof (SOURCE_INFO));
  if (file_name)
    source_info->file_name = add_string (document->small_strings, file_name);
  if (macro)
    source_info->macro = add_string (document->small_strings, macro);
  return source_info;
}

void
txi_ext_element_add_source_mark (ELEMENT *element,
     const char *type, const char *status, int position, int counter,
     const char *line, ELEMENT *source_mark_element)
{
  int i;
  enum source_mark_type sm_type = SM_type_none;

  for (i = 1; i < SM_type_expanded_conditional_command +1; i++)
    {
      if (!strcmp (type, source_marks_names[i]))
        {
          sm_type = i;
          break;
        }
    }
  if (sm_type != SM_type_none)
    {
      SOURCE_MARK *source_mark = new_source_mark (sm_type);
      source_mark->counter = counter;
      source_mark->position = position;
      for (i = 0; i < SM_status_end +1; i++)
        {
          if (!strcmp (status, source_mark_status_names[i]))
            {
              source_mark->status = i;
              break;
            }
        }
      if (source_mark_element)
        source_mark->element = source_mark_element;
      if (line)
        source_mark->line = strdup (line);
      add_source_mark (source_mark, element);
    }
}

int
txi_ext_set_element_attribute_integer (ELEMENT *element,
                               const char *attribute, int value)
{
  enum ai_key_name key = find_associated_info_key (attribute);

  if (key)
    {
      enum extra_type k_type = associated_info_table[key].type;

      switch (k_type)
        {
        case extra_integer:
          {
          add_extra_integer (element, key, value);
          return 1;
          break;
          }
        case extra_flag:
          {
          if (value == 1)
            element->flags |= associated_info_table[key].data;
          else if (value == 0)
            element->flags &= ~associated_info_table[key].data;
          return 1;
          break;
          }
        default:
          break;
        }
    }
  return 0;
}

int
txi_ext_set_element_attribute_string (ELEMENT *element, const char *attribute,
                                      const char *value)
{
  enum ai_key_name key = find_associated_info_key (attribute);

  if (key)
    {
      enum extra_type k_type = associated_info_table[key].type;

      switch (k_type)
        {
      case extra_string:
          {
          add_extra_string_dup (element, key, value);
          return 1;
          break;
          }
        default:
          break;
        }
    }

  return 0;
}

int
txi_ext_set_element_attribute_element (ELEMENT *element, const char *attribute,
                                       ELEMENT *value)
{
  enum ai_key_name key = find_associated_info_key (attribute);

  if (key)
    {
      enum extra_type k_type = associated_info_table[key].type;

      switch (k_type)
        {
        case extra_element_oot:
          {
          add_extra_element_oot (element, key, value);
          return 1;
          break;
          }
        case extra_container:
          {
          add_extra_container (element, key, value);
          return 1;
          break;
          }
        default:
          break;
        }
    }

  return 0;
}

int
txi_ext_set_element_attribute_integer_list (ELEMENT *element,
                      const char *attribute, INTEGER_LIST *value)
{
  enum ai_key_name key = find_associated_info_key (attribute);

  if (key)
    {
      enum extra_type k_type = associated_info_table[key].type;
      if (k_type == extra_integer_list)
        {
          add_extra_integer_list (element, key, value);
          return 1;
        }
    }
  return 0;
}

int
txi_ext_set_element_attribute_string_list (ELEMENT *element,
                      const char *attribute, STRING_LIST *value)
{
  enum ai_key_name key = find_associated_info_key (attribute);

  if (key)
    {
      enum extra_type k_type = associated_info_table[key].type;
      if (k_type == extra_string_list)
        {
          add_extra_string_list (element, key, value);
          return 1;
        }
    }
  return 0;
}

/* adds the index if needed (should not if the indices are already added
   in the document order), set the element extra index entry, and add an
   index entry in the index */
int
txi_ext_element_add_index_entry (DOCUMENT *document, ELEMENT *element,
                                 const char *index_name, int entry_number)
{
  if (entry_number < 1)
    return 0;

  INDEX *idx = indices_info_index_by_name (&document->indices_info,
                                           index_name);

  if (!idx)
    idx = document_add_index (document, index_name, 0);

  INDEX_ENTRY_LOCATION *index_entry = (INDEX_ENTRY_LOCATION *)
           malloc (sizeof (INDEX_ENTRY_LOCATION));
  index_entry->index_name = strdup (index_name);
  index_entry->number = entry_number;
  add_extra_index_entry (element, AI_key_index_entry, index_entry);

  if (idx->entries_space < (size_t)entry_number)
    {
      idx->entries_space = entry_number;
      idx->index_entries = realloc (idx->index_entries,
                       sizeof (INDEX_ENTRY) * (idx->entries_space += 20));
      if (!idx->index_entries)
        fatal ("realloc failed");
      /* NOTE we do not zero the newly allocated index entries, under
         the assumption that all the index entries that could be accessed
         will eventually be added */
    }

  INDEX_ENTRY *entry = &idx->index_entries[entry_number -1];
  memset (entry, 0, sizeof (INDEX_ENTRY));
  entry->index_name = idx->name;
  entry->number = entry_number;
  entry->entry_element = element;

  return 1;
}



SECTION_RELATIONS *
txi_ext_section_relation_list_section_relation_by_index (
                SECTION_RELATIONS_LIST *section_relation_list, int index)
{
  if (!section_relation_list || section_relation_list->number == 0)
    return 0;

  if (index < 0)
    index = (int) section_relation_list->number + index;

  if (index < 0 || (size_t) index >= section_relation_list->number)
    return 0;

  return section_relation_list->list[index];
}

int txi_ext_section_relation_list_section_relations_number (
                           SECTION_RELATIONS_LIST *section_relation_list)
{
  return section_relation_list->number;
}

NODE_RELATIONS *
txi_ext_get_node_relations (const ELEMENT *element, DOCUMENT *document)
{
  int status;
  int node_number;
  const NODE_RELATIONS_LIST *nodes_list = &document->nodes_list;

  if (type_data[element->type].flags & TF_text)
    return 0;

  if (element->e.c->cmd != CM_node)
    return 0;

  node_number = lookup_extra_integer (element, AI_key_node_number, &status);
  if (node_number > 0 && (size_t) node_number <= nodes_list->number)
    return nodes_list->list[node_number -1];

  return 0;
}

SECTION_RELATIONS *
txi_ext_get_section_relations (const ELEMENT *element, DOCUMENT *document)
{
  int status;
  int section_number;
  const SECTION_RELATIONS_LIST *sections_list = &document->sections_list;

  if (type_data[element->type].flags & TF_text)
    return 0;

  enum command_id data_cmd = element_builtin_data_cmd (element);

  if (!(command_data[data_cmd].flags & CF_root))
    return 0;

  section_number
    = lookup_extra_integer (element, AI_key_section_number, &status);
  if (section_number > 0 && (size_t) section_number <= sections_list->number)
    return sections_list->list[section_number -1];

  return 0;
}

HEADING_RELATIONS *
txi_ext_get_heading_relations (const ELEMENT *element, DOCUMENT *document)
{
  int status;
  int heading_number;
  const HEADING_RELATIONS_LIST *headings_list = &document->headings_list;

  if (type_data[element->type].flags & TF_text)
    return 0;

  if (!element->e.c->cmd)
    return 0;

  heading_number
    = lookup_extra_integer (element, AI_key_heading_number, &status);
  if (heading_number > 0 && (size_t) heading_number <= headings_list->number)
    return headings_list->list[heading_number -1];

  return 0;
}

static size_t
txi_ext_direction_name_number (const char *direction)
{
  size_t d;

  if (!direction)
    return 0;

  for (d = 0; d < directions_length; d++)
    {
      if (!strcmp (direction, direction_names[d]))
        return d +1;
    }
  return 0;
}

const ELEMENT *
txi_ext_node_relation_node_direction (const NODE_RELATIONS *node,
                                      const char *direction)
{
  size_t d_number;

  if (!node->node_directions)
    return 0;

  d_number = txi_ext_direction_name_number (direction);

  if (!d_number)
    return 0;

  return node->node_directions[d_number -1];
}

const SECTION_RELATIONS *
txi_ext_section_relation_section_direction (const SECTION_RELATIONS *section,
                                            const char *direction)
{
  size_t d_number;

  if (!section->section_directions)
    return 0;

  d_number = txi_ext_direction_name_number (direction);

  if (!d_number)
    return 0;

  return section->section_directions[d_number -1];
}

const SECTION_RELATIONS *
txi_ext_section_relation_toplevel_direction (const SECTION_RELATIONS *section,
                                             const char *direction)
{
  size_t d_number;

  if (!section->toplevel_directions)
    return 0;

  d_number = txi_ext_direction_name_number (direction);

  if (!d_number)
    return 0;

  return section->toplevel_directions[d_number -1];
}

ELEMENT *
txi_ext_document_global_unique_command (DOCUMENT *document,
                                        const char *cmdname)
{
  ELEMENT *element = 0;
  enum command_id cmd = lookup_builtin_command (cmdname);
  if (cmd)
    {
      element = (ELEMENT *)get_cmd_global_uniq_command (
                              &document->global_commands, cmd);
    }

  return element;
}

const ELEMENT_LIST *
txi_ext_document_global_command_list (DOCUMENT *document,
                                      const char *cmdname)
{
  enum command_id cmd = lookup_builtin_command (cmdname);

  if (document && cmd)
    {
      const ELEMENT_LIST *command_list
        = get_cmd_global_multi_command (&document->global_commands, cmd);
      if (command_list && command_list->number)
        {
          return command_list;
        }
    }
  return 0;
}


INDEX_ENTRY *
txi_ext_sorted_index_entries_by_index (
               const INDEX_SORTED_BY_INDEX *index_sorted,
                               int index)
{
  if (!index_sorted || index_sorted->entries_number == 0)
    return 0;

  if (index < 0 || (size_t) index >= index_sorted->entries_number)
    return 0;

  return index_sorted->entries[index];
}

int
txi_ext_sorted_index_entries_number (const INDEX_SORTED_BY_INDEX *index_sorted)
{
  return index_sorted->entries_number;
}

/* function selecting one index by name after sorting the indices */
const INDEX_SORTED_BY_INDEX *
txi_ext_get_index_sorted_by_index (DOCUMENT *document, const char *index_name,
                                   int use_unicode_collation,
                                   const char *collation_language,
                                   const char *collation_locale)
{
  const INDEX_SORTED_BY_INDEX *idx;
  const INDEX_SORTED_BY_INDEX *index_sorted = 0;

  INDEX_SORTED_BY_INDEX *indices_sorted_by_index
    = document_sorted_indices_by_index (document, use_unicode_collation,
                               collation_language, collation_locale);

  if (!indices_sorted_by_index)
    return 0;

  for (idx = indices_sorted_by_index; idx->name; idx++)
    {
      if (!strcmp (idx->name, index_name))
        {
          index_sorted = idx;
          break;
        }
    }

  if (!index_sorted || !index_sorted->entries_number)
    return 0;

  return index_sorted;
}

FLOAT_INFORMATION *
txi_ext_float_list_float_by_index (FLOAT_INFORMATION_LIST *float_list,
                                   int index)
{
  if (!float_list || float_list->number == 0)
    return 0;

  if (index < 0)
    index = (int) float_list->number + index;

  if (index < 0 || (size_t) index >= float_list->number)
    return 0;

  return &float_list->list[index];
}

int
txi_ext_float_list_floats_number (FLOAT_INFORMATION_LIST *float_list)
{
  return float_list->number;
}

FLOAT_INFORMATION_LIST *
txi_ext_get_float_type_floats_information (DOCUMENT *document,
                                           const char *float_type)
{
  size_t i;
  const LISTOFFLOATS_TYPE_LIST *listoffloats = &document->listoffloats;

  if (!listoffloats->number)
    return 0;

  for (i = 0; i < listoffloats->number; i++)
    {
      LISTOFFLOATS_TYPE *float_types = &listoffloats->list[i];
      if (!strcmp (float_types->type, float_type))
        {
          if (float_types->float_list.number > 0)
            return &float_types->float_list;
          else
            return 0;
        }
    }
  return 0;
}

GLOBAL_INFO *
txi_ext_document_global_information (DOCUMENT *document)
{
  return &document->global_info;
}



TEXT_OPTIONS *
txi_ext_document_text_options (DOCUMENT *document)
{
  TEXT_OPTIONS *result;
  if (document->options)
    result = copy_options_for_convert_text (document->options,
                                            document);
  else
    result = new_text_options ();
  return result;
}

#define tico_option_name(name) \
void \
txi_ext_text_options_set_##name (TEXT_OPTIONS *text_options, int i) \
{ \
  text_options->name = i; \
}
 TEXT_INDICATOR_CONVERTER_OPTIONS
#undef tico_option_name

void
txi_ext_text_options_clear_expanded_formats (TEXT_OPTIONS *text_options)
{
  clear_expanded_formats (text_options->expanded_formats);
}

void
txi_ext_text_options_add_expanded_format (TEXT_OPTIONS *text_options,
                                          const char *format)
{
  add_expanded_format (text_options->expanded_formats, format);
}

void
txi_ext_text_options_set_encoding (TEXT_OPTIONS *text_options,
                                   const char *encoding)
{
  free (text_options->encoding);
  text_options->encoding = strdup (encoding);
}



size_t
txi_ext_output_parser_error_messages (DOCUMENT *document,
                                  const char *message_encoding,
                                  int no_warn, int use_filename)
{
  return output_error_messages (&document->parser_error_messages,
                                message_encoding, no_warn,
                                use_filename);
}

size_t
txi_ext_output_document_error_messages (DOCUMENT *document,
                                    const char *message_encoding,
                                    int no_warn, int use_filename)
{
  return output_error_messages (&document->error_messages, message_encoding,
                                no_warn, use_filename);
}

FORMATTED_ERROR_MESSAGE_LIST *
txi_ext_get_error_messages_list_messages (ERROR_MESSAGE_LIST *error_messages,
                                          const char *message_encoding,
                                          int no_warn, int use_filename,
                                          int *count)
{
  ENCODING_CONVERSION *conversion = 0;
  size_t error_nrs = count_errors (error_messages);
  FORMATTED_ERROR_MESSAGE_LIST *result = 0;
  size_t i;
  size_t error_messages_nr = error_messages->number;
  TEXT text;
  size_t msg_idx = 0;

  *count = (int)error_nrs;

  if (error_messages_nr == 0)
    return 0;

  if (message_encoding)
    conversion = get_encoding_conversion (message_encoding,
                                          &output_conversions);

  result = (FORMATTED_ERROR_MESSAGE_LIST *) malloc
                                   (sizeof (FORMATTED_ERROR_MESSAGE_LIST));
  result->list = (FORMATTED_ERROR_MESSAGE *)
      malloc (error_messages_nr * sizeof (FORMATTED_ERROR_MESSAGE));

  text_init (&text);

  for (i = 0; i < error_messages_nr; i++)
    {
      const ERROR_MESSAGE *error_msg = &error_messages->list[i];
      FORMATTED_ERROR_MESSAGE *result_msg;
      if (error_msg->type == MSG_warning && no_warn > 0)
        continue;

      result_msg = &result->list[msg_idx];

      result_msg->message = strdup (error_msg->message);
      if (error_msg->error_line)
        result_msg->error_line = strdup (error_msg->error_line);

      result_msg->source_info = error_msg->source_info;
      result_msg->continuation = error_msg->continuation;
      result_msg->type = error_msg->type;

      text_reset (&text);
      error_message_text (error_msg, use_filename, conversion, &text);
      result_msg->formatted = strdup (text.text);
      msg_idx++;
    }
  free (text.text);

  result->number = msg_idx;

  clear_error_message_list (error_messages);

  return result;
}

FORMATTED_ERROR_MESSAGE_LIST *
txi_ext_get_parser_error_messages (DOCUMENT *document,
                                  const char *message_encoding,
                                  int no_warn, int use_filename,
                                  int *count)
{
  return txi_ext_get_error_messages_list_messages (
                                           &document->parser_error_messages,
                                           message_encoding,
                                           no_warn, use_filename, count);
}

FORMATTED_ERROR_MESSAGE_LIST *
txi_ext_get_document_error_messages (DOCUMENT *document,
                                  const char *message_encoding,
                                  int no_warn, int use_filename,
                                  int *count)
{
  return txi_ext_get_error_messages_list_messages (&document->error_messages,
                                           message_encoding,
                                           no_warn, use_filename, count);
}

FORMATTED_ERROR_MESSAGE *
txi_ext_messages_list_message_by_index (
                        FORMATTED_ERROR_MESSAGE_LIST *messages_list, int index)
{
  if (!messages_list || messages_list->number == 0)
    return 0;

  if (index < 0 || (size_t) index >= messages_list->number)
    return 0;

  return &messages_list->list[index];
}

int
txi_ext_messages_list_messages_number (
                   FORMATTED_ERROR_MESSAGE_LIST *messages_list)
{
  if (messages_list)
    return messages_list->number;
  return 0;
}

void
txi_ext_destroy_error_messages_list (
                  FORMATTED_ERROR_MESSAGE_LIST *error_messages)
{
  size_t j;

  if (error_messages)
    {
      for (j = 0; j < error_messages->number; j++)
        {
          free (error_messages->list[j].message);
          free (error_messages->list[j].error_line);
          free (error_messages->list[j].formatted);
        }

      free (error_messages->list);
      free (error_messages);
    }
}
