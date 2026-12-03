/* swig_interface.h - declarations for swig_interface.c */
#ifndef SWIG_INTERFACE_H
#define SWIG_INTERFACE_H

#include <stddef.h>

#include "source_mark_types.h"
#include "tree_types.h"
#include "document_types.h"
#include "swig_error_messages_types.h"

struct TEXT_OPTIONS;

const char *txi_ext_element_command_data_name (const ELEMENT *element);

const char *txi_ext_element_type (const ELEMENT *element);
const char *txi_ext_element_text (const ELEMENT *element);
const char *txi_ext_element_cmdname (const ELEMENT *element);
int txi_ext_element_children_number (const ELEMENT *element);
ELEMENT *txi_ext_element_get_child (const ELEMENT *element, int index);
ELEMENT *txi_ext_element_parent (const ELEMENT *element);
const SOURCE_INFO *txi_ext_element_source_info (const ELEMENT *element);
int txi_ext_element_source_marks_number (const ELEMENT *element);
const SOURCE_MARK *txi_ext_element_get_source_mark (const ELEMENT *element,
                                                    int index);

ELEMENT *txi_ext_element_list_element_by_index (ELEMENT_LIST *element_list,
                                                int index);
int txi_ext_element_list_elements_number (ELEMENT_LIST *element_list);

const ELEMENT *txi_ext_const_element_list_element_by_index (
                                              CONST_ELEMENT_LIST *element_list,
                                              int index);
int txi_ext_const_element_list_elements_number (
                                     CONST_ELEMENT_LIST *element_list);

const char *txi_ext_source_mark_get_type (const SOURCE_MARK *source_mark);
const char *txi_ext_source_mark_get_status (const SOURCE_MARK *source_mark);

STRING_LIST *txi_ext_enumerate_element_attributes (const ELEMENT *element);

int txi_ext_element_attribute_integer (const ELEMENT *element,
                                       const char *attribute,
                                       int *ret);
const char *txi_ext_element_attribute_string (const ELEMENT *element,
                                              const char *attribute);
ELEMENT *txi_ext_element_attribute_element (const ELEMENT *element,
                                            const char *attribute);
const STRING_LIST *txi_ext_element_attribute_string_list (
                                       const ELEMENT *element,
                                       const char *attribute);
const INTEGER_LIST *txi_ext_element_attribute_integer_list (
                                       const ELEMENT *element,
                                       const char *attribute);

char *txi_ext_string_list_string_by_index (STRING_LIST *string_list,
                                           int index);
int txi_ext_string_list_strings_number (STRING_LIST *string_list);

int txi_ext_integer_list_integer_by_index (INTEGER_LIST *integer_list,
                                           int index);
int txi_ext_integer_list_integers_number (INTEGER_LIST *integer_list);


const INDEX_ENTRY *txi_ext_element_index_entry (DOCUMENT *document,
                                                ELEMENT *element);
const INDEX *txi_ext_index_entry_index_info (DOCUMENT *document,
                                             INDEX_ENTRY *index_entry);



void txi_ext_document_add_default_indices (DOCUMENT *document);
void txi_ext_document_set_merged_index (DOCUMENT *document,
                        const char *from_index, const char *to_index);
void txi_ext_document_set_index_in_code (DOCUMENT *document,
                         const char *index_name, int in_code);

void txi_ext_document_register_target_label (DOCUMENT *document,
                                        ELEMENT *target_element);

void txi_ext_document_add_global_multi_command (DOCUMENT *document,
                                           ELEMENT *element);
void txi_ext_document_set_global_uniq_command (DOCUMENT *document,
                                           ELEMENT *element);

char *txi_ext_working_encoding (const char *input_encoding_name);

void txi_ext_document_set_global_information (DOCUMENT *document,
            const char *input_file_name, const char *input_directory,
            const char *input_encoding_name,
            const STRING_LIST *included_files);


ELEMENT *txi_ext_store_new_element (DOCUMENT *document, const char *type_name,
                                    const char *command_name);

void txi_ext_element_reset_text (ELEMENT *element);
void txi_ext_element_append_text (ELEMENT *element, const char *text);


SOURCE_INFO *txi_ext_new_source_info (const char *file_name, const char *macro,
                                      DOCUMENT *document);

void txi_ext_element_add_source_mark (ELEMENT *element,
     const char *type, const char *status, int position, int counter,
     const char *line, ELEMENT *source_mark_element);

