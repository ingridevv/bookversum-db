# 📚 BookVersum: Sistema de Livraria

Modelagem do banco de dados para sistema simplificado de gestão de pedidos e clientes da livraria **BookVersum**.

### 🎯 **Objetivo**: A finalidade principal da proposta é modelar e normalizar o banco de dados para eliminação redundância e prevenir anomalia de dados (operaçoes CRUD).

## ⚠️ Contextualização do Problema: Redundância

No modelo inicial, a criação das tabelas livros, clientes, pedidos utilizava uma única tabela que mesclava informações. 
- **Redundância:** Dados do livro (titulo, autor) e cliente repetidos em cada linha do pedido.
- **Anomalias:** impossibilidade de cadastro de livros de forma consistente ou registro de clientes sem pedido ativo. 

## ✅ Solução: Normalização
- O modelo refatorado utiliza quatro tabela relacionadas que elimina redundâncias e garante a **integridade referencial** dos dados.


### **Modelo Entidade-Relacionamento (MER)**

| Tabela | Conteúdo | Chave Primária (PK) | Relacionamentos (FK) |
| :--- | :--- | :--- | :--- |
| **`clientes`** | Informações da Pessoa (Nome, Email). | `cliente_id` | - |
| **`livros`** | Informações do Produto (Título, Autor, Preço). | `livro_id` | - |
| **`pedidos`** | Informações da Compra (Data). | `pedido_id` | `cliente_id` (FK para `clientes`) |
| **`itens_pedido`** | Detalhes do Pedido (Quais livros, Quantidade, Preço de Compra). | `(pedido_id, livro_id)` | `pedido_id` (FK para `pedidos`), `livro_id` (FK para `livros`) |

O uso da tabela **`itens_pedido`** é crucial, pois resolve a relação N:N (Muitos para Muitos) entre Livros e Pedidos.

## 🚀 Como rodar o projeto?

### Pré-requisitos:

Dispor de um Sistema de Gerenciamento de Banco de Dados (SGBD) compatível com SQL (ex: **PostgreSQL**)

### 1. Inicializar um Banco de Dados vazio
- Criar um novo banco de dados vazio (ex: `bookversum_db`).
- Executar o script **bookversum_setup.sql** na ordem;

### 2. Executar as consultas demonstrativas

- Use o arquivo **`sample_queries.sql`**, que utiliza o comando `INNER JOIN` para reunir as informações separadas.


```sql
-- Query 1: Detalhes Completos de Todos os Pedidos
SELECT 
    p.pedido_id,
    c.nome AS cliente_nome,
    l.titulo AS livro_titulo,
    ip.quantidade,
    ip.preco_unitario AS preco_compra
FROM pedidos p
INNER JOIN clientes c ON p.cliente_id = c.cliente_id
INNER JOIN itens_pedido ip ON p.pedido_id = ip.pedido_id
INNER JOIN livros l ON ip.livro_id = l.livro_id;
```

```sql
-- Query 2: Valor total de cada pedido
SELECT
    p.pedido_id,
    SUM(ip.quantidade * ip.preco_unitario) AS valor_total
FROM
    pedidos p
INNER JOIN
    itens_pedido ip ON p.pedido_id = ip.pedido_id
GROUP BY
    p.pedido_id;
```

```sql
-- Query 3: Valor total das vendas
SELECT
    SUM(quantidade * preco_unitario) AS total_geral_vendas
FROM
    itens_pedido;
```


## 💙 Contribuição e Agradecimento
- Contribua para o projeto com a abertura de issues e pull requests.

Obrigada por conferir o projeto!