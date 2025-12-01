-- DDL Script: TransLog_schema.sql
-- MySQL syntax (adjust types if using Postgres)
CREATE DATABASE IF NOT EXISTS translog;
USE translog;

-- Tables (simplified)
CREATE TABLE ENDERECO (
  endereco_id INT PRIMARY KEY AUTO_INCREMENT,
  cep VARCHAR(12),
  rua VARCHAR(150),
  numero VARCHAR(15),
  complemento VARCHAR(60),
  bairro VARCHAR(80),
  cidade VARCHAR(100),
  estado VARCHAR(50),
  pais VARCHAR(50)
);

CREATE TABLE CLIENTE (
  cliente_id INT PRIMARY KEY AUTO_INCREMENT,
  nome_razao_social VARCHAR(150) NOT NULL,
  tipo_pessoa CHAR(2) NOT NULL,
  cpf_cnpj VARCHAR(20),
  telefone VARCHAR(30),
  email VARCHAR(100),
  endereco_id INT,
  contato_principal VARCHAR(100),
  FOREIGN KEY (endereco_id) REFERENCES ENDERECO(endereco_id)
);

CREATE TABLE SKU (
  sku_id INT PRIMARY KEY AUTO_INCREMENT,
  codigo_sku VARCHAR(50) UNIQUE NOT NULL,
  descricao VARCHAR(200),
  dim_lxaxp VARCHAR(60),
  unidade_medida VARCHAR(10)
);

CREATE TABLE DEPOSITO (
  deposito_id INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(120),
  endereco_id INT,
  responsavel VARCHAR(100),
  FOREIGN KEY (endereco_id) REFERENCES ENDERECO(endereco_id)
);

CREATE TABLE LOCALIZACAO (
  localizacao_id INT PRIMARY KEY AUTO_INCREMENT,
  deposito_id INT NOT NULL,
  setor VARCHAR(50),
  corredor VARCHAR(50),
  prateleira VARCHAR(50),
  FOREIGN KEY (deposito_id) REFERENCES DEPOSITO(deposito_id)
);

CREATE TABLE INVENTARIO (
  inventario_id INT PRIMARY KEY AUTO_INCREMENT,
  sku_id INT NOT NULL,
  deposito_id INT NOT NULL,
  localizacao_id INT,
  quantidade_disponivel INT NOT NULL,
  lote VARCHAR(60),
  data_validade DATE,
  FOREIGN KEY (sku_id) REFERENCES SKU(sku_id),
  FOREIGN KEY (deposito_id) REFERENCES DEPOSITO(deposito_id),
  FOREIGN KEY (localizacao_id) REFERENCES LOCALIZACAO(localizacao_id)
);

CREATE TABLE PEDIDO_TRANSPORTE (
  pedido_id INT PRIMARY KEY AUTO_INCREMENT,
  codigo_pedido VARCHAR(30) UNIQUE NOT NULL,
  cliente_remetente_id INT NOT NULL,
  cliente_destinatario_id INT NOT NULL,
  tipo_servico VARCHAR(20),
  peso_bruto DECIMAL(12,3),
  volume DECIMAL(12,3),
  status_pedido VARCHAR(30),
  data_criacao TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  data_agendamento_coleta DATETIME,
  FOREIGN KEY (cliente_remetente_id) REFERENCES CLIENTE(cliente_id),
  FOREIGN KEY (cliente_destinatario_id) REFERENCES CLIENTE(cliente_id)
);

CREATE TABLE ITEM_REMESSA (
  item_id INT PRIMARY KEY AUTO_INCREMENT,
  pedido_id INT NOT NULL,
  sku_id INT NOT NULL,
  quantidade INT NOT NULL,
  peso_unitario DECIMAL(10,3),
  lote VARCHAR(50),
  FOREIGN KEY (pedido_id) REFERENCES PEDIDO_TRANSPORTE(pedido_id),
  FOREIGN KEY (sku_id) REFERENCES SKU(sku_id)
);

