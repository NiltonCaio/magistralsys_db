CREATE TABLE fornecedor (
    id_fornecedor SERIAL PRIMARY KEY,
    razao_social VARCHAR(150) NOT NULL,
    cnpj VARCHAR(18) NOT NULL UNIQUE,
    email VARCHAR(120)
);
CREATE TABLE forn_telefone (
    id_telefone SERIAL PRIMARY KEY,
    id_fornecedor INT NOT NULL REFERENCES fornecedor(id_fornecedor),
    telefone VARCHAR(20) NOT NULL,
    tipo VARCHAR(30)
);
CREATE TABLE materia_prima (
    id_materia_prima SERIAL PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    descricao TEXT,
    unidade_medida VARCHAR(20) NOT NULL,
    estoque_minimo NUMERIC(12, 3) NOT NULL DEFAULT 0
);
CREATE TABLE lote (
    id_lote SERIAL PRIMARY KEY,
    id_materia_prima INT NOT NULL REFERENCES materia_prima(id_materia_prima),
    id_fornecedor INT NOT NULL REFERENCES fornecedor(id_fornecedor),
    numero_lote VARCHAR(50) NOT NULL,
    data_fabricacao DATE NOT NULL,
    data_validade DATE NOT NULL,
    quantidade_disponivel NUMERIC(12, 3) NOT NULL DEFAULT 0,
    status VARCHAR(30) NOT NULL
);
CREATE TABLE paciente (
    id_paciente SERIAL PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    cpf VARCHAR(14) NOT NULL UNIQUE,
    data_nascimento DATE
);
CREATE TABLE pac_telefone (
    id_telefone SERIAL PRIMARY KEY,
    id_paciente INT NOT NULL REFERENCES paciente(id_paciente),
    telefone VARCHAR(20) NOT NULL,
    tipo VARCHAR(30)
);
CREATE TABLE pac_endereco (
    id_endereco SERIAL PRIMARY KEY,
    id_paciente INT NOT NULL REFERENCES paciente(id_paciente),
    logradouro VARCHAR(150) NOT NULL,
    numero VARCHAR(20),
    bairro VARCHAR(80),
    cidade VARCHAR(80) NOT NULL,
    estado CHAR(2) NOT NULL,
    cep VARCHAR(10)
);
CREATE TABLE prescritor (
    id_prescritor SERIAL PRIMARY KEY,
    crm VARCHAR(30) NOT NULL UNIQUE,
    nome_prescritor VARCHAR(150) NOT NULL,
    especialidade VARCHAR(100)
);
CREATE TABLE formula (
    id_formula SERIAL PRIMARY KEY,
    nome_formula VARCHAR(120) NOT NULL,
    posologia TEXT,
    modo_uso TEXT,
    validade_dias INT NOT NULL
);
CREATE TABLE formula_mp (
    id_formula INT NOT NULL REFERENCES formula(id_formula),
    id_materia_prima INT NOT NULL REFERENCES materia_prima(id_materia_prima),
    quantidade_necessaria NUMERIC(12, 3) NOT NULL,
    PRIMARY KEY (id_formula, id_materia_prima)
);
CREATE TABLE pedido (
    id_pedido SERIAL PRIMARY KEY,
    id_paciente INT NOT NULL REFERENCES paciente(id_paciente),
    id_formula INT NOT NULL REFERENCES formula(id_formula),
    id_prescritor INT NOT NULL REFERENCES prescritor(id_prescritor),
    data_pedido TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status_manipulacao VARCHAR(40) NOT NULL
);
CREATE TABLE pedido_lote (
    id_pedido INT NOT NULL REFERENCES pedido(id_pedido),
    id_lote INT NOT NULL REFERENCES lote(id_lote),
    quantidade_utilizada NUMERIC(12, 3) NOT NULL,
    PRIMARY KEY (id_pedido, id_lote)
);
CREATE TABLE etiqueta (
    id_etiqueta SERIAL PRIMARY KEY,
    id_pedido INT NOT NULL REFERENCES pedido(id_pedido),
    data_emissao TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    data_validade_produto DATE NOT NULL,
    codigo_rastreio VARCHAR(60) NOT NULL UNIQUE,
    observacoes_tecnicas TEXT
);