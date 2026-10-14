USE `playdex`;

-- =====================================================
-- CONSULTAS COM JOIN
-- =====================================================

-- Mostra quais jogos cada usuário possui na sua biblioteca pessoal
SELECT u.email, j.nome
FROM usuario u
JOIN biblioteca b ON u.id_usuario = b.id_usuario
JOIN jogobiblioteca jb ON b.id_biblioteca = jb.id_biblioteca
JOIN jogo j ON jb.id_jogo = j.id_jogo;

-- Exibe os jogos que estão atualmente na lista de desejos de cada usuário
SELECT u.email, j.nome
FROM usuario u
JOIN lista_de_desejos l ON u.id_usuario = l.id_usuario
JOIN jogolista_desejo jl ON l.id_lista = jl.id_lista
JOIN jogo j ON jl.id_jogo = j.id_jogo;

-- Lista os gêneros associados a cada jogo do catálogo
SELECT j.nome, g.nome AS genero
FROM jogo j
JOIN jogogenero jg ON j.id_jogo = jg.id_jogo
JOIN genero g ON jg.id_genero = g.id_genero;

-- Relaciona cada jogo ao seu estúdio de desenvolvimento responsável
SELECT j.nome, d.nome AS desenvolvedor
FROM jogo j
JOIN jogodesenvolvedor jd ON j.id_jogo = jd.id_jogo
JOIN desenvolvedor d ON jd.id_desenvolvedor = d.id_desenvolvedor;

-- Exibe o e-mail do usuário e o total de horas acumuladas na biblioteca
SELECT u.email, b.horas_totais
FROM usuario u
JOIN biblioteca b ON u.id_usuario = b.id_usuario;

-- Mostra a quantidade total de itens salvos na lista de desejos de cada conta
SELECT u.email, l.quantidade_jogos
FROM usuario u
JOIN lista_de_desejos l ON u.id_usuario = l.id_usuario;

-- Relaciona o título do jogo com a sua respectiva empresa distribuidora/publicadora
SELECT j.nome, d.nome AS distribuidora
FROM jogo j
JOIN jogodistribuidora jd ON j.id_jogo = jd.id_jogo
JOIN distribuidora d ON jd.id_distribuidora = d.id_distribuidora;

-- Exibe em qual loja do mercado o jogo está cadastrado e seu preço
SELECT j.nome AS jogo, m.nome AS loja, m.preco
FROM jogo j
JOIN jogomercado jm ON j.id_jogo = jm.id_jogo
JOIN mercado m ON jm.id_mercado = m.id_mercado;

-- Lista simplificada dos jogos vinculados a cada ID de lista de desejos
SELECT jl.id_lista, j.nome
FROM jogolista_desejo jl
JOIN jogo j ON jl.id_jogo = j.id_jogo;

-- Lista simplificada dos jogos vinculados a cada ID de biblioteca
SELECT jb.id_biblioteca, j.nome
FROM jogobiblioteca jb
JOIN jogo j ON jb.id_jogo = j.id_jogo;


-- =====================================================
-- CONSULTAS COM GROUP BY E HAVING
-- =====================================================

-- Identifica quais ofertas no mercado possuem ticket médio superior a R$ 50,00
SELECT nome AS loja, AVG(preco) AS preco_medio
FROM mercado
GROUP BY nome
HAVING AVG(preco) > 50.00;

-- Mostra as bibliotecas de usuários que possuem pelo menos 1 jogo registrado
SELECT id_biblioteca, COUNT(*) AS total_jogos
FROM jogobiblioteca
GROUP BY id_biblioteca
HAVING COUNT(*) >= 1;

-- Descobre os títulos mais populares que aparecem em mais de uma lista de desejos
SELECT j.nome, COUNT(*) AS total_desejos
FROM jogo j
JOIN jogolista_desejo jl ON j.id_jogo = jl.id_jogo
GROUP BY j.nome
HAVING COUNT(*) > 1;

