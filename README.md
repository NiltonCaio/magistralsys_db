# MagistralSys — Documentação Técnica e Banco de Dados

## 1. Descrição do Minimundo e Premissas

O **MagistralSys** modela os processos operacionais de uma farmácia de manipulação, abrangendo o cadastro de fornecedores, matérias-primas e lotes com rastreabilidade e validade, o registo de pacientes (incluindo múltiplos telefones e endereços) e prescritores, a composição de fórmulas magistrais, os pedidos de manipulação, o consumo de lotes por pedido e a emissão de etiquetas técnicas.

**Premissas do modelo lógico e relacional:**

- Estrutura normalizada na **3ª Forma Normal (3FN)**, composta por **13 tabelas** no esquema `public`: `fornecedor`, `forn_telefone`, `materia_prima`, `lote`, `paciente`, `pac_telefone`, `pac_endereco`, `prescritor`, `formula`, `formula_mp`, `pedido`, `pedido_lote` e `etiqueta`.
- Integridade referencial garantida por chaves primárias (`PRIMARY KEY`, incluindo chaves compostas nas tabelas associativas `formula_mp` e `pedido_lote`) e chaves estrangeiras (`FOREIGN KEY`), além de restrições `NOT NULL` e `UNIQUE` (`cnpj`, `cpf`, `crm`, `codigo_rastreio`).
- Relacionamentos N:M resolvidos por tabelas associativas com atributos próprios (`quantidade_necessaria` em `formula_mp` e `quantidade_utilizada` em `pedido_lote`).
- Tipagem adequada ao domínio farmacêutico e fiscal/técnico: identificadores (`SERIAL` / `INT`), textos (`VARCHAR` / `TEXT`), quantidades e dosagens (`NUMERIC`), datas/horários (`DATE` / `TIMESTAMP`).

## 2. Pré-Requisitos e Configuração do Ambiente

- **SGBD:** PostgreSQL instalado e em execução local (porta padrão `5432`).
- **Base de dados:** base criada com o nome `magistralsys_db` (administrável via pgAdmin 4 ou cliente SQL).
- **Editor e extensão:** Visual Studio Code com a extensão **SQLTools** (e driver PostgreSQL) configurada para apontar para `localhost`, porta `5432`, base `magistralsys_db` e utilizador `postgres`.

## 3. Roteiro e Ordem de Execução dos Scripts

Execute os scripts na sequência abaixo sobre a base `magistralsys_db`, respeitando as dependências de chaves estrangeiras (`FK`) e validando cada etapa antes de avançar:

1. **Criação da estrutura (DDL):** execute o script de definição de tabelas (`CREATE TABLE`) para criar as 13 tabelas e as respetivas restrições de integridade no esquema `public`.
2. **Carga inicial de dados (DML — `INSERT`):** execute o script de povoamento respeitando a ordem hierárquica das entidades independentes para as tabelas dependentes e associativas (`fornecedor` -> `forn_telefone`, `materia_prima` -> `lote`, `paciente` -> `pac_telefone` / `pac_endereco`, `prescritor`, `formula` -> `formula_mp`, `pedido` -> `pedido_lote` -> `etiqueta`).
3. **Consultas de validação e exploração (DML — `SELECT`):** execute as consultas com `JOIN`, `WHERE`, `ORDER BY` e `LIMIT` para conferir os cruzamentos entre tabelas, filtros, ordenações e integridade dos dados carregados.
4. **Atualização de registos (DML — `UPDATE`):** execute as instruções de atualização sempre acompanhadas de cláusula `WHERE` específica (por exemplo, status de pedido, quantidade/status de lote, contacto de paciente e observações de etiqueta), verificando o resultado em seguida.
5. **Exclusão segura de registos (DML — `DELETE`):** execute os comandos de exclusão com filtro `WHERE` preciso sobre registos sem bloqueio de integridade referencial (como telefones secundários ou vínculos específicos na tabela associativa `formula_mp`), conferindo as tabelas após a remoção.
