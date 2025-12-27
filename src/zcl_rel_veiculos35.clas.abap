CLASS zcl_rel_veiculos35 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    METHODS:
      get_qtd_disponiveis
        RETURNING VALUE(rv_qtd) TYPE i,

      get_qtd_alugados
        RETURNING VALUE(rv_qtd) TYPE i.

ENDCLASS.

CLASS zcl_rel_veiculos35 IMPLEMENTATION.

  METHOD get_qtd_disponiveis.

    SELECT COUNT( * )
      FROM zlso_veiculo035
      WHERE disponibilidade = 'X'
      INTO @rv_qtd.

  ENDMETHOD.

  METHOD get_qtd_alugados.

    SELECT COUNT( * )
      FROM zlso_veiculo035
      WHERE disponibilidade = ' '
      INTO @rv_qtd.

  ENDMETHOD.

ENDCLASS.

