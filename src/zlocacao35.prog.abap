*&---------------------------------------------------------------------*
*& Report zlocacao35
*&---------------------------------------------------------------------*
REPORT zlocacao35.

PARAMETERS:
  p_cpf   TYPE zlso_cliente035-cpf OBLIGATORY,
  p_placa TYPE zlso_veiculo035-placa OBLIGATORY,
  p_dtret TYPE zlsoe_retirada35 OBLIGATORY,
  p_dtpre TYPE zlsoe_dt_pre_dev35 OBLIGATORY.


START-OF-SELECTION.

  TRY.
      DATA(lo_locacao) = NEW zcl_locar35( ).

      lo_locacao->locar(
        i_cpf     = p_cpf
        i_placa   = p_placa
        i_dt_ret  = p_dtret
        i_dt_prev = p_dtpre
      ).

      WRITE: / 'Locação realizada com sucesso.'.

    CATCH zcx_locacao35 INTO DATA(lo_erro).
      WRITE: / lo_erro->text.
  ENDTRY.

  AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_cpf.

  SELECT cpf, nome
    FROM zlso_cliente035
    INTO TABLE @DATA(lt_clientes).

  CALL FUNCTION 'F4IF_INT_TABLE_VALUE_REQUEST'
    EXPORTING
      retfield        = 'CPF'
      dynpprog        = sy-repid
      dynpnr          = sy-dynnr
      dynprofield     = 'P_CPF'
      value_org       = 'S'
    TABLES
      value_tab       = lt_clientes
    EXCEPTIONS
      parameter_error = 1
      no_values_found = 2
      OTHERS          = 3.

  AT SELECTION-SCREEN ON VALUE-REQUEST FOR p_placa.

  SELECT placa
    FROM zlso_veiculo035
    WHERE disponibilidade = 'X'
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
