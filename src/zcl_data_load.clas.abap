CLASS zcl_data_load DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC .

  PUBLIC SECTION.
  INTERFACES if_oo_adt_classrun.
  PROTECTED SECTION.
  PRIVATE SECTION.
ENDCLASS.



CLASS zcl_data_load IMPLEMENTATION.
  METHOD if_oo_adt_classrun~main.
    DATA it_vbrk TYPE TABLE OF zvbrk.
    DATA it_vbrp TYPE TABLE OF zvbrp.
    DATA it_kna1 TYPE TABLE OF zkna1.
    DATA it_t006a TYPE TABLE OF zt006a.
    DATA it_serial TYPE TABLE OF z08md_serial.

    it_serial = VALUE #( ( mblnr = '5000000013' mjahr = '2025' zeile = '0010' serial = '20250910' serial_desc = 'Serial Number 1' )
                         ( mblnr = '5000000013' mjahr = '2025' zeile = '0010' serial = '20250911' serial_desc = 'Serial Number 2' )

                     ).
    DELETE FROM z08md_serial.
    INSERT z08md_serial FROM TABLE @it_serial.
    out->write( 'Table z08md_serial updated' ).

    it_vbrk = VALUE #( ( vbeln = '0090000005' kunrg = '0000900005' waerk = 'INR' fkdat = '20250910' netwr = 1600  )
                       ( vbeln = '0090000021' kunrg = '0000400000' waerk = 'EUR' fkdat = '20250911' netwr = 181000   )
                       ( vbeln = '0090000040' kunrg = '0000000086' waerk = 'GBP' fkdat = '20250910' netwr = 400  )
                       ( vbeln = '0090000041' kunrg = '0000000086' waerk = 'GBP' fkdat = '20250913' netwr = 700  )
                       ( vbeln = '0090000415' kunrg = '0000000296' waerk = 'GBP' fkdat = '20250910' netwr = 1925000  )
                     ).
    DELETE FROM zvbrk.
    INSERT zvbrk FROM TABLE @it_vbrk.
    out->write( 'Table ZVBRK updated' ).

    "Update zvbrp
    it_vbrp = VALUE #( ( vbeln = '0090000005' posnr = '000010' fkimg = 160 meins = 'EA' matnr = '000000000000000461' arktx = ' test material 1' netwr = 1600   )
                       ( vbeln = '0090000005' posnr = '000020' fkimg = 40 meins = 'EA' matnr = '000000000000000461' arktx = ' test material 1' netwr = 0   )
                       ( vbeln = '0090000021' posnr = '000010' fkimg = 1 meins = 'ST' matnr = '000000000000000462' arktx = ' DELL 15.6 VIVABOOK' netwr = 90000   )
                       ( vbeln = '0090000021' posnr = '000020' fkimg = 1 meins = 'ST' matnr = '000000000000000463' arktx = ' DELL 14VIVABOOK' netwr = 10000   )
                       ( vbeln = '0090000021' posnr = '000030' fkimg = 2 meins = 'ST' matnr = '000000000000000464' arktx = ' DELL XPZ' netwr = 40500   )
                       ( vbeln = '0090000040' posnr = '000010' fkimg = 16 meins = 'EA' matnr = '000000000000001254' arktx = ' Slice' netwr = 400   )
                       ( vbeln = '0090000040' posnr = '000020' fkimg = 4 meins = 'EA' matnr = '000000000000001254' arktx = ' Slice' netwr = 0   )
                       ( vbeln = '0090000041' posnr = '000010' fkimg = 20 meins = 'EA' matnr = '000000000000001257' arktx = ' Frooti' netwr = 181000   )
                       ( vbeln = '0090000041' posnr = '000020' fkimg = 4 meins = 'EA' matnr = '000000000000001258' arktx = ' Pepsi' netwr = 700   )
                       ( vbeln = '0090000415' posnr = '000010' fkimg = 5 meins = 'EA' matnr = '000000000000199479' arktx = ' ROLEX WATCH CHROME' netwr = 125000    )
                       ( vbeln = '0090000415' posnr = '000020' fkimg = 20 meins = 'EA' matnr = '000000000000199480' arktx = ' RADO WATCH CHROME' netwr = 700000   )
                       ( vbeln = '0090000415' posnr = '000030' fkimg = 10 meins = 'EA' matnr = '000000000000199409' arktx = ' APPLE IPHONE 7' netwr = 450000    )
                       ( vbeln = '0090000415' posnr = '000040' fkimg = 10 meins = 'EA' matnr = '000000000000199424' arktx = ' APPLE IPHONE 7' netwr = 650000   )


                     ).
  DELETE FROM zvbrp.
    INSERT zvbrp FROM TABLE @it_vbrp.
    out->write( 'Table ZVBRP updated' ).

  it_kna1 = VALUE #( ( kunnr = '0000900005' land1 = 'USA' name1 = 'Walmart' )
                      ( kunnr = '0000400000' land1 = 'IND' name1 = 'Flipkart' )
                      ( kunnr = '0000000086' land1 = 'UK' name1 = 'Hill' )
                      ( kunnr = '0000000296' land1 = 'UK' name1 = 'Jason' )
                    ).
  DELETE FROM zkna1.
    INSERT zkna1 FROM TABLE @it_kna1.
    out->write( 'Table ZKNA1 updated' ).

    it_t006A = VALUE #( ( spras = 'E' msehi = 'ST' mseht = 'Piece(s)' )
                        ( spras = 'E' msehi = 'EA' mseht = 'Each' )
                      ).
     DELETE FROM zt006a.
    INSERT zt006a FROM TABLE @it_t006a.
    out->write( 'Table ZT006A updated' ).

  ENDMETHOD.

ENDCLASS.
