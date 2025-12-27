*&---------------------------------------------------------------------*
*& Report zrelatorios35
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zrelatorios35.

DATA:
  lo_hist     TYPE REF TO zcl_hist_locacao35,
  lt_locacoes TYPE zcl_hist_locacao35=>tt_locacao.

START-OF-SELECTION.

  lo_hist = NEW zcl_hist_locacao35( ).
  lt_locacoes = lo_hist->buscar_relatorio( ).

  " Segurança extra (caso a classe mude no futuro)
  DELETE lt_locacoes WHERE data_dev_real IS INITIAL.

  IF lt_locacoes IS INITIAL.
    MESSAGE 'Nenhuma locação devolvida encontrada.' TYPE 'I'.
    RETURN.
  ENDIF.

  WRITE: / '    CPF     | VEÍCULO |  RETIRADA  |  PREVISTA  | DEVOLUÇÃO'.

  LOOP AT lt_locacoes INTO DATA(ls_locacao).
    WRITE: / ls_locacao-cpf, '|',
             ls_locacao-placa_veiculo, '|',
             ls_locacao-data_retirada, '|',
             ls_locacao-data_prev_dev, '|',
             ls_locacao-data_dev_real.
  ENDLOOP.
