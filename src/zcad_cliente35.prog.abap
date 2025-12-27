REPORT zcad_cliente35.

PARAMETERS:
  p_cpf  TYPE zlso_cliente035-cpf      OBLIGATORY,
  p_nome TYPE zlso_cliente035-nome     OBLIGATORY,
  p_tel  TYPE zlso_cliente035-telefone OBLIGATORY,
  p_end  TYPE zlso_cliente035-endereco OBLIGATORY.

START-OF-SELECTION.

  TRY.
      zcl_cliente35=>cadastrar(
        i_cpf  = p_cpf
        i_nome = p_nome
        i_tel  = p_tel
        i_end  = p_end
      ).

      WRITE: / 'Cliente cadastrado com sucesso.'.

    CATCH zcx_cliente35 INTO DATA(lo_erro).
      WRITE: / lo_erro->text.
  ENDTRY.
