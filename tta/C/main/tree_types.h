/* tree_types.h - types for the parse tree that are used in many places */
#ifndef TREE_TYPES_H
#define TREE_TYPES_H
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

#include <stddef.h>
#include <stdint.h>

#include "command_ids.h"
#include "element_types.h"
#include "text.h"
#include "source_mark_types.h"
#include "list_macros.h"

/* the *_none enums are not necessarily used, they may also
   be there to avoid using 0, for a code easier to debug */

enum extra_type {
 /* used to compare to 0 for found key */
   extra_none,
 /* CONTAINER ASSOCIATED_INFO and lookup_* functions */
   extra_index_entry, /* index name and position in index */
   extra_integer,
   extra_integer_list,
   extra_string,
   extra_string_list,

   /* ELEMENT flags */
   extra_flag,
};

/* @node: node_isindex, added_element
   def_line for block/line for @def*x: omit_def_name_space
   @def*x: not_after_command
   @*table: command_as_argument_kbd_code
   @kbd: kbd_code
   paragraph: paragraph_indent, paragraph_noindent
   def_category: added_for_definition
 */

#define AI_FLAGS_LIST \
  ai_flag(added_element) \
  ai_flag(added_for_definition) \
  ai_flag(command_as_argument_kbd_code) \
  ai_flag(kbd_code) \
  ai_flag(node_isindex) \
  ai_flag(not_after_command) \
  ai_flag(omit_def_name_space) \
  ai_flag(paragraph_indent) \
  ai_flag(paragraph_noindent) \


/* corresponds to name, extra type and associated data.  The associated data
   is only used for interfacing with Perl and in SWIG interface */
/* none is not used besides having a name that should not be searched for
   associated to 0 to determine if a key is found by name */
/* In case extra keys are used as attribute names, it is better not to have
   "type" nor "cmdname" used here, such that those two names can also be used
   as attributes for the element type name and element command name */
#define AI_KEYS_LIST \
  ai_key(none, none) \
  ai_key(cell_number, integer) \
  ai_key(global_command_number, integer) \
  ai_key(heading_number, integer) \
  ai_key(inline_index, integer) \
  ai_key(item_number, integer) \
  ai_key(level_modifier, integer) \
  ai_key(max_columns, integer) \
  ai_key(node_number, integer) \
  ai_key(row_number, integer) \
  ai_key(section_level, integer) \
  ai_key(section_number, integer) \
  \
  ai_key(alias_of, string) \
  ai_key(def_command, string) \
  ai_key(documentlanguage, string) \
  ai_key(documentscript, string) \
  ai_key(element_node, string) \
  ai_key(element_region, string) \
  ai_key(float_number, string) \
  ai_key(float_type, string) \
  ai_key(index_ignore_chars, string) \
  ai_key(infoenclose_begin, string) \
  ai_key(infoenclose_end, string) \
  ai_key(input_encoding_name, string) \
  ai_key(macro_name, string) \
  ai_key(normalized_target, string) \
  ai_key(original_def_cmdname, string) \
  ai_key(section_heading_number, string) \
  ai_key(sortas, string) \
  ai_key(target_identifier, string) \
  ai_key(text_arg, string) \
  ai_key(translation_context, string) \
  \
  ai_key(manual_content, integer_list) \
  ai_key(node_content, integer_list) \
  \
  ai_key(documentlanguagevariant, string_list) \
  ai_key(formal_args, string_list) \
  ai_key(misc_args, string_list) \
  \
  ai_key(associated_index_entry, index_entry) \
  ai_key(index_entry, index_entry) \


/* Keys used in ASSOCIATED_INFO and other associated info structures. */
enum ai_key_name {
  #define ai_key(name, type) AI_key_ ## name,
   AI_KEYS_LIST
  #undef ai_key
  #define ai_flag(name) AI_key_ ## name,
   AI_FLAGS_LIST
  #undef ai_flag
};

typedef struct INDEX_ENTRY_LOCATION {
    char *index_name;
    size_t number; /* position in the original index.  May be different in
                   merged index */
} INDEX_ENTRY_LOCATION;

def_list_type(STRING_LIST, char *);
def_list_type(INTEGER_LIST, int);

typedef struct KEY_PAIR {
    enum ai_key_name key;
    union {
      char *string;
      int integer;
      INDEX_ENTRY_LOCATION *index_entry;
      /* for extra_string_list */
      STRING_LIST *string_list;
      /* for extra_integer_list */
      INTEGER_LIST *integer_list;
    } k;
} KEY_PAIR;

typedef struct SOURCE_INFO {
    int line_nr;
    char *file_name;
    char *macro;
} SOURCE_INFO;

typedef struct ASSOCIATED_INFO {
    KEY_PAIR *info;
    size_t info_number;
    size_t info_space;
} ASSOCIATED_INFO;

def_list_type(SOURCE_MARK_LIST, SOURCE_MARK *);

