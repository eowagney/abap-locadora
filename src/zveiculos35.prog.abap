*&---------------------------------------------------------------------*
*& Report zveiculos35
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zveiculos35.

DATA: lo_rel TYPE REF TO zcl_rel_veiculos35,
      lv_disp TYPE i,
      lv_alug  TYPE i.

START-OF-SELECTION.

  lo_rel = NEW zcl_rel_veiculos35( ).

  lv_disp = lo_rel->get_qtd_disponiveis( ).
  lv_alug = lo_rel->get_qtd_alugados( ).

  WRITE: / 'Quantidade de veículos disponíveis:', lv_disp,
         / 'Quantidade de veículos alugados:',   lv_alug.
