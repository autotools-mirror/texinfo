/* base_types.h - types used in many places */
#ifndef BASE_TYPES_H
#define BASE_TYPES_H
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

#include "text.h"
#include "command_ids.h"
#include "tree_types.h"
#include "list_macros.h"

/* define decorators for non-const variables for code built against
   (eg consuming) the library for Windows.
   See https://www.gnu.org/software/libtool/manual/libtool.html#Windows-DLLs
 */
#if defined _WIN32 && !defined __GNUC__ && !defined LIBTEXINFO_BUILD
# define LIBTEXINFO_DLL_VARIABLE __declspec (dllimport)
#else
# define LIBTEXINFO_DLL_VARIABLE
#endif

/* Indices into array returned by new_directions in main/tree.c. */
/* need to be in the same order as explicit nodes directions */
enum directions {
   D_next,
   D_prev,
   D_up,
};

typedef struct ASSOCIATED_INFO_DATA {
    enum ai_key_name key;
    enum extra_type type;
    const char *name;
    uint16_t data;
} ASSOCIATED_INFO_DATA;

def_list_type(NODE_RELATIONS_LIST, struct NODE_RELATIONS *);
def_list_type(CONST_NODE_RELATIONS_LIST, const struct NODE_RELATIONS *);

/* not used in parser */
typedef struct INDEX_ENTRY_AND_INDEX {
    INDEX *index;
    INDEX_ENTRY *index_entry;
    int entry_number;
} INDEX_ENTRY_AND_INDEX;

/* See parse_node_manual function. */
typedef struct {
    INTEGER_LIST *manual_content;
    INTEGER_LIST *node_content;
} NODE_SPEC_EXTRA;

typedef struct {
    size_t label_number;
    char *identifier;
 /* cannot be const because target_identifier is added */
    ELEMENT *element;
 /* for label that is a duplicate, points to the element used in links */
    const ELEMENT *reference;
} LABEL;

def_list_type(LABEL_LIST, LABEL);

def_list_type(FLOAT_INFORMATION_LIST, FLOAT_INFORMATION);

/* The float elements are reference to tree elements, but they are not const
   because in number_floats they are found through the listoffloats list */
typedef struct {
    char *type;
    FLOAT_INFORMATION_LIST float_list;
} LISTOFFLOATS_TYPE;

def_list_type(LISTOFFLOATS_TYPE_LIST, LISTOFFLOATS_TYPE);

def_list_type(COMMAND_STACK, enum command_id);

typedef struct NODE_RELATIONS_LABEL {
    NODE_RELATIONS *node;
    const char *normalized;
} NODE_RELATIONS_LABEL;

/* not used in parser */
typedef struct SECTIONING_ROOT {
    int section_root_level;
    SECTION_RELATIONS_LIST section_children;
} SECTIONING_ROOT;

enum tree_added_elements_status {
   tree_added_status_none,
   tree_added_status_elements_added,
   tree_added_status_new_tree,
   tree_added_status_reused_tree,
   tree_added_status_no_tree,
};

/* not used in parser */
typedef struct TREE_ADDED_ELEMENTS {
    ELEMENT *tree;
    ELEMENT_LIST added; /* list of added elements in tree that are not in the
                           document Texinfo tree */
    int in_code;
    enum tree_added_elements_status status;
} TREE_ADDED_ELEMENTS;

/* not used in parser, used in diverse codes */
typedef struct NAME_NUMBER {
    size_t number;
    const char *name;
} NAME_NUMBER;

typedef struct NAME_NUMBER_LIST {
    size_t number;
    NAME_NUMBER *list;
} NAME_NUMBER_LIST;

typedef struct COMMENT_OR_END_LINE {
    const ELEMENT *comment;
    const char *end_line;
} COMMENT_OR_END_LINE;

typedef struct ARGUMENT_COMMENT_END_LINE {
    const ELEMENT *argument;
    COMMENT_OR_END_LINE comment_end_line;
} ARGUMENT_COMMENT_END_LINE;

/* not used in parser, here because it is used in translations */
typedef struct TRANSLATION_TREE {
    char *translated;
    TEXT translation;
    ELEMENT *tree;
} TRANSLATION_TREE;

typedef struct LANG_TRANSLATION_TREE_LIST {
    size_t number;
    size_t space;
    TRANSLATION_TREE **list;
    void *hash;
} LANG_TRANSLATION_TREE_LIST;

typedef struct DOCUMENT_LANG_INFO {
    char *bcp47_locale;
    char *lang;
    char *region;
    char *script;
    STRING_LIST variants;
} DOCUMENT_LANG_INFO;

typedef struct LANG_TRANSLATION {
    DOCUMENT_LANG_INFO *info;
    char *language_env;
    LANG_TRANSLATION_TREE_LIST *translations;
} LANG_TRANSLATION;

/* element or string may not always be present */
typedef struct NAMED_STRING_ELEMENT {
    const char *name;
    ELEMENT *element; /* actually const until added to tree */
    char *string; /* const in gdt_string, but used temporarily in gdt_tree */
} NAMED_STRING_ELEMENT;

def_list_type(NAMED_STRING_ELEMENT_LIST, NAMED_STRING_ELEMENT);

/* used for targets */
/*
struct BUCKET;
struct BUCKET_ARENA;
 */
typedef struct C_HASHMAP {
  struct BUCKET **bucket;
  size_t num_buckets;
  size_t count;

  struct BUCKET_ARENA *arena;
} C_HASHMAP;

#endif
