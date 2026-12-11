
CREATE SCHEMA IF NOT EXISTS trabalho_final;
SET search_path TO trabalho_final;
-- Tabela: BAIRRO
CREATE TABLE IF NOT EXISTS bairro (
    id_bairro SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    zona VARCHAR(50) NOT NULL
);
-- Tabela: CIDADAO
CREATE TABLE IF NOT EXISTS cidadao (
    id_cidadao SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    endereco VARCHAR(200) NOT NULL,
    telefone VARCHAR(20) NOT NULL,
    bairro_id INT NOT NULL,
    FOREIGN KEY (bairro_id) REFERENCES bairro(id_bairro)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);
-- Tabela: PONTO_COLETA
CREATE TABLE IF NOT EXISTS ponto_coleta (
    id_ponto SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    endereco VARCHAR(200) NOT NULL,
    tipo VARCHAR(50) NOT NULL,
    bairro_id INT NOT NULL,
    FOREIGN KEY (bairro_id) REFERENCES bairro(id_bairro)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);
-- Tabela: TIPO_MATERIAL
CREATE TABLE IF NOT EXISTS tipo_material (
    id_material SERIAL PRIMARY KEY,
    nome VARCHAR(50) NOT NULL UNIQUE,
    descricao TEXT,
    reciclavel BOOLEAN NOT NULL DEFAULT TRUE,
    decomposicao VARCHAR(50) NOT NULL
);
-- Tabela: EMPRESA_DESTINO
CREATE TABLE IF NOT EXISTS empresa_destino (
    id_empresa SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cnpj VARCHAR(20) NOT NULL UNIQUE,
    endereco VARCHAR(200) NOT NULL,
    contato VARCHAR(100) NOT NULL
);
-- Tabela: VEICULO
CREATE TABLE IF NOT EXISTS veiculo (
    id_veiculo SERIAL PRIMARY KEY,
    placa VARCHAR(10) NOT NULL UNIQUE,
    modelo VARCHAR(50) NOT NULL,
    capacidade DECIMAL(10,2) NOT NULL
);
-- Tabela: COLETA
CREATE TABLE IF NOT EXISTS coleta (
    id_coleta SERIAL PRIMARY KEY,
    data_hora TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    ponto_id INT NOT NULL,
    veiculo_id INT NOT NULL,
    observacoes TEXT,
    FOREIGN KEY (ponto_id) REFERENCES ponto_coleta(id_ponto)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    FOREIGN KEY (veiculo_id) REFERENCES veiculo(id_veiculo)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);
-- Tabela: ITEM_COLETA
CREATE TABLE IF NOT EXISTS item_coleta (
    id_item SERIAL PRIMARY KEY,
    coleta_id INT NOT NULL,
    material_id INT NOT NULL,
    quantidade_kg DECIMAL(10,2) NOT NULL CHECK (quantidade_kg > 0),
    empresa_destino_id INT NOT NULL,
    FOREIGN KEY (coleta_id) REFERENCES coleta(id_coleta)
        ON UPDATE CASCADE
        ON DELETE CASCADE,
    FOREIGN KEY (material_id) REFERENCES tipo_material(id_material)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,
    FOREIGN KEY (empresa_destino_id) REFERENCES empresa_destino(id_empresa)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);
COMMENT ON SCHEMA trabalho_final IS 'Projeto de Gerenciamento de Resíduos Sólidos - Fase 2';
COMMENT ON TABLE bairro IS 'Bairros onde os pontos de coleta estão localizados';
COMMENT ON TABLE cidadao IS 'Cidadãos cadastrados no sistema';
COMMENT ON TABLE ponto_coleta IS 'Pontos de coleta de resíduos da cidade';
COMMENT ON TABLE tipo_material IS 'Tipos de materiais recolhidos para reciclagem';
COMMENT ON TABLE empresa_destino IS 'Empresas que recebem e tratam os resíduos';
COMMENT ON TABLE veiculo IS 'Veículos usados no transporte dos resíduos';
COMMENT ON TABLE coleta IS 'Registro das operações de coleta realizadas';
COMMENT ON TABLE item_coleta IS 'Itens individuais coletados em cada operação';