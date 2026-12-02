-- ============================================================================
-- SCRIPT DE POVOAMENTO (DML - INSERT) - MAGISTRALSYS
-- Ordem hierárquica respeitando dependências de chaves estrangeiras (FK)
-- ============================================================================
-- 1. Entidades base independentes (sem FK): FORNECEDOR
-- Popula fornecedores de matérias-primas com CNPJ único e dados cadastrais.
INSERT INTO fornecedor (razao_social, cnpj, email)
VALUES (
        'Fagron Insumos Farmacêuticos Ltda',
        '12.345.678/0001-90',
        'contato@fagroninsumos.com.br'
    ),
    (
        'PharmaQuímica Distribuidora S.A.',
        '23.456.789/0001-81',
        'vendas@pharmaquimica.com.br'
    ),
    (
        'BioAtivos Brasil Comércio Ltda',
        '34.567.890/0001-72',
        'atendimento@bioativos.com.br'
    );
-- 2. Telefones dos fornecedores (depende de FORNECEDOR: IDs 1, 2, 3)
INSERT INTO forn_telefone (id_fornecedor, telefone, tipo)
VALUES (1, '(11) 4002-8922', 'Comercial'),
    (1, '(11) 99811-2233', 'WhatsApp'),
    (2, '(11) 3344-5566', 'Comercial'),
    (3, '(19) 3211-4455', 'SAC');
-- 3. Entidade base independente (sem FK): MATERIA_PRIMA
-- Cadastra insumos ativos e excipientes com unidade de medida e estoque mínimo.
INSERT INTO materia_prima (nome, descricao, unidade_medida, estoque_minimo)
VALUES (
        'Minoxidil Base',
        'Ativo vasodilatador para formulações capilares',
        'g',
        250.000
    ),
    (
        'Ácido Hialurônico',
        'Ativo hidratante e umectante de alto peso molecular',
        'g',
        150.000
    ),
    (
        'Base Creme Não-Iônica',
        'Veículo dermatológico sem conservantes agressivos',
        'g',
        1000.000
    ),
    (
        'Espironolactona',
        'Ativo antiandrogênico de uso magistral',
        'g',
        100.000
    );
-- 4. Lotes de matéria-prima (depende de MATERIA_PRIMA e FORNECEDOR)
-- Registra rastreabilidade de lote, validade, saldo disponível e status sanitário.
INSERT INTO lote (
        id_materia_prima,
        id_fornecedor,
        numero_lote,
        data_fabricacao,
        data_validade,
        quantidade_disponivel,
        status
    )
VALUES (
        1,
        1,
        'LOT-MIN-2026-01',
        '2026-02-10',
        '2028-02-10',
        800.000,
        'Aprovado'
    ),
    (
        2,
        2,
        'LOT-AH-2026-04',
        '2026-03-15',
        '2027-09-15',
        420.000,
        'Aprovado'
    ),
    (
        3,
        1,
        'LOT-BCN-2026-02',
        '2026-01-20',
        '2027-07-20',
        2500.000,
        'Aprovado'
    ),
    (
        4,
        3,
        'LOT-ESP-2026-09',
        '2026-04-01',
        '2027-04-01',
        90.000,
        'Abaixo do Mínimo'
    );
-- 5. Entidade base independente (sem FK): PACIENTE
-- Cadastra pacientes com CPF único e data de nascimento.
INSERT INTO paciente (nome, cpf, data_nascimento)
VALUES (
        'Mariana Almeida',
        '111.222.333-44',
        '1992-07-18'
    ),
    (
        'Carlos Eduardo Rocha',
        '222.333.444-55',
        '1985-11-03'
    ),
    (
        'Fernanda Lima Souza',
        '333.444.555-66',
        '1998-02-25'
    );
-- 6. Telefones dos pacientes (depende de PACIENTE: IDs 1, 2, 3)
INSERT INTO pac_telefone (id_paciente, telefone, tipo)
VALUES (1, '(11) 98765-4321', 'Celular'),
    (2, '(11) 97654-3210', 'Celular'),
    (2, '(11) 4521-1090', 'Residencial'),
    (3, '(11) 96543-2109', 'Celular');
