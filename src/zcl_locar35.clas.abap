CLASS zcl_locar35 DEFINITION
  PUBLIC
  CREATE PUBLIC.

  PUBLIC SECTION.
    METHODS locar
      IMPORTING
        i_cpf     TYPE zlso_cliente035-cpf
        i_placa   TYPE zlso_veiculo035-placa
        i_dt_ret  TYPE zlsoe_retirada35
        i_dt_prev TYPE zlsoe_dt_pre_dev35
      RAISING
        zcx_locacao35.

  PRIVATE SECTION.
    METHODS validar_dados
      IMPORTING
        i_cliente_id TYPE zlsoe_cliente_id35
        i_placa      TYPE zlso_veiculo035-placa
        i_dt_ret     TYPE zlsoe_retirada35
        i_dt_prev    TYPE zlsoe_dt_pre_dev35
      RAISING
        zcx_locacao35.

    METHODS gerar_locacao_id
      RETURNING VALUE(rv_locacao_id) TYPE zlsoe_locacao_id35.

    METHODS obter_cliente_id
      IMPORTING
        i_cpf TYPE zlso_cliente035-cpf
      RETURNING VALUE(rv_cliente_id) TYPE zlsoe_cliente_id35
      RAISING
        zcx_locacao35.
ENDCLASS.

CLASS zcl_locar35 IMPLEMENTATION.

  METHOD locar.

    DATA(lv_cliente_id) = obter_cliente_id( i_cpf ).

    validar_dados(
      i_cliente_id = lv_cliente_id
      i_placa      = i_placa
      i_dt_ret     = i_dt_ret
      i_dt_prev    = i_dt_prev
    ).

    DATA(lv_locacao_id) = gerar_locacao_id( ).

    DATA(ls_loc) = VALUE zlso_locacao035(
      mandt         = sy-mandt
      locacao_id    = lv_locacao_id
      cliente_id    = lv_cliente_id
      placa_veiculo = i_placa
      data_retirada = i_dt_ret
      data_prev_dev = i_dt_prev
    ).

    INSERT zlso_locacao035 FROM ls_loc.
    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE zcx_locacao35
        EXPORTING text = 'Erro ao inserir locação.'.
    ENDIF.

    UPDATE zlso_veiculo035
      SET disponibilidade = ' '
      WHERE placa = @i_placa.

    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE zcx_locacao35
        EXPORTING text = 'Erro ao atualizar veículo.'.
    ENDIF.

    COMMIT WORK.

  ENDMETHOD.


  METHOD obter_cliente_id.

    SELECT SINGLE cliente_id
      FROM zlso_cliente035
      WHERE cpf = @i_cpf
      INTO @rv_cliente_id.

    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE zcx_locacao35
        EXPORTING text = 'Cliente não encontrado.'.
    ENDIF.

  ENDMETHOD.

  METHOD gerar_locacao_id.

    SELECT MAX( locacao_id )
      FROM zlso_locacao035
      INTO @rv_locacao_id.

    IF rv_locacao_id IS INITIAL.
      rv_locacao_id = '0000000001'.
    ELSE.
      rv_locacao_id = rv_locacao_id + 1.
    ENDIF.

  ENDMETHOD.

  METHOD validar_dados.

  IF i_cliente_id IS INITIAL OR i_placa IS INITIAL.
    RAISE EXCEPTION TYPE zcx_locacao35
      EXPORTING text = 'Cliente e placa são obrigatórios.'.
  ENDIF.

  IF i_dt_ret IS INITIAL OR i_dt_prev IS INITIAL.
    RAISE EXCEPTION TYPE zcx_locacao35
      EXPORTING text = 'Datas obrigatórias.'.
  ENDIF.

  " ❌ Data de retirada no passado
  IF i_dt_ret < sy-datum.
    RAISE EXCEPTION TYPE zcx_locacao35
      EXPORTING text = 'Data de retirada não pode ser anterior à data atual.'.
  ENDIF.

  " ❌ Data prevista no passado
  IF i_dt_prev < sy-datum.
    RAISE EXCEPTION TYPE zcx_locacao35
      EXPORTING text = 'Data prevista de devolução não pode ser anterior à data atual.'.
  ENDIF.

  " ❌ Data prevista menor que retirada
  IF i_dt_prev < i_dt_ret.
    RAISE EXCEPTION TYPE zcx_locacao35
      EXPORTING text = 'Data prevista de devolução não pode ser menor que a data de retirada.'.
  ENDIF.

  SELECT SINGLE disponibilidade
    FROM zlso_veiculo035
    WHERE placa = @i_placa
    INTO @DATA(lv_disp).

  IF sy-subrc <> 0.
    RAISE EXCEPTION TYPE zcx_locacao35
      EXPORTING text = 'Veículo não encontrado.'.
  ENDIF.

  IF lv_disp <> 'X'.
    RAISE EXCEPTION TYPE zcx_locacao35
      EXPORTING text = 'Veículo indisponível.'.
  ENDIF.

  SELECT SINGLE locacao_id
    FROM zlso_locacao035
    WHERE placa_veiculo = @i_placa
      AND data_dev_real IS INITIAL
    INTO @DATA(lv_loc).

  IF sy-subrc = 0.
    RAISE EXCEPTION TYPE zcx_locacao35
      EXPORTING text = 'Veículo já alugado.'.
  ENDIF.

ENDMETHOD.


ENDCLASS.

