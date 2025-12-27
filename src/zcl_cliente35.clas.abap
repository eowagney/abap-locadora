CLASS zcl_cliente35 DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.
    CLASS-METHODS cadastrar
      IMPORTING
        i_cpf  TYPE zlso_cliente035-cpf
        i_nome TYPE zlso_cliente035-nome
        i_tel  TYPE zlso_cliente035-telefone
        i_end  TYPE zlso_cliente035-endereco
      RAISING
        zcx_cliente35.

  PRIVATE SECTION.
    CLASS-METHODS validar_dados
      IMPORTING
        i_cpf  TYPE zlso_cliente035-cpf
        i_nome TYPE zlso_cliente035-nome
        i_tel  TYPE zlso_cliente035-telefone
        i_end  TYPE zlso_cliente035-endereco
      RAISING
        zcx_cliente35.

    CLASS-METHODS gerar_cliente_id
      RETURNING VALUE(rv_cliente_id) TYPE zlso_cliente035-cliente_id.
ENDCLASS.

CLASS zcl_cliente35 IMPLEMENTATION.

  METHOD cadastrar.

    validar_dados(
      i_cpf  = i_cpf
      i_nome = i_nome
      i_tel  = i_tel
      i_end  = i_end
    ).

    DATA(lv_cliente_id) = gerar_cliente_id( ).

    DATA(ls_cliente) = VALUE zlso_cliente035(
      mandt      = sy-mandt
      cliente_id = lv_cliente_id
      cpf        = i_cpf
      nome       = i_nome
      telefone   = i_tel
      endereco   = i_end
    ).

    INSERT zlso_cliente035 FROM ls_cliente.
    IF sy-subrc <> 0.
      RAISE EXCEPTION TYPE zcx_cliente35
        EXPORTING
          text = 'Erro ao inserir cliente no banco de dados.'.
    ENDIF.

    COMMIT WORK.

  ENDMETHOD.


  METHOD gerar_cliente_id.

    SELECT MAX( cliente_id )
      FROM zlso_cliente035
      INTO @rv_cliente_id.

    IF rv_cliente_id IS INITIAL.
      rv_cliente_id = '0000000001'.
    ELSE.
      rv_cliente_id = rv_cliente_id + 1.
    ENDIF.

  ENDMETHOD.


  METHOD validar_dados.

    " Campos obrigatórios
    IF i_cpf IS INITIAL OR
       i_nome IS INITIAL OR
       i_tel IS INITIAL OR
       i_end IS INITIAL.
      RAISE EXCEPTION TYPE zcx_cliente35
        EXPORTING
          text = 'Todos os campos são obrigatórios.'.
    ENDIF.

    DATA(lv_cpf_str) = |{ i_cpf ALPHA = OUT }|.
    CONDENSE lv_cpf_str NO-GAPS.

    IF lv_cpf_str CN '0123456789'.
      RAISE EXCEPTION TYPE zcx_cliente35
        EXPORTING
          text = 'CPF deve conter apenas números.'.
    ENDIF.

    IF strlen( lv_cpf_str ) <> 11.
      RAISE EXCEPTION TYPE zcx_cliente35
        EXPORTING
          text = 'CPF deve conter exatamente 11 dígitos.'.
    ENDIF.

    IF strlen( i_tel ) < 11.
      RAISE EXCEPTION TYPE zcx_cliente35
        EXPORTING
          text = 'Telefone deve conter DDD e número.'.
    ENDIF.

    IF strlen( i_nome ) < 3.
      RAISE EXCEPTION TYPE zcx_cliente35
        EXPORTING
          text = 'Nome deve conter pelo menos 3 caracteres.'.
    ENDIF.

    IF strlen( i_end ) < 5.
      RAISE EXCEPTION TYPE zcx_cliente35
        EXPORTING
          text = 'Endereço deve conter pelo menos 5 caracteres.'.
    ENDIF.

    " CPF duplicado
    SELECT SINGLE cpf
      FROM zlso_cliente035
      WHERE cpf = @i_cpf
      INTO @DATA(lv_cpf).

    IF sy-subrc = 0.
      RAISE EXCEPTION TYPE zcx_cliente35
        EXPORTING
          text = 'CPF já cadastrado.'.
    ENDIF.

    " Telefone duplicado
    SELECT SINGLE telefone
      FROM zlso_cliente035
      WHERE telefone = @i_tel
      INTO @DATA(lv_tel).

    IF sy-subrc = 0.
      RAISE EXCEPTION TYPE zcx_cliente35
        EXPORTING
          text = 'Telefone já cadastrado.'.
    ENDIF.

  ENDMETHOD.

ENDCLASS.

