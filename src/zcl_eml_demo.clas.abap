CLASS zcl_eml_demo DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.

    INTERFACES if_oo_adt_classrun .
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_eml_demo IMPLEMENTATION.


  METHOD if_oo_adt_classrun~main.

  DATA : it_create TYPE TABLE FOR CREATE zc_vbrk,
         it_update TYPE TABLE FOR UPDATE zc_vbrk,
         it_delete TYPE TABLE FOR DELETE zc_vbrk.

  it_create = VALUE #( ( %cid = '1'
                        Payer = ''
                        NetValue = 700
                        Currency = 'INR'
                        BillingDate = '20250101'
                        %control = VALUE #( BillingDate = if_abap_behv=>mk-on
                                            Currency = if_abap_behv=>mk-on
                                            Name1 = if_abap_behv=>mk-on
                                            NetValue = if_abap_behv=>mk-on
                                            Payer = if_abap_behv=>mk-off
                                           )


                    ) ).
  MODIFY ENTITIES OF zc_VBRK
  ENTITY zc_VBRK
  CREATE FROM it_CREATE
  FAILED DATA(it_failed)
  REPORTED DATA(it_reported)
  MAPPED DATA(it_mapped).

  IF it_failed IS INITIAL.
  COMMIT ENTITIES.
  ELSE.
    ROLLBACK ENTITIES.
  ENDIF.
  out->write( it_failed ).
  out->write( it_reported ).

*  it_delete = VALUE #( (
*                        DocumentNumber = '9000020'
*
*                    ) ).
*
*  MODIFY ENTITIES OF zc_VBRK
*  ENTITY zc_VBRK
*  DELETE FROM it_delete
*  FAILED DATA(failed)
*  REPORTED DATA(reported)
*  MAPPED DATA(mapped).
*
*  it_update = VALUE #( ( DocumentNumber = '90000020'
*                        Payer = '88'
*                        NetValue = 700
*                        Currency = 'INR'
*                        BillingDate = '20250101'
*                        %control = VALUE #( BillingDate = if_abap_behv=>mk-on
*                                            Currency = if_abap_behv=>mk-on
*                                            Name1 = if_abap_behv=>mk-on
*                                            NetValue = if_abap_behv=>mk-on
*                                            Payer = if_abap_behv=>mk-on
*                                           )
*
*
*                    ) ).
*  MODIFY ENTITIES OF zc_VBRK
*  ENTITY zc_VBRK
*  UPDATE FROM it_update
*  FAILED DATA(it_failed_u)
*  REPORTED DATA(it_reported_u)
*  MAPPED DATA(it_mapped_u).
*
*  IF it_failed IS INITIAL.
*  COMMIT ENTITIES.
*  ELSE.
*    ROLLBACK ENTITIES.
*  ENDIF.
*  out->write( it_create ).
**  it_update = VALUE #( ( vbeln = '1234567890' fkart = 'F2' ) ).
**  it_delete = VALUE #( ( vbeln = '1234567890' ) ).

  ENDMETHOD.
ENDCLASS.
