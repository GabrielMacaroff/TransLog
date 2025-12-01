-- updates_and_deletes.sql : sample UPDATE and DELETE commands
USE translog;

-- UPDATES (3 examples)

-- 1) Atualizar status de um pedido para 'EM_TRANSITO'
UPDATE PEDIDO_TRANSPORTE
SET status_pedido = 'EM_TRANSITO'
WHERE codigo_pedido = 'P-1001';

-- 2) Marcar fatura como PAGO
UPDATE FATURA
SET status_pagamento = 'PAGO', data_emissao = '2025-12-02'
WHERE fatura_id = 1;

-- 3) Atualizar quantidade de inventário após saída de mercadoria (subtrai)
UPDATE INVENTARIO
SET quantidade_disponivel = quantidade_disponivel - 100
WHERE sku_id = 1 AND deposito_id = 1;

-- DELETES (3 examples)

-- 1) Deletar ocorrência inválida (exemplo)
DELETE FROM OCORRENCIA
WHERE ocorrencia_id = 9999; -- não existe, exemplo seguro (não apaga dados reais)

-- 2) Deletar documento temporário
DELETE FROM DOCUMENTO_TRANSPORTE
WHERE numero_documento = 'TEMP-000' ;

-- 3) Deletar unidade de carga cancelada
DELETE FROM UNIDADE_CARGA
WHERE codigo_unidade = 'PLT-CANCELADO' ;
