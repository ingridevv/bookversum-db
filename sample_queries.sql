-- #######################################################################
-- # ARQUIVO: sample_queries.sql
-- # DESCRIÇÃO: Consultas de demonstração para o sistema BookVersum.
-- #######################################################################

-- Query 1: Detalhes Completos de Todos os Pedidos
-- Objetivo: Reunir dados de Clientes, Livros e Pedidos em um único relatório.

SELECT
    p.pedido_id,
    p.pedido_data,
    c.nome AS cliente_nome,
    c.email AS cliente_email,
    l.titulo AS livro_titulo,
    ip.quantidade,
    ip.preco_unitario AS preco_compra
FROM
    pedidos p
INNER JOIN
    clientes c ON p.cliente_id = c.cliente_id
INNER JOIN
    itens_pedido ip ON p.pedido_id = ip.pedido_id
INNER JOIN
    livros l ON ip.livro_id = l.livro_id
ORDER BY
    p.pedido_id;

-- Query 2: Valor total de cada pedido?

/*SELECT
    p.pedido_id,
    SUM(ip.quantidade * ip.preco_unitario) AS valor_total
FROM
    pedidos p
INNER JOIN
    itens_pedido ip ON p.pedido_id = ip.pedido_id
GROUP BY
    p.pedido_id;*/

-- Query 3: Valor total das vendas
/*SELECT
    SUM(quantidade * preco_unitario) AS total_geral_vendas
FROM
    itens_pedido;*/
