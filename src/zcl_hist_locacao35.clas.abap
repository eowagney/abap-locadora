CLASS zcl_hist_locacao35 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    TYPES:
      BEGIN OF ty_locacao,
        cliente_id    TYPE zlso_locacao035-cliente_id,
        cpf           TYPE zlso_cliente035-cpf,
        nome          TYPE zlso_cliente035-nome,
        placa_veiculo TYPE zlso_locacao035-placa_veiculo,
        data_retirada TYPE zlso_locacao035-data_retirada,
        data_prev_dev TYPE zlso_locacao035-data_prev_dev,
        data_dev_real TYPE zlso_locacao035-data_dev_real,
      END OF ty_locacao,

      tt_locacao TYPE STANDARD TABLE OF ty_locacao WITH EMPTY KEY.

    METHODS buscar_relatorio
      RETURNING
        VALUE(rt_locacoes) TYPE tt_locacao.

ENDCLASS.

CLASS zcl_hist_locacao35 IMPLEMENTATION.

  METHOD buscar_relatorio.

    DATA lt_aux TYPE tt_locacao.
    DATA ls_aux TYPE ty_locacao.

    CLEAR rt_locacoes.

    SELECT
      l~cliente_id,
      c~cpf,
      c~nome,
      l~placa_veiculo,
      l~data_retirada,
      l~data_prev_dev,
      l~data_dev_real
      FROM zlso_locacao035 AS l
      INNER JOIN zlso_cliente035 AS c
        ON c~cliente_id = l~cliente_id
      INTO TABLE @lt_aux.

    LOOP AT lt_aux INTO ls_aux.

      " SOMENTE locações FINALIZADAS
      IF ls_aux-data_dev_real > '00000000'.
        APPEND ls_aux TO rt_locacoes.
      ENDIF.

    ENDLOOP.

  ENDMETHOD.

ENDCLASS.



