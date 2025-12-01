-- queries.sql : sample SELECT queries
USE translog;

-- 1) Listar pedidos agendados com informações do cliente remetente e destinatário
SELECT p.codigo_pedido, p.tipo_servico, p.peso_bruto, p.status_pedido,
  cr.nome_razao_social AS remetente, cd.nome_razao_social AS destinatario,
  p.data_agendamento_coleta
FROM PEDIDO_TRANSPORTE p
JOIN CLIENTE cr ON p.cliente_remetente_id = cr.cliente_id
JOIN CLIENTE cd ON p.cliente_destinatario_id = cd.cliente_id
WHERE p.status_pedido IN ('AGENDADO','AGUARDANDO_COLETA')
ORDER BY p.data_agendamento_coleta DESC;

-- 2) Consulta de inventário com depósito e localização, filtrar por SKU
SELECT i.inventario_id, s.codigo_sku, s.descricao, d.nome AS deposito, l.setor, l.corredor, i.quantidade_disponivel, i.lote, i.data_validade
FROM INVENTARIO i
JOIN SKU s ON i.sku_id = s.sku_id
JOIN DEPOSITO d ON i.deposito_id = d.deposito_id
LEFT JOIN LOCALIZACAO l ON i.localizacao_id = l.localizacao_id
WHERE s.codigo_sku = 'SKU-BOX-100';

-- 3) Relatório rápido: top 5 SKUs por quantidade disponível (desc)
SELECT s.codigo_sku, s.descricao, SUM(i.quantidade_disponivel) AS total_qt
FROM INVENTARIO i
JOIN SKU s ON i.sku_id = s.sku_id
GROUP BY s.sku_id
ORDER BY total_qt DESC
LIMIT 5;

-- 4) Join com checkpoints para rastrear movimentação de um pedido
SELECT p.codigo_pedido, c.timestamp, c.status, c.observacao
FROM PEDIDO_TRANSPORTE p
JOIN CHECKPOINT c ON p.pedido_id = c.pedido_id
WHERE p.codigo_pedido = 'P-1001'
ORDER BY c.timestamp ASC;
