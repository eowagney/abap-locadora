*&---------------------------------------------------------------------*
*& Report zlimpa_tabelas_locadora35
*&---------------------------------------------------------------------*
*&
*&---------------------------------------------------------------------*
REPORT zlimpa_tabelas_locadora35.

START-OF-SELECTION.

  " 1. Limpa locações
  DELETE FROM zlso_locacao035.

  " 2. Limpa veículos
  DELETE FROM zlso_veiculo035.

  " 3. Limpa clientes
  DELETE FROM zlso_cliente035.

  COMMIT WORK.

  MESSAGE 'Tabelas limpas com sucesso.' TYPE 'S'.
