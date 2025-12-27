*&---------------------------------------------------------------------*
*& Report zcad_veiculo35
*&---------------------------------------------------------------------*
REPORT zcad_veiculo35.

PARAMETERS:
  p_placa TYPE zlso_veiculo035-placa           OBLIGATORY,
  p_nome  TYPE zlso_veiculo035-nome            OBLIGATORY,
  p_disp  TYPE zlso_veiculo035-disponibilidade.

START-OF-SELECTION.

  TRY.
      zcl_veiculo35=>cadastrar(
        i_placa = p_placa
        i_nome  = p_nome
        i_disp  = p_disp
      ).

      WRITE: / 'Veículo cadastrado com sucesso.'.

    CATCH zcx_veiculo35 INTO DATA(lo_erro).
      WRITE: / lo_erro->text.
  ENDTRY.
