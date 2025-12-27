*&---------------------------------------------------------------------*
*& Report zlocadora_menu
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zlocadora_menu35.

SELECTION-SCREEN BEGIN OF BLOCK b1 WITH FRAME TITLE text-001.

PARAMETERS:
  p_1 RADIOBUTTON GROUP g1 DEFAULT 'X' USER-COMMAND cmd,
  p_2 RADIOBUTTON GROUP g1,
  p_3 RADIOBUTTON GROUP g1,
  p_4 RADIOBUTTON GROUP g1,
  p_5 RADIOBUTTON GROUP g1,
  p_6 RADIOBUTTON GROUP g1.

SELECTION-SCREEN END OF BLOCK b1.

INITIALIZATION.

AT SELECTION-SCREEN OUTPUT.
  %_p_1_%_app_%-text = 'Cadastrar Cliente'.
  %_p_2_%_app_%-text = 'Cadastrar Veículo'.
  %_p_3_%_app_%-text = 'Realizar Locação'.
  %_p_4_%_app_%-text = 'Registrar Devolução'.
  %_p_5_%_app_%-text = 'Relatórios'.
  %_p_6_%_app_%-text = 'Consulta de Veículos'.

START-OF-SELECTION.

  IF p_1 = 'X'.
    SUBMIT zcad_cliente35 VIA SELECTION-SCREEN AND RETURN.
  ELSEIF p_2 = 'X'.
    SUBMIT zcad_veiculo35 VIA SELECTION-SCREEN AND RETURN.
  ELSEIF p_3 = 'X'.
    SUBMIT zlocacao35 VIA SELECTION-SCREEN AND RETURN.
  ELSEIF p_4 = 'X'.
    SUBMIT zdevolucao35 VIA SELECTION-SCREEN AND RETURN.
  ELSEIF p_5 = 'X'.
    SUBMIT zrelatorios35 VIA SELECTION-SCREEN AND RETURN.
  ELSEIF p_6 = 'X'.
    SUBMIT zveiculos35 VIA SELECTION-SCREEN AND RETURN.
  ENDIF.
