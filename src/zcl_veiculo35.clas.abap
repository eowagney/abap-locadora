CLASS zcl_veiculo35 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    CLASS-METHODS cadastrar
      IMPORTING
        i_placa TYPE zlso_veiculo035-placa
        i_nome  TYPE zlso_veiculo035-nome
        i_disp  TYPE zlso_veiculo035-disponibilidade
      RAISING
        zcx_veiculo35.

  PRIVATE SECTION.
    CLASS-METHODS validar_dados
      IMPORTING
        i_placa TYPE zlso_veiculo035-placa
        i_nome  TYPE zlso_veiculo035-nome
        i_disp  TYPE zlso_veiculo035-disponibilidade
      RAISING
        zcx_veiculo35.
ENDCLASS.

CLASS zcl_veiculo35 IMPLEMENTATION.

  METHOD cadastrar.

    validar_dados(
      i_placa = i_placa
      i_nome  = i_nome
      i_disp  = i_disp
    ).

    DATA(ls_veiculo) = VALUE zlso_veiculo035(
      placa          = i_placa
      nome           = i_nome
      disponibilidade = i_disp
    ).

    INSERT zlso_veiculo035 FROM ls_veiculo.

    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE zcx_veiculo35
        EXPORTING text = 'Erro ao inserir veículo no banco de dados.'.
    ENDIF.

  ENDMETHOD.

  METHOD validar_dados.

    IF i_placa IS INITIAL.
      RAISE EXCEPTION TYPE zcx_veiculo35
        EXPORTING text = 'Placa é obrigatória.'.
    ENDIF.

    IF strlen( i_placa ) < 7.
      RAISE EXCEPTION TYPE zcx_veiculo35
        EXPORTING text = 'Placa inválida.'.
    ENDIF.

    IF i_nome IS INITIAL.
      RAISE EXCEPTION TYPE zcx_veiculo35
        EXPORTING text = 'Nome do veículo é obrigatório.'.
    ENDIF.

    " Placa duplicada
    SELECT SINGLE placa
      FROM zlso_veiculo035
      WHERE placa = @i_placa
      INTO @DATA(lv_placa).

    IF sy-subrc = 0.
      RAISE EXCEPTION TYPE zcx_veiculo35
        EXPORTING text = 'Placa já cadastrada.'.
    ENDIF.

  ENDMETHOD.

ENDCLASS.

