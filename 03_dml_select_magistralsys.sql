-- ============================================================================
-- SCRIPT DE CONSULTAS EXPLORATÓRIAS (DML - SELECT) - MAGISTRALSYS
-- Contém 4 consultas com JOIN, WHERE, ORDER BY e LIMIT
-- ============================================================================
-- Consulta 1: Pedidos de manipulação com dados de paciente, fórmula e prescritor
-- Filtra pedidos que ainda não foram concluídos, ordena pelos mais recentes e limita a 2 registros.
SELECT ped.id_pedido,
    ped.data_pedido,
    ped.status_manipulacao,
    pac.nome AS paciente,
    form.nome_formula AS formula,
    pres.nome_prescritor AS prescritor,
    pres.crm
FROM pedido ped
    INNER JOIN paciente pac ON ped.id_paciente = pac.id_paciente
    INNER JOIN formula form ON ped.id_formula = form.id_formula
    INNER JOIN prescritor pres ON ped.id_prescritor = pres.id_prescritor
WHERE ped.status_manipulacao <> 'Concluído'
ORDER BY ped.data_pedido DESC
LIMIT 2;
-- Consulta 2: Rastreabilidade de lotes utilizados nos pedidos e seus fornecedores
-- Cruza PEDIDO_LOTE, LOTE, MATERIA_PRIMA e FORNECEDOR filtrando por quantidade utilizada acima de 0.
SELECT ped.id_pedido,
    mp.nome AS materia_prima,
    mp.unidade_medida,
    l.numero_lote,
    l.data_validade,
    f.razao_social AS fornecedor,
    pl.quantidade_utilizada
FROM pedido_lote pl
    INNER JOIN pedido ped ON pl.id_pedido = ped.id_pedido
    INNER JOIN lote l ON pl.id_lote = l.id_lote
    INNER JOIN materia_prima mp ON l.id_materia_prima = mp.id_materia_prima
    INNER JOIN fornecedor f ON l.id_fornecedor = f.id_fornecedor
WHERE pl.quantidade_utilizada > 0
ORDER BY l.data_validade ASC,
    ped.id_pedido ASC
LIMIT 5;
-- Consulta 3: Composição de matérias-primas por fórmula magistral
-- Lista insumos necessários de cada fórmula filtrando por validade do produto maior ou igual a 60 dias.
SELECT form.nome_formula AS formula,
    form.validade_dias,
    mp.nome AS materia_prima,
    mp.unidade_medida,
    fmp.quantidade_necessaria
FROM formula_mp fmp
    INNER JOIN formula form ON fmp.id_formula = form.id_formula
    INNER JOIN materia_prima mp ON fmp.id_materia_prima = mp.id_materia_prima
WHERE form.validade_dias >= 60
ORDER BY form.nome_formula ASC,
    fmp.quantidade_necessaria DESC
LIMIT 3;
-- Consulta 4: Etiquetas emitidas vinculadas ao pedido, fórmula e paciente
-- Filtra etiquetas com rastreio do ano de 2026 e ordena pela data de emissão.
SELECT etq.codigo_rastreio,
    etq.data_emissao,
    etq.data_validade_produto,
    pac.nome AS paciente,
    form.nome_formula AS formula,
    etq.observacoes_tecnicas
FROM etiqueta etq
    INNER JOIN pedido ped ON etq.id_pedido = ped.id_pedido
    INNER JOIN paciente pac ON ped.id_paciente = pac.id_paciente
    INNER JOIN formula form ON ped.id_formula = form.id_formula
WHERE etq.codigo_rastreio LIKE 'RST-MAG-2026-%'
ORDER BY etq.data_emissao ASC
LIMIT 5;
SELECT *
FROM pac_telefone