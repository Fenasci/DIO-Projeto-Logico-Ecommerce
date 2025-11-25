CREATE DATABASE IF NOT EXISTS ecommerce;
USE ecommerce;

-- =========================================================
-- TABELA CLIENTE (dados gerais)
-- =========================================================
CREATE TABLE cliente (
    id_cliente INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(150) NOT NULL UNIQUE,
    telefone VARCHAR(20),
    dt_cadastro DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE cliente_pf (
    id_cliente INT PRIMARY KEY,
    cpf CHAR(11) NOT NULL UNIQUE,
    data_nascimento DATE,
    sexo CHAR(1),
    CONSTRAINT fk_cliente_pf_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente)
        ON DELETE CASCADE
);

CREATE TABLE cliente_pj (
    id_cliente INT PRIMARY KEY,
    cnpj CHAR(14) NOT NULL UNIQUE,
    razao_social VARCHAR(150) NOT NULL,
    inscricao_estadual VARCHAR(20),
    CONSTRAINT fk_cliente_pj_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente)
        ON DELETE CASCADE
);

CREATE TABLE endereco (
    id_endereco INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    logradouro VARCHAR(150) NOT NULL,
    numero VARCHAR(10),
    complemento VARCHAR(50),
    bairro VARCHAR(80),
    cidade VARCHAR(80),
    estado CHAR(2),
    cep VARCHAR(10),
    tipo_endereco ENUM('FATURAMENTO','ENTREGA','COBRANCA') DEFAULT 'ENTREGA',
    CONSTRAINT fk_endereco_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente)
        ON DELETE CASCADE
);

CREATE TABLE fornecedor (
    id_fornecedor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cnpj CHAR(14) UNIQUE,
    telefone VARCHAR(20),
    email VARCHAR(150)
);

CREATE TABLE vendedor (
    id_vendedor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) UNIQUE,
    telefone VARCHAR(20),
    email VARCHAR(150)
);

CREATE TABLE produto (
    id_produto INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    descricao TEXT,
    preco DECIMAL(10,2) NOT NULL,
    ativo TINYINT(1) DEFAULT 1
);

CREATE TABLE estoque (
    id_estoque INT AUTO_INCREMENT PRIMARY KEY,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL DEFAULT 0,
    localizacao VARCHAR(50),
    CONSTRAINT fk_estoque_produto
        FOREIGN KEY (id_produto)
        REFERENCES produto(id_produto)
        ON DELETE CASCADE
);

CREATE TABLE fornecedor_produto (
    id_fornecedor INT NOT NULL,
    id_produto INT NOT NULL,
    preco_custo DECIMAL(10,2),
    prazo_entrega_dias INT,
    PRIMARY KEY (id_fornecedor, id_produto),
    CONSTRAINT fk_fp_fornecedor
        FOREIGN KEY (id_fornecedor)
        REFERENCES fornecedor(id_fornecedor)
        ON DELETE CASCADE,
    CONSTRAINT fk_fp_produto
        FOREIGN KEY (id_produto)
        REFERENCES produto(id_produto)
        ON DELETE CASCADE
);

CREATE TABLE pedido (
    id_pedido INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    id_vendedor INT,
    dt_pedido DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status ENUM('ABERTO','PAGO','ENVIADO','ENTREGUE','CANCELADO') DEFAULT 'ABERTO',
    CONSTRAINT fk_pedido_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente),
    CONSTRAINT fk_pedido_vendedor
        FOREIGN KEY (id_vendedor)
        REFERENCES vendedor(id_vendedor)
);

CREATE TABLE pedido_item (
    id_pedido INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10,2) NOT NULL,
    desconto DECIMAL(10,2) DEFAULT 0,
    PRIMARY KEY (id_pedido, id_produto),
    CONSTRAINT fk_pi_pedido
        FOREIGN KEY (id_pedido)
        REFERENCES pedido(id_pedido)
        ON DELETE CASCADE,
    CONSTRAINT fk_pi_produto
        FOREIGN KEY (id_produto)
        REFERENCES produto(id_produto)
);

CREATE TABLE pagamento (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    id_cliente INT NOT NULL,
    tipo ENUM('CARTAO','BOLETO','PIX','TRANSFERENCIA') NOT NULL,
    descricao VARCHAR(100),
    dados_mascara VARCHAR(50),
    ativo TINYINT(1) DEFAULT 1,
    CONSTRAINT fk_pagamento_cliente
        FOREIGN KEY (id_cliente)
        REFERENCES cliente(id_cliente)
        ON DELETE CASCADE
);

CREATE TABLE pedido_pagamento (
    id_pedido INT NOT NULL,
    id_pagamento INT NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    dt_pagamento DATETIME,
    PRIMARY KEY (id_pedido, id_pagamento),
    CONSTRAINT fk_pp_pedido
        FOREIGN KEY (id_pedido)
        REFERENCES pedido(id_pedido)
        ON DELETE CASCADE,
    CONSTRAINT fk_pp_pagamento
        FOREIGN KEY (id_pagamento)
        REFERENCES pagamento(id_pagamento)
);

CREATE TABLE entrega (
    id_entrega INT AUTO_INCREMENT PRIMARY KEY,
    id_pedido INT NOT NULL,
    status_entrega ENUM('PENDENTE','EM_TRANSPORTE','ENTREGUE','DEVOLVIDO') DEFAULT 'PENDENTE',
    codigo_rastreio VARCHAR(50),
    dt_envio DATETIME,
    dt_entrega DATETIME,
    CONSTRAINT fk_entrega_pedido
        FOREIGN KEY (id_pedido)
        REFERENCES pedido(id_pedido)
        ON DELETE CASCADE
);