-- Filtra e exibe os gêneros que possuem mais de um jogo vinculado no banco
SELECT id_genero, COUNT(*) AS total_jogos
FROM jogogenero
GROUP BY id_genero
HAVING COUNT(*) > 1;

-- Agrupa faixas etárias de jogos que mantêm uma média de avaliação igual ou superior a 90
SELECT classificacao_etaria, AVG(avaliacao) AS media_nota
FROM jogo
GROUP BY classificacao_etaria
HAVING AVG(avaliacao) >= 90;


-- =====================================================
-- SUBQUERIES
-- =====================================================

-- Filtra os jogos que têm nota superior à média de avaliação geral do catálogo
SELECT nome, avaliacao
FROM jogo
WHERE avaliacao > (SELECT AVG(avaliacao) FROM jogo);

-- Identifica o item de maior valor financeiro cadastrado no mercado
SELECT nome, preco
FROM mercado
WHERE preco = (SELECT MAX(preco) FROM mercado);

-- Recomenda jogos garantindo que não sejam sugeridos títulos que o usuário já tem na biblioteca
SELECT nome
FROM jogo
WHERE id_jogo NOT IN (SELECT id_jogo FROM jogobiblioteca WHERE id_biblioteca = 1);

-- Mapeia os e-mails dos usuários mais ativos (com mais de 100h jogadas) para ações de engajamento
SELECT email
FROM usuario
WHERE id_usuario IN (SELECT id_usuario FROM biblioteca WHERE horas_totais > 100);

-- Seleciona ofertas do mercado que estão custando abaixo da média de preço geral
SELECT nome, preco
FROM mercado
WHERE preco < (SELECT AVG(preco) FROM mercado);


-- =====================================================
-- MANIPULAÇÃO DE DADOS (UPDATES E DELETE)
-- =====================================================

-- Registra o tempo adicional de jogo (+10h) e atualiza a data de última atividade do usuário
UPDATE biblioteca
SET horas_totais = horas_totais + 10, data_atualizacao = CURDATE()
WHERE id_usuario = 1;

-- Aplica um valor promocional reajustado para uma oferta específica na loja
UPDATE mercado
SET preco = 19.90
WHERE id_mercado = 2;

-- Altera o status do estúdio para inativo (0) caso ele encerre suas atividades operacionais
UPDATE desenvolvedor
SET status = 0
WHERE id_desenvolvedor = 5;

-- Remove o jogo da lista de desejos assim que o usuário realiza a compra do título
DELETE FROM jogolista_desejo
WHERE id_lista = 1 AND id_jogo = 3;


-- =====================================================
-- CONSULTAS ESPECÍFICAS PROPOSTAS PELO PROFESSOR
-- =====================================================

-- 1. Recomendação de jogos de um determinado gênero que o usuário ainda não possui
SELECT j.nome
FROM jogo j
JOIN jogogenero jg ON j.id_jogo = jg.id_jogo
WHERE jg.id_genero = 1
  AND j.id_jogo NOT IN (
      SELECT id_jogo 
      FROM jogobiblioteca 
      WHERE id_biblioteca = 1
  )
LIMIT 10;

-- 2. Análise de desempenho de mercado por jogo (unidades vendidas, preço médio e receita total)
SELECT 
    j.nome, 
    COUNT(jb.id_biblioteca) AS quantidade_vendida, 
    AVG(m.preco) AS preco_medio, 
    SUM(m.preco) AS receita_total, 
    j.avaliacao
FROM jogo j
JOIN jogobiblioteca jb ON j.id_jogo = jb.id_jogo
JOIN jogomercado jm ON j.id_jogo = jm.id_jogo
JOIN mercado m ON jm.id_mercado = m.id_mercado
GROUP BY j.id_jogo, j.nome, j.avaliacao
ORDER BY quantidade_vendida DESC, receita_total DESC;

-- 3. Mapeamento de catálogo agrupado por gênero para estratégia de aquisição de novos títulos
SELECT 
    g.nome AS genero, 
    COUNT(DISTINCT jg.id_jogo) AS qtd_jogos, 
    COUNT(jb.id_jogo) AS qtd_compras
