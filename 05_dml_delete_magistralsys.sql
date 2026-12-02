-- ============================================================================
-- SCRIPT DE EXCLUSÃO DE REGISTOS (DML - DELETE) - MAGISTRALSYS
-- Todas as instruções utilizam WHERE específico e respeitam a integridade FK
-- ============================================================================
-- 1. Remove um telefone secundário específico de um paciente
-- Alvo: registo id_telefone = 3 (telefone residencial do paciente id_paciente = 2).
-- Seguro porque PAC_TELEFONE não é referenciado como FK por outras tabelas.
DELETE FROM pac_telefone
WHERE id_telefone = 3
    AND id_paciente = 2;
-- 2. Remove um telefone secundário específico de um fornecedor
-- Alvo: registo id_telefone = 2 (WhatsApp do fornecedor id_fornecedor = 1).
-- Seguro porque FORN_TELEFONE é tabela filha sem dependentes diretos.
DELETE FROM forn_telefone
WHERE id_telefone = 2
    AND id_fornecedor = 1;
-- 3. Remove um vínculo específico na tabela associativa FORMULA_MP
-- Alvo: composição entre id_formula = 2 e id_materia_prima = 3.
-- Seguro porque remove apenas a linha de associação filtrada pela chave composta.
DELETE FROM formula_mp
WHERE id_formula = 2
    AND id_materia_prima = 3;