int txi_ext_set_element_attribute_integer (ELEMENT *element,
                                           const char *attribute, int value);
int txi_ext_set_element_attribute_string (ELEMENT *element,
                                          const char *attribute,
                                          const char *value);
int txi_ext_set_element_attribute_element (ELEMENT *element,
                                           const char *attribute,
                                           ELEMENT *value);
int txi_ext_set_element_attribute_integer_list (ELEMENT *element,
                      const char *attribute, INTEGER_LIST *value);
int txi_ext_set_element_attribute_string_list (ELEMENT *element,
                      const char *attribute, STRING_LIST *value);
int txi_ext_element_add_index_entry (DOCUMENT *document, ELEMENT *element,
                                 const char *index_name, int entry_number);

SECTION_RELATIONS *txi_ext_section_relation_list_section_relation_by_index (
                SECTION_RELATIONS_LIST *section_relation_list, int index);
int txi_ext_section_relation_list_section_relations_number (
                           SECTION_RELATIONS_LIST *section_relation_list);

NODE_RELATIONS *txi_ext_get_node_relations (const ELEMENT *element,
                                            DOCUMENT *document);
SECTION_RELATIONS *txi_ext_get_section_relations (const ELEMENT *element,
                                                  DOCUMENT *document);
HEADING_RELATIONS *txi_ext_get_heading_relations (const ELEMENT *element,
                                                  DOCUMENT *document);

const ELEMENT *txi_ext_node_relation_node_direction (const NODE_RELATIONS *node,
                                                     const char *direction);
const SECTION_RELATIONS *txi_ext_section_relation_section_direction (
                                     const SECTION_RELATIONS *section,
                                     const char *direction);
const SECTION_RELATIONS *txi_ext_section_relation_toplevel_direction (
                                     const SECTION_RELATIONS *section,
                                     const char *direction);

ELEMENT *txi_ext_document_global_unique_command (DOCUMENT *document,
                                                 const char *cmdname);
const ELEMENT_LIST *txi_ext_document_global_command_list (DOCUMENT *document,
                                                          const char *cmdname);

INDEX_ENTRY *txi_ext_sorted_index_entries_by_index (
                     const INDEX_SORTED_BY_INDEX *index_sorted, int index);
int txi_ext_sorted_index_entries_number (
                      const INDEX_SORTED_BY_INDEX *index_sorted);

const INDEX_SORTED_BY_INDEX *txi_ext_get_index_sorted_by_index (
                           DOCUMENT *document,
                           const char *index_name,
                           int use_unicode_collation,
                           const char *collation_language,
                           const char *collation_locale);

FLOAT_INFORMATION *txi_ext_float_list_float_by_index (
                         FLOAT_INFORMATION_LIST *float_list, int index);
int txi_ext_float_list_floats_number (FLOAT_INFORMATION_LIST *float_list);

FLOAT_INFORMATION_LIST *txi_ext_get_float_type_floats_information (
                           DOCUMENT *document, const char *float_type);

GLOBAL_INFO *txi_ext_document_global_information (DOCUMENT *document);

size_t txi_ext_output_parser_error_messages (DOCUMENT *document,
                                  const char *message_encoding,
                                  int no_warn, int use_filename);

size_t txi_ext_output_document_error_messages (DOCUMENT *document,
                                    const char *message_encoding,
                                    int no_warn, int use_filename);

FORMATTED_ERROR_MESSAGE_LIST *txi_ext_get_parser_error_messages (
                                  DOCUMENT *document,
                                  const char *message_encoding,
                                  int no_warn, int use_filename,
                                  int *count);

FORMATTED_ERROR_MESSAGE_LIST *txi_ext_get_document_error_messages (
                                  DOCUMENT *document,
                                  const char *message_encoding,
                                  int no_warn, int use_filename,
                                  int *count);

FORMATTED_ERROR_MESSAGE_LIST *txi_ext_get_error_messages_list_messages (
                                          ERROR_MESSAGE_LIST *error_messages,
                                          const char *message_encoding,
                                          int no_warn, int use_filename,
                                          int *count);
int txi_ext_messages_list_messages_number (
                          FORMATTED_ERROR_MESSAGE_LIST *messages_list);
FORMATTED_ERROR_MESSAGE *txi_ext_messages_list_message_by_index (
                      FORMATTED_ERROR_MESSAGE_LIST *messages_list, int index);

void txi_ext_destroy_error_messages_list (
                      FORMATTED_ERROR_MESSAGE_LIST *error_messages);

#endif
