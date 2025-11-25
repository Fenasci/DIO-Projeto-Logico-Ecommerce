# Projeto Lógico de Banco de Dados – E-commerce

Este repositório contém a implementação de um **projeto lógico de banco de dados para um cenário de e-commerce**, desenvolvido como parte do desafio de projeto da **DIO – Formação SQL Database Specialist**.

O objetivo é modelar e implementar, em SQL, um esquema relacional que atenda aos requisitos de um e-commerce, incluindo clientes PF/PJ, pedidos, pagamentos, fornecedores, vendedores e controle de entregas.

---

## 🎯 Objetivos do desafio

A partir do modelo conceitual apresentado na formação, foram aplicados os seguintes refinamentos para o cenário de e-commerce:

- **Cliente PJ e PF**  
  - Uma conta de cliente pode ser **Pessoa Física (PF)** ou **Pessoa Jurídica (PJ)**, mas não pode ter as duas informações ao mesmo tempo.

- **Pagamento**  
  - Cada cliente pode ter **mais de uma forma de pagamento cadastrada** (cartão, pix, boleto, transferência).
  - Um pedido pode ser pago com **uma ou mais formas de pagamento**, através de uma tabela de relacionamento.

- **Entrega**  
  - Cada pedido possui um registro de **entrega**, com:
    - **status da entrega** (pendente, em transporte, entregue, devolvido);
    - **código de rastreio**;
    - datas de envio e entrega.

- **Relacionamentos N:N (muitos para muitos)**  
  - Entre **fornecedores e produtos** (um fornecedor fornece vários produtos e um produto pode ter vários fornecedores).  
  - Entre **pedidos e produtos** (itens do pedido).  
  - Entre **pedidos e formas de pagamento** (um pedido pode ser pago com mais de uma forma).

Além disso, o projeto contempla:

- Script SQL de criação do esquema (DDL);  
- Script de inserção de dados para testes (DML);  
- Conjunto de consultas SQL com:
  - `SELECT`
  - `WHERE`
  - expressões com **atributos derivados**
  - `ORDER BY`
  - `GROUP BY` + `HAVING`
  - `JOIN` entre várias tabelas.

---

## 🧱 Modelo lógico – Visão geral

As principais entidades/tabelas do modelo são:

- **`cliente`**  
  Armazena dados gerais do cliente (nome, e-mail, telefone, data de cadastro).

- **`cliente_pf`**  
  Especialização de cliente para **Pessoa Física** (CPF, data de nascimento, sexo).

- **`cliente_pj`**  
  Especialização de cliente para **Pessoa Jurídica** (CNPJ, razão social, inscrição estadual).

- **`endereco`**  
  Endereços associados ao cliente, com tipo (ENTREGA, FATURAMENTO, COBRANCA).

- **`fornecedor`**  
  Cadastro de fornecedores dos produtos.

- **`vendedor`**  
  Cadastro de vendedores que atendem os pedidos.

- **`produto`**  
  Catálogo de produtos (nome, descrição, preço, status ativo/inativo).

- **`estoque`**  
  Controle de estoque dos produtos, com quantidade e localização (ex.: CD-SP, CD-RJ).

- **`fornecedor_produto`**  
  Tabela de relacionamento **N:N** entre fornecedores e produtos, incluindo preço de custo e prazo de entrega.

- **`pedido`**  
  Cabeçalho dos pedidos (cliente, vendedor, data do pedido, status do pedido).

- **`pedido_item`**  
  Itens dos pedidos (produto, quantidade, preço unitário, desconto).

- **`pagamento`**  
  Formas de pagamento cadastradas para cada cliente (tipo, descrição, dados mascarados).

- **`pedido_pagamento`**  
  Tabela de relacionamento **N:N** entre pedidos e formas de pagamento, indicando o valor pago em cada forma.

- **`entrega`**  
  Informações da entrega de cada pedido (status, código de rastreio, datas de envio e entrega).

> A regra de que um cliente não pode ser simultaneamente PF e PJ é representada através da especialização em duas tabelas (`cliente_pf` e `cliente_pj`), e é uma regra de negócio que pode ser reforçada pela aplicação ou por triggers no banco.

---

## 📁 Estrutura do repositório

```text
/
├── Schema_Ecommerce.sql        # Script de criação do banco e das tabelas (DDL)
├── Populate_ecommerce.sql      # Script de inserção de dados de exemplo (DML)
├── Queries_Ecommerce.sql       # Consultas SQL para análise do modelo
└── README.md                   # Documentação do projeto
