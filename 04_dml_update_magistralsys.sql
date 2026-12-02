-- ============================================================================
-- SCRIPT DE ATUALIZAÇÃO DE REGISTOS (DML - UPDATE) - MAGISTRALSYS
-- Todas as instruções utilizam WHERE de forma segura e específica
-- ============================================================================
-- 1. Atualiza o status de manipulação de um pedido específico em andamento
-- Alvo: pedido com id_pedido = 1 (passa de 'Em Manipulação' para 'Aguardando Conferência').
UPDATE pedido
SET status_manipulacao = 'Aguardando Conferência'
WHERE id_pedido = 1;
-- 2. Atualiza a quantidade disponível e o status de um lote após conferência
-- Alvo: lote com id_lote = 4 (numero_lote = 'LOT-ESP-2026-09').
UPDATE lote
SET quantidade_disponivel = 120.000,
    status = 'Aprovado'
WHERE id_lote = 4
    AND numero_lote = 'LOT-ESP-2026-09';
-- 3. Atualiza o telefone de contacto de um paciente específico
-- Alvo: registo id_telefone = 1 pertencente ao paciente id_paciente = 1.
UPDATE pac_telefone
SET telefone = '(11) 99123-4567',
    tipo = 'WhatsApp'
WHERE id_telefone = 1
    AND id_paciente = 1;
-- 4. Atualiza as observações técnicas de uma etiqueta específica
-- Alvo: etiqueta vinculada ao id_pedido = 2.
UPDATE etiqueta
SET observacoes_tecnicas = 'Uso externo. Conservar em local seco, fresco e ao abrigo da luz.'
WHERE id_pedido = 2;