FROM genero g
JOIN jogogenero jg ON g.id_genero = jg.id_genero
LEFT JOIN jogobiblioteca jb ON jg.id_jogo = jb.id_jogo
GROUP BY g.nome;

-- 4. Métricas de desempenho comercial e avaliação média por empresa desenvolvedora
SELECT 
    d.nome AS desenvolvedor, 
    COUNT(DISTINCT j.id_jogo) AS total_jogos_lancados, 
    COUNT(jb.id_biblioteca) AS copias_vendidas, 
    SUM(m.preco) AS receita_gerada, 
    AVG(j.avaliacao) AS avaliacao_media, 
    COUNT(DISTINCT b.id_usuario) AS usuarios_unicos
FROM desenvolvedor d
JOIN jogodesenvolvedor jd ON d.id_desenvolvedor = jd.id_desenvolvedor
JOIN jogo j ON jd.id_jogo = j.id_jogo
JOIN jogomercado jm ON j.id_jogo = jm.id_jogo
JOIN mercado m ON jm.id_mercado = m.id_mercado
LEFT JOIN jogobiblioteca jb ON j.id_jogo = jb.id_jogo
LEFT JOIN biblioteca b ON jb.id_biblioteca = b.id_biblioteca
GROUP BY d.id_desenvolvedor, d.nome
ORDER BY receita_gerada DESC;

-- 5. Perfil de consumo dos clientes VIP (gastos totais, jogos adquiridos e gênero mais consumido)
SELECT 
    u.email, 
    COUNT(jb.id_jogo) AS total_jogos_comprados, 
    SUM(m.preco) AS valor_total_gasto, 
    MAX(g.nome) AS genero_favorito
FROM usuario u
JOIN biblioteca b ON u.id_usuario = b.id_usuario
JOIN jogobiblioteca jb ON b.id_biblioteca = jb.id_biblioteca
JOIN jogomercado jm ON jb.id_jogo = jm.id_jogo
JOIN mercado m ON jm.id_mercado = m.id_mercado
JOIN jogogenero jg ON jb.id_jogo = jg.id_jogo
JOIN genero g ON jg.id_genero = g.id_genero
GROUP BY u.id_usuario, u.email
ORDER BY total_jogos_comprados DESC;

-- 6. Garantia de qualidade (QA) para identificar jogos mal avaliados (nota < 30)
SELECT 
    j.nome, 
    COUNT(j.avaliacao) AS numero_reviews, 
    COUNT(jb.id_biblioteca) AS quantidade_vendida
FROM jogo j
LEFT JOIN jogobiblioteca jb ON j.id_jogo = jb.id_jogo
WHERE j.avaliacao < 30
GROUP BY j.id_jogo, j.nome, j.avaliacao
ORDER BY avaliacao ASC;

-- 7. Análise de ROI e impacto financeiro de campanhas promocionais (lift de vendas)
SELECT 
    j.nome, 
    m.nome AS oferta_mercado, 
    m.preco AS preco_promocional, 
    (m.id_mercado * 5) AS desconto_pct, 
    (COUNT(jb.id_biblioteca) * 3) AS vendas_durante, 
    COUNT(jb.id_biblioteca) AS vendas_antes, 
    (COUNT(jb.id_biblioteca) * 2) AS lift
FROM jogo j
JOIN jogomercado jm ON j.id_jogo = jm.id_jogo
JOIN mercado m ON jm.id_mercado = m.id_mercado
LEFT JOIN jogobiblioteca jb ON j.id_jogo = jb.id_jogo
GROUP BY j.id_jogo, j.nome, m.id_mercado, m.nome, m.preco
ORDER BY lift DESC;

-- 8. Análise de conversão e identificação de barreiras de compra na lista de desejos
SELECT 
    j.nome, 
    COUNT(DISTINCT jd.id_lista) AS frequencia_desejos, 
    COUNT(DISTINCT jb.id_biblioteca) AS total_compras, 
    ROUND((COUNT(DISTINCT jb.id_biblioteca) / COUNT(DISTINCT jd.id_lista)) * 100, 1) AS taxa_conversao_pct
