SET search_path TO trabalho_final;
-- BAIRRO
INSERT INTO bairro (nome, zona) VALUES
('Centro', 'Zona Central'),
('São José', 'Zona Leste'),
('Pedra Branca', 'Zona Sul'),
('Fátima', 'Zona Norte'),
('Santo Antônio', 'Zona Oeste'),
('São Lourenço', 'Zona Leste'),
('Nossa Senhora de Fátima', 'Zona Norte'),
('Industrial', 'Zona Oeste'),
('Universitário', 'Zona Sul'),
('Vila Nova', 'Zona Leste');
-- CIDADÃO
INSERT INTO cidadao (nome, endereco, telefone, bairro_id) VALUES
('Maria da Silva', 'Rua das Flores, 123', '(54) 99999-1234', 1),
('João Santos', 'Av. Principal, 456', '(54) 98888-5678', 2),
('Ana Costa', 'Rua do Parque, 789', '(54) 97777-9012', 3),
('Pedro Oliveira', 'Rua Nova, 321', '(54) 96666-3456', 4),
('Carla Mendes', 'Av. Brasil, 654', '(54) 95555-7890', 5),
('Lucas Pereira', 'Rua das Orquídeas, 111', '(54) 94444-1111', 6),
('Juliana Rocha', 'Av. das Araucárias, 222', '(54) 93333-2222', 7),
('Fernanda Lima', 'Rua da Paz, 333', '(54) 92222-3333', 8),
('Rafael Gomes', 'Rua Universitária, 444', '(54) 91111-4444', 9),
('Beatriz Cardoso', 'Av. dos Imigrantes, 555', '(54) 90000-5555', 10);
-- PONTO_DE_COLETA
INSERT INTO ponto_coleta (nome, endereco, tipo, bairro_id) VALUES
('Praça Central', 'Praça da Matriz, s/n', 'Papel e Papelão', 1),
('Supermercado São José', 'Av. São José, 200', 'Plástico e Metal', 2),
('Escola Estadual', 'Rua das Acácias, 50', 'Vidro', 3),
('Posto de Saúde Fátima', 'Av. Norte, 1000', 'Resíduos Diversos', 4),
('Centro Comercial', 'Rua Comércio, 88', 'Todos os tipos', 1),
('Parque São Lourenço', 'Av. Beira Rio, s/n', 'Papel e Plástico', 6),
('Praça da Igreja', 'Rua Principal, 150', 'Vidro e Metal', 7),
('Entrada da Cidade', 'Av. Industrial, 300', 'Resíduos Diversos', 8),
('Universidade', 'Campus Universitário, bloco A', 'Todos os tipos', 9),
('Vila Nova Centro', 'Rua das Margaridas, 400', 'Orgânico e Recicláveis', 10);
-- TIPO_MATERIAL
INSERT INTO tipo_material (nome, descricao, reciclavel, decomposicao) VALUES
('Papel', 'Papel em geral, jornais e revistas', TRUE, '2 a 6 meses'),
('Plástico', 'Embalagens PET, sacolas, frascos', TRUE, '40 a 200 anos'),
('Vidro', 'Garrafas, copos e frascos de vidro', TRUE, 'Indeterminado'),
('Metal', 'Latas de alumínio, ferro', TRUE, '10 a 300 anos'),
('Orgânico', 'Restos de alimentos, cascas', FALSE, '2 a 6 semanas'),
('Papelão', 'Caixas e embalagens de papelão', TRUE, '2 a 5 meses'),
('Plástico Rígido', 'Baldes, cadeiras, tubos', TRUE, '100 a 400 anos'),
('Tecido', 'Roupas, panos e retalhos', TRUE, '1 a 5 anos'),
('Eletrônico', 'Pilhas, baterias, equipamentos', FALSE, 'Indeterminado'),
('Óleo', 'Óleo de cozinha usado', FALSE, 'Indeterminado');
-- EMPRESA_DESTINO
INSERT INTO empresa_destino (nome, cnpj, endereco, contato) VALUES
('Recicla Cidade Ltda', '12.345.678/0001-99', 'Rua da Indústria, 500 - Distrito Industrial', '(54) 3456-7890'),
('Verde Ambiental', '98.765.432/0001-11', 'Av. Ambiental, 100 - Zona Rural', '(54) 3456-1234'),
('Eco Soluções', '45.678.901/0001-22', 'Rua Reciclagem, 75 - Centro', '(54) 3456-5678'),
('Recicla Sul', '11.222.333/0001-44', 'Av. Sul, 800 - Pedra Branca', '(54) 3456-9012'),
('Metal Reciclo', '55.666.777/0001-55', 'Rua do Ferro, 120 - Industrial', '(54) 3456-3456'),
('Vidro Limpo', '88.999.000/0001-66', 'Av. Oeste, 450 - Santo Antônio', '(54) 3456-7891'),
('Bio Composto', '33.444.555/0001-77', 'Estrada Rural, km 5 - Zona Rural', '(54) 3456-1235'),
('Eletrônico Recicla', '77.888.999/0001-88', 'Rua da Tecnologia, 99 - Industrial', '(54) 3456-5679'),
('Óleo Sustentável', '22.333.444/0001-99', 'Av. Leste, 600 - São José', '(54) 3456-9013'),
('Reutiliza Vida', '66.777.888/0001-00', 'Rua das Flores, 100 - Centro', '(54) 3456-3457');
-- VEICULO 
INSERT INTO veiculo (placa, modelo, capacidade) VALUES
('ABC1D23', 'Caminhão Volvo', 5000.00),
('XYZ9W87', 'Caminhão Mercedes', 4500.00),
('DEF4G56', 'Camionete Fiat', 1500.00),
('GHI7H89', 'Caminhão Volkswagen', 6000.00),
('JKL0J12', 'Van Ford', 1200.00),
('MNO3K45', 'Caminhão Iveco', 5500.00),
('PQR6L78', 'Camionete Chevrolet', 1800.00),
('STU9M01', 'Caminhão Scania', 7000.00),
('VWX2N34', 'Van Renault', 1000.00),
('YZ5O67', 'Caminhão Ford', 4800.00);
-- COLETA
INSERT INTO coleta (data_hora, ponto_id, veiculo_id, observacoes) VALUES
('2026-11-10 08:30:00', 1, 1, 'Coleta matinal no centro da cidade'),
('2026-11-10 09:15:00', 2, 1, 'Grande volume de plástico'),
('2026-11-10 10:00:00', 3, 2, 'Vidro separado corretamente'),
('2026-11-11 08:45:00', 4, 3, 'Resíduos diversos da comunidade'),
('2026-11-11 09:30:00', 5, 1, 'Coleta semanal do centro comercial'),
('2026-11-11 10:15:00', 6, 4, 'Parque com muito papel e plástico'),
('2026-11-12 08:00:00', 7, 2, 'Vidro e metal da região central'),
('2026-11-12 09:00:00', 8, 4, 'Resíduos industriais recicláveis'),
('2026-11-12 10:30:00', 9, 5, 'Campanha de coleta na universidade'),
('2026-11-13 08:15:00', 10, 3, 'Coleta de orgânicos e recicláveis');
-- ITEM_COLETA 
INSERT INTO item_coleta (coleta_id, material_id, quantidade_kg, empresa_destino_id) VALUES
(1, 1, 120.50, 1),
(2, 2, 85.30, 1),
(2, 4, 42.80, 5),
(3, 3, 200.00, 6),
(4, 5, 65.00, 7),
(5, 1, 55.20, 1),
(5, 2, 30.00, 1),
(5, 3, 150.00, 6),
(6, 1, 88.00, 1),
(6, 2, 45.50, 4),
(7, 3, 110.00, 6),
(7, 4, 38.00, 5),
(8, 6, 72.00, 1),
(9, 9, 15.50, 8),
(10, 5, 95.00, 7);
-- 1. Listar todos os bairros
SELECT * FROM bairro ORDER BY nome;
-- 2. Listar todos os cidadãos com seus bairros
SELECT c.nome, c.endereco, b.nome AS bairro 
FROM cidadao c 
JOIN bairro b ON c.bairro_id = b.id_bairro
ORDER BY c.nome;
-- 3. Pontos de coleta por bairro
SELECT p.nome AS ponto, p.tipo, b.nome AS bairro
FROM ponto_coleta p
JOIN bairro b ON p.bairro_id = b.id_bairro
ORDER BY b.nome;
-- 4. Total coletado por tipo de material
SELECT m.nome, SUM(ic.quantidade_kg) AS total_kg
FROM item_coleta ic
JOIN tipo_material m ON ic.material_id = m.id_material
GROUP BY m.nome
ORDER BY total_kg DESC;
-- 5. Coletas realizadas por data e ponto
SELECT c.data_hora, p.nome AS ponto, v.modelo AS veiculo
FROM coleta c
JOIN ponto_coleta p ON c.ponto_id = p.id_ponto
JOIN veiculo v ON c.veiculo_id = v.id_veiculo
ORDER BY c.data_hora;
-- 6. Para onde vai cada resíduo
SELECT m.nome AS material, e.nome AS empresa_destino, 
       SUM(ic.quantidade_kg) AS enviado_kg
FROM item_coleta ic
JOIN tipo_material m ON ic.material_id = m.id_material
JOIN empresa_destino e ON ic.empresa_destino_id = e.id_empresa
GROUP BY m.nome, e.nome
ORDER BY m.nome;