CLASS lsc_zc_vbrk DEFINITION INHERITING FROM cl_abap_behavior_saver.

  PROTECTED SECTION.

    METHODS save_modified REDEFINITION.

ENDCLASS.

CLASS lsc_zc_vbrk IMPLEMENTATION.

  METHOD save_modified.
  DATA it_vbrk TYPE TABLE OF zvbrk.
 DATA event_data TYPE TABLE FOR EVENT zc_VBRK~DocumentCreated.
    IF create is not inITIAL.
        select max( vbeln ) from zvbrk INTO @DATA(v_vbeln).
        v_vbeln += 1.
        v_VBELN = |{ v_vbeln ALPHA = IN }|.

        it_VBRK = CORRESPONDING #( create-zc_vbrk MAPPING FROM ENTITY ).
        it_VBRK[ 1 ]-vbeln = v_vbeln.
        INSERT zvbrk FROM TABLE @it_vbrk.
        APPEND VALUE #( DocumentNumber =  v_VBELN ) TO event_data.
    RAISE entITY EVENT zc_VBRK~DocumentCreated FROM event_data.
    ENDIF.
    IF delete is NOT INITIAL.
    it_vbrk = CORRESPONDING #( delete-zc_vbrk mapping from entity ).
    DELETE zvbrk FROM TABLE @it_vbrk.
    ENDIF.

    IF update is NOT INITIAL.
    READ ENTITIES OF zc_vbrk IN LOCAL MODE
    ENTITY zc_vbrk
    ALL FIELDS WITH CORRESPONDING #( update-zc_vbrk ) RESULT DATA(it_result)
                                                      FAILED DATA(it_failed).


*   READ ENTITY IN LOCAL MODE zc_vbrk
*   ALL FIELDS WITH VALUE #( ( DocumentNumber = update-zc_vbrk[ 1 ]-DocumentNumber ) ) RESULT DATA(result)
*                                                                                       FAILED DATA(failed).

    it_vbrk = CORRESPONDING #( it_result maPPING FROM ENTITY ).
    UPDATE zvbrk FROM TABLE @it_vbrk.
    ENDIF.
  ENDMETHOD.

ENDCLASS.

CLASS lhc_zc_vbrk DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zc_vbrk RESULT result.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zc_vbrk RESULT result.
    METHODS checkpayer FOR VALIDATE ON SAVE
      IMPORTING keys FOR zc_vbrk~checkpayer.


ENDCLASS.

CLASS lhc_zc_vbrk IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD get_global_authorizations.
  ENDMETHOD.


  METHOD checkPayer.
  READ ENTITIES OF zc_vbrk IN LOCAL MODE
    ENTITY zc_vbrk
    ALL FIELDS WITH CORRESPONDING #( keys ) RESULT DATA(it_result)
                                          FAILED DATA(it_failed).
    loop AT it_result ASSIGNING FIELD-SYMBOL(<ls_result>).
        IF <ls_RESULT>-Payer IS INITIAL.
            APPEND VALUE #( %tky = <ls_result>-%tky ) TO failed-zc_vbrk.
            APPEND VALUE #( %tky = <ls_result>-%tky
                            "%state_area = 'CHECKPAYER'
                            "%element-Payer = if_abap_behv=>mk-on
                            %create = if_abap_behv=>mk-on
                            %msg = me->new_message_with_text( text = 'Please enter a payer' ) ) TO reported-zc_vbrk.


        ENDIF.
    ENDLOOP.
  ENDMETHOD.

ENDCLASS.
