*&---------------------------------------------------------------------*
*& Report zdevolucao35
*&---------------------------------------------------------------------*
REPORT zdevolucao35.

PARAMETERS:
  p_placa TYPE zlso_veiculo035-placa OBLIGATORY.

START-OF-SELECTION.

  DATA lo_devolver TYPE REF TO zcl_devolver35.

  CREATE OBJECT lo_devolver.

  TRY.
      lo_devolver->devolver(
        EXPORTING
          i_placa = p_placa ).

      WRITE: / 'Devolução realizada com sucesso na data:', sy-datum.

    CATCH zcx_locacao35 INTO DATA(lx_erro).
      WRITE: / 'Erro:', lx_erro->get_text( ).
  ENDTRY.

  AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_placa.

  SELECT placa
    FROM zlso_veiculo035
    WHERE disponibilidade = ' '
    INTO TABLE @DATA(lt_veiculos).

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'PLACA'
      dynpprog        = sy-repid
      dynpnr          = sy-dynnr
      dynprofield     = 'P_PLACA'
      value_org       = 'S'
    TABLES
      value_tab       = lt_veiculos
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.
