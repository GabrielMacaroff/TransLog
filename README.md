# TransLog - SQL Scripts (Mini-mundo)

Este repositório contém scripts SQL para criação, povoamento e manipulação do banco de dados do minimundo *TransLog* (Sistema de Gestão Logística).

## Conteúdo dos arquivos
- `TransLog_schema.sql` : DDL para criação do schema e tabelas (MySQL).  
- `inserts.sql` : Comandos `INSERT` para povoar as tabelas principais com dados de exemplo.  
- `queries.sql` : Quatro consultas `SELECT` demonstrando JOIN, WHERE, GROUP BY, ORDER BY e LIMIT.  
- `updates_and_deletes.sql` : Três exemplos de `UPDATE` e três de `DELETE`.

## Como executar (MySQL / Workbench)
1. Abra o MySQL Workbench ou outro cliente MySQL.  
2. Crie uma conexão com seu servidor local ou remoto.  
3. Abra e execute `TransLog_schema.sql` (isso cria o banco `translog` e as tabelas).  
4. Execute `inserts.sql` para inserir os dados de amostra.  
5. Execute `queries.sql` para testar as consultas.  
6. Execute `updates_and_deletes.sql` para testar operações de DML (cuidado: fazem alterações).

> Observações:
- Se usar PostgreSQL, ajuste a sintaxe de `AUTO_INCREMENT` para `SERIAL` e revisite tipos e constraints.  
- Em ambiente real, remova/decomente comandos de DELETE de exemplo que apaguem dados reais.  
- Scripts são exemplos pedagógicos e não cobrem todas as constraints (ex.: checagens de saldo negativo) que você poderia querer em produção.

## Licença
Use os scripts livremente para fins acadêmicos. Modifique conforme necessário.