/* Defined fully in main/document_types.h, use incomplete type
struct OUTPUT_UNIT;
 */

def_list_type(ELEMENT_LIST, struct ELEMENT *);

typedef struct CONTAINER {
    struct ELEMENT *parent;
    ELEMENT_LIST contents;
    SOURCE_INFO source_info;

    ASSOCIATED_INFO extra_info;
    struct OUTPUT_UNIT *associated_unit;
   /* ET_definfoenclose_command, ET_index_entry_command
      and macro_call.  Not in Perl, in Perl cmdname
      can be used instead. */
    char *command_name;
    enum command_id cmd;
} CONTAINER;

typedef struct ELEMENT {
    enum element_type type;
    SOURCE_MARK_LIST *source_mark_list;

    union {
      TEXT *text;
      CONTAINER *c;
    } e;

    uint16_t flags; /* can hold up to 16 flags, could use uint32_t for more */
    /* Used when building Perl tree only. This should be SV *sv,
       but we don't want to include the Perl headers everywhere; */
    void *sv;

} ELEMENT;

#ifndef SWIG
/* tree element flags */
/* for text, is extra_added_for_definition in Perl */
#define EF_added_for_definition          0x0001
/* in extra in Perl */
#define EF_kbd_code                      0x0002
#define EF_omit_def_name_space           0x0004
#define EF_not_after_command             0x0008
#define EF_command_as_argument_kbd_code  0x0010
#define EF_paragraph_indent              0x0020
#define EF_paragraph_noindent            0x0040
#define EF_node_isindex                  0x0080
/* either a @def* line command or a def_line type
   Not in Perl */
#define EF_def_line                      0x0100
/* an added element, not in the initial tree.  Not systematically set,
   only when useful */
#define EF_added_element                 0x0200
#endif

def_list_type(CONST_ELEMENT_LIST, const struct ELEMENT *);

typedef struct NODE_RELATIONS {
    /* NOTE it could have been good to have the element be const, as
       node relations associated to node elements are not supposed to
       be modified.
       However, the current_node in the Parser is a NODE_RELATIONS
       and the current_node element is modified.  Because of this, it is
       not possible to set the element field to be const */
    ELEMENT *element;
    const struct SECTION_RELATIONS *associated_section;
    /* it can be associated to an heading or a section relations
       so we prefer the element although relations structures 
       would have been more consistent */
    const ELEMENT *associated_title_command;
    const struct SECTION_RELATIONS *node_preceding_part;
    CONST_ELEMENT_LIST *node_descriptions;
    CONST_ELEMENT_LIST *node_long_descriptions;
    CONST_ELEMENT_LIST *menus;
    const struct ELEMENT **node_directions;

    /* Used when building Perl tree only. This should be HV *hv,
       but we don't want to include the Perl headers everywhere; */
    void *hv;
} NODE_RELATIONS;

typedef struct HEADING_RELATIONS {
    const ELEMENT *element;
    const NODE_RELATIONS *associated_anchor_command;

    /* Used when building Perl tree only. This should be HV *hv,
       but we don't want to include the Perl headers everywhere; */
    void *hv;
} HEADING_RELATIONS;

def_list_type(HEADING_RELATIONS_LIST, struct HEADING_RELATIONS *);

typedef struct SECTION_RELATIONS {
    const ELEMENT *element;
    const NODE_RELATIONS *associated_anchor_command;
    const NODE_RELATIONS *associated_node;
    const struct SECTION_RELATIONS *associated_part;
    const struct SECTION_RELATIONS *part_associated_section;
    const NODE_RELATIONS *part_following_node;
    const struct SECTION_RELATIONS **section_directions;
    const struct SECTION_RELATIONS **toplevel_directions;
    struct SECTION_RELATIONS_LIST *section_children;

    /* Used when building Perl tree only. This should be HV *hv,
       but we don't want to include the Perl headers everywhere; */
    void *hv;
} SECTION_RELATIONS;

def_list_type(SECTION_RELATIONS_LIST, struct SECTION_RELATIONS *);

typedef struct IGNORED_CHARS {
    int backslash;
    int hyphen;
    int lessthan;
    int atsign;
} IGNORED_CHARS;

typedef struct INDEX_ENTRY {
    char *index_name; /* kept with the entry as the indices may be merged */
    int number; /* position in the original index.  May be different in
                   merged index */
    ELEMENT *entry_element;
    ELEMENT *entry_associated_element; /* set if the entry is reassociated to
                                          another element */
} INDEX_ENTRY;

typedef struct INDEX {
    char *name;
    int in_code;

    struct INDEX *merged_in; /* Index this index is merged into, if any. */

    INDEX_ENTRY *index_entries;
    size_t entries_number;
    size_t entries_space;
} INDEX;

typedef struct {
    ELEMENT *float_element;
    const SECTION_RELATIONS *float_section;
} FLOAT_INFORMATION;

#endif