-- 7. Endereços dos pacientes (depende de PACIENTE: IDs 1, 2, 3)
INSERT INTO pac_endereco (
        id_paciente,
        logradouro,
        numero,
        bairro,
        cidade,
        estado,
        cep
    )
VALUES (
        1,
        'Rua das Palmeiras',
        '120',
        'Centro',
        'Jundiaí',
        'SP',
        '13201-000'
    ),
    (
        2,
        'Av. Nove de Julho',
        '845',
        'Anhangabaú',
        'Jundiaí',
        'SP',
        '13208-056'
    ),
    (
        3,
        'Rua do Rosário',
        '55',
        'Vila Arens',
        'Jundiaí',
        'SP',
        '13202-570'
    );
-- 8. Entidade base independente (sem FK): PRESCRITOR
-- Registra profissionais prescritores com CRM único e especialidade.
INSERT INTO prescritor (crm, nome_prescritor, especialidade)
VALUES (
        'CRM-SP 145890',
        'Dra. Beatriz Mendes',
        'Dermatologia'
    ),
    (
        'CRM-SP 198321',
        'Dr. Rafael Tavares',
        'Endocrinologia'
    );
-- 9. Entidade base independente (sem FK): FORMULA
-- Define formulações magistrais, posologia, modo de uso e validade do manipulado.
INSERT INTO formula (nome_formula, posologia, modo_uso, validade_dias)
VALUES (
        'Solução Capilar de Minoxidil 5%',
        'Aplicar 1 mL a cada 12 horas',
        'Uso tópico no couro cabeludo',
        90
    ),
    (
        'Gel Creme de Ácido Hialurônico 2%',
        'Aplicar fina camada à noite',
        'Uso dermatológico facial',
        60
    ),
    (
        'Cápsulas de Espironolactona 50mg',
        'Tomar 1 cápsula pela manhã',
        'Uso oral',
        120
    );
-- 10. Composição das fórmulas (tabela associativa N:M entre FORMULA e MATERIA_PRIMA)
-- Define a quantidade necessária de cada insumo por formulação.
INSERT INTO formula_mp (
        id_formula,
        id_materia_prima,
        quantidade_necessaria
    )
VALUES (1, 1, 5.000),
    (2, 2, 2.000),
    (2, 3, 98.000),
    (3, 4, 50.000);
-- 11. Pedidos de manipulação (depende de PACIENTE, FORMULA e PRESCRITOR)
-- Vincula paciente, fórmula prescrita, médico prescritor, data e status do processo.
INSERT INTO pedido (
        id_paciente,
        id_formula,
        id_prescritor,
        data_pedido,
        status_manipulacao
    )
VALUES (1, 1, 1, '2026-12-01 09:30:00', 'Em Manipulação'),
    (
        2,
        2,
        1,
        '2026-12-01 10:15:00',
        'Aguardando Conferência'
    ),
    (3, 3, 2, '2026-12-01 11:00:00', 'Concluído');
-- 12. Rastreabilidade de lotes utilizados no pedido (tabela associativa N:M: PEDIDO e LOTE)
-- Registra exatamente qual lote e qual quantidade foram consumidos em cada pedido.
INSERT INTO pedido_lote (id_pedido, id_lote, quantidade_utilizada)
VALUES (1, 1, 5.000),
    (2, 2, 2.000),
    (2, 3, 98.000),
    (3, 4, 50.000);
-- 13. Etiquetas de manipulação (depende de PEDIDO)
-- Gera identificação de rastreio, validade do produto manipulado e observações técnicas.
INSERT INTO etiqueta (
        id_pedido,
        data_emissao,
        data_validade_produto,
        codigo_rastreio,
        observacoes_tecnicas
    )
VALUES (
        1,
        '2026-12-01 10:00:00',
        '2027-03-01',
        'RST-MAG-2026-0001',
        'Manter ao abrigo da luz e calor excessivo.'
    ),
    (
        2,
        '2026-12-01 10:45:00',
        '2027-01-30',
        'RST-MAG-2026-0002',
        'Uso externo. Evitar contato com mucosas.'
    ),
    (
        3,
        '2026-12-01 11:30:00',
        '2027-03-31',
        'RST-MAG-2026-0003',
        'Dispensar sob prescrição médica.'
    );