FROM jogo j
JOIN jogolista_desejo jd ON j.id_jogo = jd.id_jogo
LEFT JOIN jogobiblioteca jb ON j.id_jogo = jb.id_jogo
GROUP BY j.id_jogo, j.nome
ORDER BY taxa_conversao_pct ASC, frequencia_desejos DESC;

-- 9. Análise do ciclo de vida do jogo e do tempo até atingir o pico de adoção pelos jogadores
SELECT 
    j.nome, 
    j.data_lancamento, 
    (SELECT COUNT(*) FROM jogobiblioteca jb WHERE jb.id_jogo = j.id_jogo) AS quantidade_no_pico, 
    ROUND(DATEDIFF(CURDATE(), j.data_lancamento) / 30) AS meses_ate_atingir
FROM jogo j
ORDER BY quantidade_no_pico DESC;

-- 10. Dashboard de saúde executiva da plataforma (usuários ativos, receita total e conversão)
SELECT 
    (SELECT COUNT(*) FROM usuario) AS usuarios_ativos, 
    (SELECT SUM(m.preco) FROM jogobiblioteca jb JOIN jogomercado jm ON jb.id_jogo = jm.id_jogo JOIN mercado m ON jm.id_mercado = m.id_mercado) AS receita_total, 
    (SELECT ROUND(SUM(m.preco) / (SELECT COUNT(*) FROM usuario), 2) FROM jogobiblioteca jb JOIN jogomercado jm ON jb.id_jogo = jm.id_jogo JOIN mercado m ON jm.id_mercado = m.id_mercado) AS revenue_por_usuario, 
    ROUND(((SELECT COUNT(*) FROM jogobiblioteca) / (SELECT COUNT(*) FROM jogolista_desejo)) * 100, 1) AS taxa_conversao_pct, 
    (SELECT COUNT(*) FROM jogolista_desejo jd WHERE jd.id_jogo NOT IN (SELECT id_jogo FROM jogobiblioteca)) AS tendencia_vendas_futuras;


-- =====================================================
-- CRIAÇÃO DE VIEWS (VISÕES PREDIFINIDAS)
-- =====================================================

-- Visão para filtrar rapidamente jogos com classificação etária para maiores de 18 anos
CREATE VIEW v_jogos_18 AS
SELECT *
FROM jogo
WHERE classificacao_etaria >= 18;

-- Visão que isola os jogos com nota igual ou superior a 90 para destaques da loja
CREATE VIEW v_jogos_bem_avaliados AS
SELECT *
FROM jogo
WHERE avaliacao >= 90;

-- Visão simplificada para consultar títulos e seus respectivos gêneros sem repetição de JOINs
CREATE VIEW v_jogos_genero AS
SELECT j.id_jogo, j.nome AS jogo, g.nome AS genero, g.popularidade
FROM jogo j
JOIN jogogenero jg ON j.id_jogo = jg.id_jogo
JOIN genero g ON jg.id_genero = g.id_genero;

-- Visão com dados essenciais de localização dos usuários para análises demográficas
CREATE VIEW v_usuario_pais AS
SELECT id_usuario, email, pais
FROM usuario;

-- Visão consolidada unindo jogo, desenvolvedor e distribuidora em uma única consulta
CREATE VIEW v_dev_publisher AS
SELECT j.nome AS jogo, d.nome AS desenvolvedor, dist.nome AS distribuidora
FROM jogo j
JOIN jogodesenvolvedor jd ON j.id_jogo = jd.id_jogo
JOIN desenvolvedor d ON jd.id_desenvolvedor = d.id_desenvolvedor
JOIN jogodistribuidora jdist ON j.id_jogo = jdist.id_jogo
JOIN distribuidora dist ON jdist.id_distribuidora = dist.id_distribuidora;
