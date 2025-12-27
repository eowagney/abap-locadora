CLASS zcx_cliente35 DEFINITION
  PUBLIC
  INHERITING FROM cx_static_check.

  PUBLIC SECTION.
    DATA text TYPE string READ-ONLY.

    METHODS constructor
      IMPORTING
        text TYPE string.
ENDCLASS.

CLASS zcx_cliente35 IMPLEMENTATION.

  METHOD constructor ##ADT_SUPPRESS_GENERATION.
    super->constructor( ).
    me->text = text.
  ENDMETHOD.

ENDCLASS.

