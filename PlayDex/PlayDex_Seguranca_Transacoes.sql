USE `playdex`;

-- =====================================================
-- SEGURANÇA E CONTROLE DE ACESSO (DCL)
-- =====================================================

-- Perfil 1: Gamer_app (leitura do catálogo/ofertas e manipulação restrita às próprias coleções)
CREATE USER IF NOT EXISTS 'gamer_app'@'localhost' IDENTIFIED BY 'PlayDex@Gamer2025';
GRANT SELECT ON playdex.jogo TO 'gamer_app'@'localhost';
GRANT SELECT ON playdex.genero TO 'gamer_app'@'localhost';
GRANT SELECT ON playdex.desenvolvedor TO 'gamer_app'@'localhost';
GRANT SELECT ON playdex.distribuidora TO 'gamer_app'@'localhost';
GRANT SELECT ON playdex.mercado TO 'gamer_app'@'localhost';
GRANT SELECT ON playdex.jogomercado TO 'gamer_app'@'localhost';
GRANT SELECT ON playdex.promocao TO 'gamer_app'@'localhost';
GRANT SELECT ON playdex.jogogenero TO 'gamer_app'@'localhost';
GRANT SELECT ON playdex.jogodesenvolvedor TO 'gamer_app'@'localhost';
GRANT SELECT ON playdex.jogodistribuidora TO 'gamer_app'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON playdex.jogobiblioteca TO 'gamer_app'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON playdex.jogolista_desejo TO 'gamer_app'@'localhost';
GRANT SELECT, INSERT, UPDATE, DELETE ON playdex.avaliacao TO 'gamer_app'@'localhost';

-- Perfil 2: Analista BI (leitura restrita às tabelas analíticas e VIEWs gerenciais)
CREATE USER IF NOT EXISTS 'analista_bi'@'localhost' IDENTIFIED BY 'PlayDex@Analista2025';
GRANT SELECT ON playdex.jogo TO 'analista_bi'@'localhost';
GRANT SELECT ON playdex.genero TO 'analista_bi'@'localhost';
GRANT SELECT ON playdex.jogobiblioteca TO 'analista_bi'@'localhost';
GRANT SELECT ON playdex.jogolista_desejo TO 'analista_bi'@'localhost';
GRANT SELECT ON playdex.jogomercado TO 'analista_bi'@'localhost';
GRANT SELECT ON playdex.promocao TO 'analista_bi'@'localhost';
GRANT SELECT ON playdex.avaliacao TO 'analista_bi'@'localhost';
GRANT SELECT ON playdex.vw_biblioteca_resumo TO 'analista_bi'@'localhost';
GRANT SELECT ON playdex.vw_avaliacao_jogo TO 'analista_bi'@'localhost';
GRANT SELECT ON playdex.vw_vendas_jogo TO 'analista_bi'@'localhost';
GRANT SELECT ON playdex.vw_desejo_conversao TO 'analista_bi'@'localhost';
GRANT SELECT ON playdex.vw_melhor_preco TO 'analista_bi'@'localhost';

-- Perfil 3: DBA_Administrador (controle total para administração e backup)
CREATE USER IF NOT EXISTS 'dba_admin'@'localhost' IDENTIFIED BY 'PlayDex@DbaMaster2025';
GRANT ALL PRIVILEGES ON playdex.* TO 'dba_admin'@'localhost' WITH GRANT OPTION;

FLUSH PRIVILEGES;

-- Simulação de revogação de acesso: impede exclusão direta de avaliações confirmadas
REVOKE DELETE ON playdex.avaliacao FROM 'gamer_app'@'localhost';
FLUSH PRIVILEGES;

-- Teste de validação (executar na sessão do usuário gamer_app -> gera Error Code: 1142):
-- DELETE FROM playdex.avaliacao WHERE id_avaliacao = 1;


-- =====================================================
-- CONTROLE DE TRANSAÇÕES (TCL - COMMIT / ROLLBACK)
-- =====================================================

-- 1. Simulação de transação de aquisição bem-sucedida (COMMIT)
START TRANSACTION;

INSERT INTO jogobiblioteca (id_jogo, id_biblioteca, id_mercado, data_aquisicao, valor_pago, horas_jogadas)
VALUES (5, 1, 1, CURDATE(), 59.90, 0.00);

UPDATE biblioteca
SET data_atualizacao = CURDATE()
WHERE id_biblioteca = 1;

DELETE FROM jogolista_desejo
WHERE id_lista = 1 AND id_jogo = 5;

COMMIT;

-- 2. Simulação de transação com falha de integridade referencial (ROLLBACK)
START TRANSACTION;

UPDATE biblioteca
SET data_atualizacao = CURDATE()
WHERE id_biblioteca = 2;

-- Falha intencional: id_mercado = 9999 inexistente viola fk_jb_mercado (Error Code: 1452)
-- INSERT INTO jogobiblioteca (id_jogo, id_biblioteca, id_mercado, data_aquisicao, valor_pago, horas_jogadas)
-- VALUES (10, 2, 9999, CURDATE(), 36.99, 0.00);

ROLLBACK;


-- =====================================================
-- OTIMIZAÇÃO DE DESEMPENHO (ÍNDICES E EXPLAIN)
-- =====================================================

-- Análise do plano de execução antes da criação do índice composto
EXPLAIN
SELECT j.nome AS jogo, m.nome AS loja, jm.preco_atual, jm.moeda
FROM jogo j
JOIN jogomercado jm ON jm.id_jogo = j.id_jogo
JOIN mercado m ON m.id_mercado = jm.id_mercado
WHERE jm.ativo = 1
ORDER BY jm.preco_atual ASC;

-- Criação do índice composto para otimizar filtragem por status ativo e ordenação por preço
CREATE INDEX `idx_jogomercado_ativo_preco` ON `jogomercado` (`ativo`, `preco_atual`);

-- Análise do plano de execução após a criação do índice (elimina type: ALL e Using filesort)
EXPLAIN
SELECT j.nome AS jogo, m.nome AS loja, jm.preco_atual, jm.moeda
FROM jogo j
JOIN jogomercado jm FORCE INDEX (idx_jogomercado_ativo_preco) ON jm.id_jogo = j.id_jogo
JOIN mercado m ON m.id_mercado = jm.id_mercado
WHERE jm.ativo = 1
ORDER BY jm.preco_atual ASC;


-- =====================================================
-- ROTINAS DE BACKUP E LOG (REFERÊNCIA CLI)
-- =====================================================

-- Backup Completo (Full) semanal com consistência transacional:
-- mysqldump -u dba_admin -p --single-transaction --routines --triggers playdex > playdex_full_backup.sql

-- Recuperação Point-in-Time (PITR) a partir dos logs binários (log_bin = ROW):
-- mysqlbinlog --stop-datetime="2026-11-22 20:00:00" binlog.000001 | mysql -u dba_admin -p playdex
