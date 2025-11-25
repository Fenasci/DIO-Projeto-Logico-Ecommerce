# Projeto Lógico de Banco de Dados – E-commerce

Este repositório contém a implementação do **projeto lógico de banco de dados para um cenário de e-commerce**, desenvolvido como parte do desafio de projeto da **DIO – Formação SQL Database Specialist**.

O objetivo é modelar e implementar, em SQL, um esquema relacional que atenda aos requisitos de um e-commerce, incluindo clientes PF/PJ, pedidos, pagamentos, fornecedores, vendedores e controle de entregas.

---

## 🎯 Objetivos do desafio

A partir do modelo conceitual apresentado na formação, foram aplicados os seguintes refinamentos:

- **Cliente PJ e PF**  
  - Uma conta de cliente pode ser **Pessoa Física (PF)** ou **Pessoa Jurídica (PJ)**, mas não pode ter as duas informações ao mesmo tempo.

- **Pagamento**  
  - Cada cliente pode ter **mais de uma forma de pagamento cadastrada** (cartão, pix, boleto, transferência).
  - Um pedido pode ser pago com **uma ou mais formas de pagamento**.

- **Entrega**  
  - Cada pedido possui um registro de **entrega**, com **status** e **código de rastreio**.

- **Relacionamentos N:N** (muitos para muitos)  
  - Entre **fornecedores e produtos**.  
  - Entre **pedidos e produtos** (itens do pedido).  
  - Entre **pedidos e formas de pagamento**.

Além da modelagem, o projeto inclui:

- Script SQL de criação do esquema (DDL);
- Script de inserção de dados para testes (DML);
- Conjunto de queries SQL com:
  - `SELECT`
  - `WHERE`
  - Expressões com **atributos derivados**
  - `ORDER BY`
  - `GROUP BY` + `HAVING`
  - `JOIN` entre várias tabelas

---

## 🧱 Modelo lógico – Visão geral

> 🔎 Se quiser, você pode gerar uma imagem do diagrama a partir deste modelo e adicioná-la em `docs/diagram.png`, por exemplo.

### Diagrama conceitual (Mermaid)

Abaixo um diagrama em Mermaid que representa as principais entidades e relacionamentos do modelo lógico:

```mermaid
erDiagram
    CLIENTE ||--o| CLIENTE_PF : "especialização"
    CLIENTE ||--o| CLIENTE_PJ : "especialização"
    CLIENTE ||--o{ ENDERECO : possui
    CLIENTE ||--o{ PAGAMENTO : "possui formas"
    CLIENTE ||--o{ PEDIDO : realiza

    PEDIDO ||--o{ PEDIDO_ITEM : "possui itens"
    PEDIDO ||--o{ PEDIDO_PAGAMENTO : "é pago com"
    PEDIDO ||--o| ENTREGA : "gera"

    PAGAMENTO ||--o{ PEDIDO_PAGAMENTO : "é usado em"
    VENDEDOR ||--o{ PEDIDO : "atende"

    PRODUTO ||--o{ PEDIDO_ITEM : "é vendido em"
    PRODUTO ||--o{ ESTOQUE : "possui estoque"
    PRODUTO ||--o{ FORNECEDOR_PRODUTO : "fornecido por"

    FORNECEDOR ||--o{ FORNECEDOR_PRODUTO : "fornece"

    CLIENTE {
        int id_cliente PK
        varchar nome
        varchar email
        varchar telefone
        datetime dt_cadastro
    }

    CLIENTE_PF {
        int id_cliente PK, FK
        char(11) cpf
        date data_nascimento
        char(1) sexo
    }

    CLIENTE_PJ {
        int id_cliente PK, FK
        char(14) cnpj
        varchar razao_social
        varchar inscricao_estadual
    }

    ENDERECO {
        int id_endereco PK
        int id_cliente FK
        varchar logradouro
        varchar numero
        varchar complemento
        varchar bairro
        varchar cidade
        char(2) estado
        varchar cep
        enum tipo_endereco
    }

    FORNECEDOR {
        int id_fornecedor PK
        varchar nome
        char(14) cnpj
        varchar telefone
        varchar email
    }

    VENDEDOR {
        int id_vendedor PK
        varchar nome
        char(11) cpf
        varchar telefone
        varchar email
    }

    PRODUTO {
        int id_produto PK
        varchar nome
        text descricao
        decimal preco
        tinyint ativo
    }

    ESTOQUE {
        int id_estoque PK
        int id_produto FK
        int quantidade
        varchar localizacao
    }

    FORNECEDOR_PRODUTO {
        int id_fornecedor PK, FK
        int id_produto PK, FK
        decimal preco_custo
        int prazo_entrega_dias
    }

    PEDIDO {
        int id_pedido PK
        int id_cliente FK
        int id_vendedor FK
        datetime dt_pedido
        enum status
    }

    PEDIDO_ITEM {
        int id_pedido PK, FK
        int id_produto PK, FK
        int quantidade
        decimal preco_unitario
        decimal desconto
    }

    PAGAMENTO {
        int id_pagamento PK
        int id_cliente FK
        enum tipo
        varchar descricao
        varchar dados_mascara
        tinyint ativo
    }

    PEDIDO_PAGAMENTO {
        int id_pedido PK, FK
        int id_pagamento PK, FK
        decimal valor
        datetime dt_pagamento
    }

    ENTREGA {
        int id_entrega PK
        int id_pedido FK
        enum status_entrega
        varchar codigo_rastreio
        datetime dt_envio
        datetime dt_entrega
    }
/
├── Schema_Ecommerce.sql   # Script de criação do banco e das tabelas (DDL)
├── Populate_ecommerce.sql     # Script de inserção de dados de exemplo (DML)
├── Queries_Ecommerce.sql         # Consultas SQL para análise do modelo
└── README.md           # Este arquivo
