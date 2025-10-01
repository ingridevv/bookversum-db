-- #######################################################################
-- # ARQUIVO: bookversum_setup.sql
-- # DESCRIÇÃO: Script de criação e inserção de dados para o sistema BookVersum.
-- #######################################################################

-- 1. LIMPEZA (Garantir que as tabelas não existam antes de criar)

DROP TABLE IF EXISTS itens_pedido;
DROP TABLE IF EXISTS pedidos;
DROP TABLE IF EXISTS livros;
DROP TABLE IF EXISTS clientes;

-- 2. CRIAÇÃO DAS TABELAS (Normalizadas)

-- ===============================
-- Tabela: livros
-- Armazena informações sobre os livros disponíveis
-- ===============================
CREATE TABLE livros (
    livro_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    titulo VARCHAR(100) NOT NULL,
    autor VARCHAR(100) NOT NULL,
    preco NUMERIC(10,2) NOT NULL,
    estoque INT NOT NULL,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Inserção de livros
INSERT INTO livros (titulo, autor, preco, estoque) VALUES
('A Mind for Numbers', 'Barbara Oakley', 82.68, 100),
('Atomic Habits', 'James Clear', 122.21, 60),
('12 Rules for Life', 'Jordan B Peterson', 83.05, 56),
('Can''t Hurt Me', 'David Goggins', 170.54, 120),
('The Mountain is You', 'Brianna Wiest', 604.21, 84);

-- ===============================
-- Tabela: clientes
-- Armazena informações dos clientes
-- ===============================
CREATE TABLE clientes (
    cliente_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Inserção de clientes
INSERT INTO clientes (nome, email) VALUES 
('Ana Clara Marquez', 'ana.clara@outlook.com'),
('Leslie Jordao', 'leslie.jordao@gmail.com'),
('Marcos Friedmann', 'friedmann.marcos@hotmail.com'),
('Richard Wright', 'richard.wright@gmail.com'),
('Lu Germano', 'lu.germano@gmail.com');

-- ===============================
-- Tabela: pedidos
-- Armazena os pedidos realizados pelos clientes
-- ===============================
CREATE TABLE pedidos (
    pedido_id INT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    cliente_id INT NOT NULL REFERENCES clientes(cliente_id),
    pedido_data DATE NOT NULL,
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    atualizado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Exemplo de inserção de pedidos
INSERT INTO pedidos (cliente_id, pedido_data) VALUES
(1, '2025-10-01'),
(2, '2025-09-22'),
(3, '2025-08-15');


-- ===============================
-- Tabela: itens_pedido
-- Relaciona livros e pedidos (normalizada)
-- ===============================
CREATE TABLE itens_pedido (
    pedido_id INT NOT NULL REFERENCES pedidos(pedido_id),
    livro_id INT NOT NULL REFERENCES livros(livro_id),
    quantidade INT NOT NULL CHECK (quantidade > 0),
    preco_unitario NUMERIC(10,2) NOT NULL,
    PRIMARY KEY (pedido_id, livro_id)
);

-- Inserção de itens para cada pedido
INSERT INTO itens_pedido (pedido_id, livro_id, quantidade, preco_unitario) VALUES
(1, 1, 2, 82.68),  -- Pedido 1: 2x "A Mind for Numbers"
(1, 2, 1, 122.21), -- Pedido 1: 1x "Atomic Habits"
(2, 3, 2, 83.05),  -- Pedido 2: 2x "12 Rules for Life"
(3, 4, 1, 170.54); -- Pedido 3: 1x "Can't Hurt Me"