CREATE TABLE UNIDADE_CARGA (
  unidade_id INT PRIMARY KEY AUTO_INCREMENT,
  codigo_unidade VARCHAR(50) UNIQUE NOT NULL,
  pedido_id INT NOT NULL,
  capacidade_kg DECIMAL(12,3),
  peso_total DECIMAL(12,3),
  FOREIGN KEY (pedido_id) REFERENCES PEDIDO_TRANSPORTE(pedido_id)
);

CREATE TABLE VEICULO (
  veiculo_id INT PRIMARY KEY AUTO_INCREMENT,
  placa VARCHAR(15) UNIQUE NOT NULL,
  vin VARCHAR(50),
  capacidade_kg DECIMAL(12,3),
  capacidade_volume DECIMAL(12,3),
  status_veiculo VARCHAR(30)
);

CREATE TABLE MOTORISTA (
  motorista_id INT PRIMARY KEY AUTO_INCREMENT,
  nome VARCHAR(120),
  cnh_numero VARCHAR(50),
  categoria_cnh VARCHAR(10),
  telefone VARCHAR(30),
  disponibilidade VARCHAR(30)
);

CREATE TABLE ROTEIRO (
  roteiro_id INT PRIMARY KEY AUTO_INCREMENT,
  veiculo_id INT NOT NULL,
  motorista_id INT NOT NULL,
  data_saida_prevista DATETIME,
  status_roteiro VARCHAR(30),
  FOREIGN KEY (veiculo_id) REFERENCES VEICULO(veiculo_id),
  FOREIGN KEY (motorista_id) REFERENCES MOTORISTA(motorista_id)
);

CREATE TABLE CHECKPOINT (
  checkpoint_id INT PRIMARY KEY AUTO_INCREMENT,
  roteiro_id INT NOT NULL,
  pedido_id INT,
  timestamp DATETIME NOT NULL,
  latitude DECIMAL(10,7),
  longitude DECIMAL(10,7),
  status VARCHAR(40),
  observacao TEXT,
  FOREIGN KEY (roteiro_id) REFERENCES ROTEIRO(roteiro_id),
  FOREIGN KEY (pedido_id) REFERENCES PEDIDO_TRANSPORTE(pedido_id)
);

CREATE TABLE DOCUMENTO_TRANSPORTE (
  documento_id INT PRIMARY KEY AUTO_INCREMENT,
  pedido_id INT NOT NULL,
  tipo_documento VARCHAR(30),
  numero_documento VARCHAR(60),
  arquivo_path VARCHAR(255),
  data_emissao DATE,
  FOREIGN KEY (pedido_id) REFERENCES PEDIDO_TRANSPORTE(pedido_id)
);

CREATE TABLE OCORRENCIA (
  ocorrencia_id INT PRIMARY KEY AUTO_INCREMENT,
  pedido_id INT NOT NULL,
  timestamp DATETIME,
  tipo_ocorrencia VARCHAR(50),
  descricao TEXT,
  foto_evidencia_path VARCHAR(255),
  FOREIGN KEY (pedido_id) REFERENCES PEDIDO_TRANSPORTE(pedido_id)
);

CREATE TABLE FATURA (
  fatura_id INT PRIMARY KEY AUTO_INCREMENT,
  pedido_id INT NOT NULL,
  valor_total DECIMAL(12,2),
  data_emissao DATE,
  status_pagamento VARCHAR(30),
  FOREIGN KEY (pedido_id) REFERENCES PEDIDO_TRANSPORTE(pedido_id)
);

CREATE TABLE FORNECEDOR (
  fornecedor_id INT PRIMARY KEY AUTO_INCREMENT,
  nome_razao_social VARCHAR(150),
  cnpj VARCHAR(20),
  contato VARCHAR(100),
  endereco_id INT,
  FOREIGN KEY (endereco_id) REFERENCES ENDERECO(endereco_id)
);

CREATE TABLE MANUTENCAO_FROTA (
  manutencao_id INT PRIMARY KEY AUTO_INCREMENT,
  veiculo_id INT NOT NULL,
  data_manutencao DATE,
  tipo_servico VARCHAR(100),
  custo DECIMAL(12,2),
  fornecedor_id INT,
  FOREIGN KEY (veiculo_id) REFERENCES VEICULO(veiculo_id),
  FOREIGN KEY (fornecedor_id) REFERENCES FORNECEDOR(fornecedor_id)
);
