*"* use this source file for the definition and implementation of
*"* local helper classes, interface definitions and type
*"* declarations
CLASS lcl_event_handler DEFINITION
                        INHERITING FROM cl_abap_behavior_event_handler.
PRIVATE SECTION.
METHODS on_document_created FOR ENTITY EVENT
                           IMPORTING new_documents
                           FOR zc_vbrk~DocumentCreated.
ENDCLASS.
CLASS  lcl_event_handler IMPLEMENTATION.

  METHOD on_document_created.
    IF new_documents IS NOT INITIAL.

    ENDIF.
  ENDMETHOD.

ENDCLASS.
