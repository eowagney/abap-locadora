CLASS zcl_devolver35 DEFINITION
  PUBLIC
  CREATE PUBLIC.

  PUBLIC SECTION.
    METHODS devolver
      IMPORTING
        i_placa TYPE zlso_veiculo035-placa
      RAISING
        zcx_locacao35.
ENDCLASS.

CLASS zcl_devolver35 IMPLEMENTATION.

  METHOD devolver.

    DATA lv_data_dev TYPE zlsoe_data_devolucao35.
    lv_data_dev = sy-datum.

    " Buscar locação ativa
    SELECT SINGLE locacao_id, data_retirada
      FROM zlso_locacao035
      WHERE placa_veiculo = @i_placa
        AND data_dev_real IS INITIAL
      INTO @DATA(ls_loc).

    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE zcx_locacao35
        EXPORTING text = 'Não existe locação ativa para este veículo.'.
    ENDIF.

    " ❌ Não permitir devolução antes da retirada
    IF lv_data_dev < ls_loc-data_retirada.
      RAISE EXCEPTION TYPE zcx_locacao35
        EXPORTING text = 'Devolução não permitida antes da data de retirada.'.
    ENDIF.

    " Registrar devolução com data atual
    UPDATE zlso_locacao035
      SET data_dev_real = @lv_data_dev
      WHERE locacao_id = @ls_loc-locacao_id.

    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE zcx_locacao35
        EXPORTING text = 'Erro ao registrar devolução.'.
    ENDIF.

    " Liberar veículo
    UPDATE zlso_veiculo035
      SET disponibilidade = 'X'
      WHERE placa = @i_placa.

    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE zcx_locacao35
        EXPORTING text = 'Erro ao liberar veículo.'.
    ENDIF.

    COMMIT WORK.

  ENDMETHOD.

ENDCLASS.

