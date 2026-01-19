# SQL Analytics with PostgreSQL (Docker)

## 📌 Visão Geral
Este projeto demonstra um mini pipeline analítico utilizando **PostgreSQL** (rodando em **Docker**), com foco em fundamentos essenciais de **Engenharia de Dados**:

- Modelagem relacional (tabelas com PK/FK)
- Carga de dados a partir de CSV
- Consultas analíticas em SQL (JOIN, GROUP BY, CTE, Window Functions)
- Criação de *views* para facilitar consumo e padronizar consultas

O dataset simula um cenário de **vendas** com clientes, produtos, pedidos e itens de pedido.

---

## 🧱 Modelo de Dados (Resumo)

**customers** (clientes)  
**products** (produtos)  
**orders** (pedidos) → FK para customers  
**order_items** (itens) → FK para orders e products

As tabelas estão no schema: `de_portfolio`

---

## 🛠️ Tecnologias Utilizadas
- PostgreSQL 16 (Docker)
- SQL
- Docker / Docker CLI

---

## 📂 Estrutura do Projeto

sql-postgres-analytics/  
├── sql/  
│ ├── 01_schema.sql  
│ ├── 02_load.sql  
│ ├── 03_queries.sql  
│ └── 04_views.sql  
├── data/  
│ ├── customers.csv  
│ ├── products.csv  
│ ├── orders.csv  
│ └── order_items.csv  
└── README.md


---

## ✅ Pré-requisitos
- Docker instalado e funcionando

---

## 🚀 Como Executar

### 1) Subir o PostgreSQL no Docker
Na raiz do projeto:

```bash
docker run --name de-postgres \
  -e POSTGRES_PASSWORD=postgres \
  -e POSTGRES_USER=postgres \
  -e POSTGRES_DB=de_portfolio \
  -p 5432:5432 \
  -v "$(pwd)":/workspace \
  -d postgres:16
```

### Se você já tem um container de-postgres rodando, pode pular este passo.


### 2) Entrar no psql dentro do container

Dentro do psql:
```bash
\cd /workspace
\i sql/01_schema.sql
\i sql/02_load.sql
\i sql/03_queries.sql
\i sql/04_views.sql

```

### 🔍 Validações rápidas

Verificar carga de dados
```bash
SELECT COUNT(*) FROM de_portfolio.customers;  
SELECT COUNT(*) FROM de_portfolio.products;  
SELECT COUNT(*) FROM de_portfolio.orders;  
SELECT COUNT(*) FROM de_portfolio.order_items;
```

Consultar a view de totais por pedido
```bash
SELECT * FROM de_portfolio.vw_order_totals ORDER BY order_id;
```

### 📈 Consultas incluídas (03_queries.sql)

Exemplos implementados:

- Receita total (apenas pedidos pagos)
- Receita por dia
- Top produtos por receita
- Receita por cliente com ranking (Window Function)
- Ticket médio por cliente (CTE)


Autor  
Alexandre Martins