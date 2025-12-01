-- inserts.sql : sample data to populate TransLog schema
USE translog;

-- ENDERECO
INSERT INTO ENDERECO (cep, rua, numero, complemento, bairro, cidade, estado, pais) VALUES
('01001-000','Av. Paulista','1000','10º andar','Bela Vista','São Paulo','SP','BR'),
('20010-000','Rua Primeiro de Março','200','Sala 5','Centro','Rio de Janeiro','RJ','BR'),
('30110-000','Av. Afonso Pena','1500','','Centro','Belo Horizonte','MG','BR');

-- CLIENTE
INSERT INTO CLIENTE (nome_razao_social, tipo_pessoa, cpf_cnpj, telefone, email, endereco_id, contato_principal) VALUES
('Loja Bom Preço','PJ','12.345.678/0001-90','(11)99999-0001','contato@bompreco.com',1,'Luciana'),
('Indústria ABC','PJ','98.765.432/0001-11','(21)98888-0002','log@abc.com',2,'Carlos'),
('João Silva','PF','123.456.789-00','(31)97777-0003','joao@gmail.com',3,'João Silva');

-- SKU
INSERT INTO SKU (codigo_sku, descricao, dim_lxaxp, unidade_medida) VALUES
('SKU-RED-001','Parafuso 4x20mm','0.02x0.02x0.02','UN'),
('SKU-BOX-100','Caixa de Papelão 50x30x30','0.50x0.30x0.30','UN'),
('SKU-BAT-01','Bateria AA 1.5V','0.02x0.02x0.05','UN');

-- DEPOSITO
INSERT INTO DEPOSITO (nome, endereco_id, responsavel) VALUES
('Depósito SP',1,'Mateus'),
('Depósito RJ',2,'Rafael');

-- LOCALIZACAO
INSERT INTO LOCALIZACAO (deposito_id, setor, corredor, prateleira) VALUES
(1,'A','01','P1'),
(1,'A','01','P2'),
(2,'B','02','P1');

-- INVENTARIO
INSERT INTO INVENTARIO (sku_id, deposito_id, localizacao_id, quantidade_disponivel, lote, data_validade) VALUES
(1,1,1,500,'L-1001','2026-12-31'),
(2,1,2,120,'L-2001','2027-06-30'),
(3,2,3,1000,'L-3001','2028-01-01');

-- PEDIDO_TRANSPORTE
INSERT INTO PEDIDO_TRANSPORTE (codigo_pedido, cliente_remetente_id, cliente_destinatario_id, tipo_servico, peso_bruto, volume, status_pedido, data_agendamento_coleta) VALUES
('P-1001',1,3,'EXPRESSO',50.5,0.3,'AGENDADO','2025-12-01 09:00:00'),
('P-1002',2,3,'PADRAO',1200.0,5.0,'AGUARDANDO_COLETA',NULL),
('P-1003',1,2,'PADRAO',10.0,0.02,'ENTREGUE','2025-11-28 08:00:00');

-- ITEM_REMESSA
INSERT INTO ITEM_REMESSA (pedido_id, sku_id, quantidade, peso_unitario, lote) VALUES
(1,1,100,0.005,'L-1001'),
(1,2,5,0.5,'L-2001'),
(2,2,1000,0.5,'L-2001'),
(3,3,10,0.02,'L-3001');

-- UNIDADE_CARGA
INSERT INTO UNIDADE_CARGA (codigo_unidade, pedido_id, capacidade_kg, peso_total) VALUES
('PLT-0001',1,500,60.0),
('PLT-0002',2,2000,1200.0);

-- VEICULO
INSERT INTO VEICULO (placa, vin, capacidade_kg, capacidade_volume, status_veiculo) VALUES
('ABC1D23','VIN0001',2000,12.5,'DISPONIVEL'),
('XYZ9K88','VIN0002',1000,8.0,'EM_MANUTENCAO');

-- MOTORISTA
INSERT INTO MOTORISTA (nome, cnh_numero, categoria_cnh, telefone, disponibilidade) VALUES
('Roberto','CNH12345','C','(11)98800-111','DISPONIVEL'),
('Marcia','CNH54321','B','(21)98800-222','DISPONIVEL');

-- ROTEIRO
INSERT INTO ROTEIRO (veiculo_id, motorista_id, data_saida_prevista, status_roteiro) VALUES
(1,1,'2025-12-01 07:00:00','PLANEJADO'),
(1,2,'2025-11-28 06:00:00','CONCLUIDO');

-- CHECKPOINT
INSERT INTO CHECKPOINT (roteiro_id, pedido_id, timestamp, latitude, longitude, status, observacao) VALUES
(1,1,'2025-12-01 09:30:00',-23.5505000,-46.6333000,'SAIU_DEP','Saída do depósito SP'),
(2,3,'2025-11-28 10:00:00',-22.9068000,-43.1729000,'ENTREGUE','Entrega confirmada em Rio');

-- DOCUMENTO_TRANSPORTE
INSERT INTO DOCUMENTO_TRANSPORTE (pedido_id, tipo_documento, numero_documento, arquivo_path, data_emissao) VALUES
(1,'CTE','CTE-1001','/docs/cte-1001.pdf','2025-12-01'),
(3,'POD','POD-1003','/docs/pod-1003.pdf','2025-11-28');

-- OCORRENCIA
INSERT INTO OCORRENCIA (pedido_id, timestamp, tipo_ocorrencia, descricao, foto_evidencia_path) VALUES
(2,'2025-11-29 16:40:00','TENTATIVA_FALHA','Porta fechada na tentativa de entrega.','/evidencias/ocorr-2.jpg');

-- FATURA
INSERT INTO FATURA (pedido_id, valor_total, data_emissao, status_pagamento) VALUES
(1,250.00,'2025-12-01','PENDENTE'),
(2,15000.00,'2025-11-29','PENDENTE');

-- FORNECEDOR
INSERT INTO FORNECEDOR (nome_razao_social, cnpj, contato, endereco_id) VALUES
('Oficina Rápida LTDA','11.222.333/0001-44','contato@oficina.com',2);

-- MANUTENCAO_FROTA
INSERT INTO MANUTENCAO_FROTA (veiculo_id, data_manutencao, tipo_servico, custo, fornecedor_id) VALUES
(2,'2025-11-15','Troca de óleo',500.00,1);
