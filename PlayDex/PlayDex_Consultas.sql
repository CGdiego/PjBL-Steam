USE `playdex`;

-- =====================================================
-- CONSULTAS COM JOIN
-- =====================================================

-- 1. Bibliotecas por usuário: exibe o histórico completo de jogos adquiridos, datas e valores
SELECT u.nome, j.nome AS jogo, jb.data_aquisicao, jb.valor_pago
FROM usuario u
JOIN biblioteca b ON b.id_usuario = u.id_usuario
JOIN jogobiblioteca jb ON jb.id_biblioteca = b.id_biblioteca
JOIN jogo j ON j.id_jogo = jb.id_jogo
ORDER BY u.nome, j.nome;

-- 2. Desejos ainda não adquiridos: alimenta a lista ativa e o motor de recomendação (RN03)
SELECT u.nome, j.nome AS jogo, ld.data_adicao
FROM usuario u
JOIN lista_de_desejos l ON l.id_usuario = u.id_usuario
JOIN jogolista_desejo ld ON ld.id_lista = l.id_lista
JOIN jogo j ON j.id_jogo = ld.id_jogo
WHERE NOT EXISTS (
    SELECT 1
    FROM biblioteca b
    JOIN jogobiblioteca jb ON jb.id_biblioteca = b.id_biblioteca
    WHERE b.id_usuario = u.id_usuario AND jb.id_jogo = j.id_jogo
)
ORDER BY u.nome, ld.posicao;

-- 3. Gêneros do catálogo: viabiliza a navegação e filtragem do catálogo por categorias
SELECT j.nome AS jogo, g.nome AS genero
FROM jogo j
JOIN jogogenero jg ON jg.id_jogo = j.id_jogo
JOIN genero g ON g.id_genero = jg.id_genero
ORDER BY j.nome, g.nome;

-- 4. Créditos de desenvolvimento: permite auditar os estúdios responsáveis e seu status (RN06)
SELECT j.nome AS jogo, d.nome AS desenvolvedor, d.status
FROM jogo j
JOIN jogodesenvolvedor jd ON jd.id_jogo = j.id_jogo
JOIN desenvolvedor d ON d.id_desenvolvedor = jd.id_desenvolvedor
ORDER BY j.nome, d.nome;

-- 5. Horas efetivamente registradas: gera indicadores de engajamento por usuário
SELECT u.nome, COUNT(jb.id_jogo) AS jogos, COALESCE(SUM(jb.horas_jogadas), 0) AS horas
FROM usuario u
LEFT JOIN biblioteca b ON b.id_usuario = u.id_usuario
LEFT JOIN jogobiblioteca jb ON jb.id_biblioteca = b.id_biblioteca
GROUP BY u.id_usuario, u.nome
ORDER BY horas DESC, u.id_usuario;

-- 6. Publicadoras do catálogo: apoia o controle comercial das distribuidoras vinculadas
SELECT j.nome AS jogo, d.nome AS distribuidora, d.status
FROM jogo j
JOIN jogodistribuidora jd ON jd.id_jogo = j.id_jogo
JOIN distribuidora d ON d.id_distribuidora = jd.id_distribuidora
ORDER BY j.nome;

-- 7. Ofertas comparáveis em reais: exibe a vitrine comparativa de preços ativos entre lojas
SELECT j.nome AS jogo, m.nome AS loja, jm.preco_atual, jm.moeda
FROM jogo j
JOIN jogomercado jm ON jm.id_jogo = j.id_jogo
JOIN mercado m ON m.id_mercado = jm.id_mercado
WHERE jm.ativo = 1
ORDER BY j.nome, jm.preco_atual, m.id_mercado;

-- 8. Reviews vinculadas a aquisições: garante que cada avaliação pertence a uma compra real
SELECT j.nome AS jogo, a.nota, a.data_avaliacao
FROM avaliacao a
JOIN jogobiblioteca jb ON jb.id_jogobiblioteca = a.id_jogobiblioteca
JOIN jogo j ON j.id_jogo = jb.id_jogo
ORDER BY a.data_avaliacao, j.id_jogo;

-- 9. Histórico de jogo promocional: permite analisar vigências e descontos aplicados
SELECT j.nome AS jogo, m.nome AS loja, p.inicio, p.fim, p.preco_regular, p.preco_promocional
FROM promocao p
JOIN jogomercado jm ON jm.id_jogomercado = p.id_jogomercado
JOIN jogo j ON j.id_jogo = jm.id_jogo
JOIN mercado m ON m.id_mercado = jm.id_mercado
ORDER BY p.inicio, j.id_jogo;

-- 10. Origem de aquisições: rastreia a loja parceira de cada aquisição para relatórios de conversão
SELECT u.nome, j.nome AS jogo, m.nome AS loja, jb.valor_pago
FROM jogobiblioteca jb
JOIN biblioteca b ON b.id_biblioteca = jb.id_biblioteca
JOIN usuario u ON u.id_usuario = b.id_usuario
JOIN jogo j ON j.id_jogo = jb.id_jogo
JOIN mercado m ON m.id_mercado = jb.id_mercado
ORDER BY u.nome, j.nome;


-- =====================================================
-- CONSULTAS COM GROUP BY E HAVING
-- =====================================================

-- 1. Bibliotecas com oito ou mais jogos: segmenta usuários com acervos consolidados
SELECT b.id_usuario, COUNT(*) AS jogos
FROM biblioteca b
JOIN jogobiblioteca jb ON jb.id_biblioteca = b.id_biblioteca
GROUP BY b.id_usuario
HAVING COUNT(*) >= 8
ORDER BY jogos DESC, b.id_usuario;

-- 2. Desejos pendentes recorrentes: identifica títulos com alta demanda reprimida
SELECT j.id_jogo, j.nome, COUNT(*) AS desejos_pendentes
FROM jogo j
JOIN jogolista_desejo ld ON ld.id_jogo = j.id_jogo
JOIN lista_de_desejos l ON l.id_lista = ld.id_lista
WHERE NOT EXISTS (
    SELECT 1
    FROM biblioteca b
    JOIN jogobiblioteca jb ON jb.id_biblioteca = b.id_biblioteca
    WHERE b.id_usuario = l.id_usuario AND jb.id_jogo = j.id_jogo
)
GROUP BY j.id_jogo, j.nome
HAVING COUNT(*) >= 5
ORDER BY desejos_pendentes DESC, j.id_jogo;

-- 3. Preço mínimo médio por gênero: destaca categorias com maior ticket médio no mercado
SELECT g.id_genero, g.nome, ROUND(AVG(o.menor_preco), 2) AS preco_medio
FROM genero g
JOIN jogogenero jg ON jg.id_genero = g.id_genero
JOIN (
    SELECT id_jogo, MIN(preco_atual) AS menor_preco
    FROM jogomercado
    WHERE ativo = 1
    GROUP BY id_jogo
) o ON o.id_jogo = jg.id_jogo
GROUP BY g.id_genero, g.nome
HAVING AVG(o.menor_preco) > 60
ORDER BY preco_medio DESC, g.id_genero;

-- 4. Jogos com ao menos três aquisições: ranqueia os títulos mais rentáveis e populares
SELECT j.id_jogo, j.nome, COUNT(*) AS copias, SUM(jb.valor_pago) AS receita
FROM jogo j
JOIN jogobiblioteca jb ON jb.id_jogo = j.id_jogo
GROUP BY j.id_jogo, j.nome
HAVING COUNT(*) >= 3
ORDER BY receita DESC, j.id_jogo;

-- 5. Avaliações com amostra mínima: filtra jogos bem avaliados com base estatística mínima (RN03)
SELECT j.id_jogo, j.nome, COUNT(*) AS reviews, ROUND(AVG(a.nota), 2) AS nota_media
FROM jogo j
JOIN jogobiblioteca jb ON jb.id_jogo = j.id_jogo
JOIN avaliacao a ON a.id_jogobiblioteca = jb.id_jogobiblioteca
GROUP BY j.id_jogo, j.nome
HAVING COUNT(*) >= 3 AND AVG(a.nota) >= 7
ORDER BY nota_media DESC, reviews DESC, j.id_jogo;


-- =====================================================
-- SUBQUERIES
-- =====================================================

-- 1. Notas acima da média das reviews: destaca títulos que superam a satisfação média geral
SELECT j.id_jogo, j.nome, AVG(a.nota) AS nota_media
FROM jogo j
JOIN jogobiblioteca jb ON jb.id_jogo = j.id_jogo
JOIN avaliacao a ON a.id_jogobiblioteca = jb.id_jogobiblioteca
GROUP BY j.id_jogo, j.nome
HAVING AVG(a.nota) > (SELECT AVG(nota) FROM avaliacao)
ORDER BY nota_media DESC, j.id_jogo;

-- 2. Ofertas no menor preço global: identifica ofertas ativas de menor preço absoluto
SELECT id_jogo, id_mercado, preco_atual
FROM jogomercado
WHERE ativo = 1
  AND preco_atual = (SELECT MIN(preco_atual) FROM jogomercado WHERE ativo = 1)
ORDER BY id_jogo, id_mercado;

-- 3. Jogos ausentes da biblioteca do usuário: base de filtragem do recomendador (RN03)
SET @usuario = 1;
SET @referencia = '2026-10-28';

SELECT j.id_jogo, j.nome
FROM jogo j
WHERE j.id_jogo NOT IN (
    SELECT jb.id_jogo
    FROM jogobiblioteca jb
    JOIN biblioteca b ON b.id_biblioteca = jb.id_biblioteca
    WHERE b.id_usuario = @usuario
)
  AND j.data_lancamento <= @referencia
ORDER BY j.id_jogo;

-- 4. Usuários com mais de cem horas: identifica jogadores hardcore para segmentação
SELECT id_usuario, nome
FROM usuario
WHERE id_usuario IN (
    SELECT b.id_usuario
    FROM biblioteca b
    JOIN jogobiblioteca jb ON jb.id_biblioteca = b.id_biblioteca
    GROUP BY b.id_usuario
    HAVING SUM(jb.horas_jogadas) > 100
)
ORDER BY id_usuario;

-- 5. Oferta abaixo da média do mesmo jogo: detecta descontos competitivos entre lojas
SELECT jm.id_jogo, jm.id_mercado, jm.preco_atual
FROM jogomercado jm
WHERE jm.ativo = 1
  AND jm.preco_atual < (
      SELECT AVG(o.preco_atual)
      FROM jogomercado o
      WHERE o.id_jogo = jm.id_jogo AND o.ativo = 1
  )
ORDER BY jm.id_jogo, jm.id_mercado;


-- =====================================================
-- CRIAÇÃO DE VIEWS (VISÕES PREDEFINIDAS)
-- =====================================================

-- 1. Resumo dinâmico das bibliotecas (quantidade de jogos, horas totais e valor investido)
CREATE OR REPLACE VIEW vw_biblioteca_resumo AS
SELECT b.id_biblioteca, b.id_usuario,
       COUNT(jb.id_jogo) AS quantidade_jogos,
       COALESCE(SUM(jb.horas_jogadas), 0) AS horas_totais,
       COALESCE(SUM(jb.valor_pago), 0) AS valor_total
FROM biblioteca b
LEFT JOIN jogobiblioteca jb ON jb.id_biblioteca = b.id_biblioteca
GROUP BY b.id_biblioteca, b.id_usuario;

-- 2. Notas médias e quantidade de avaliações por jogo
CREATE OR REPLACE VIEW vw_avaliacao_jogo AS
SELECT j.id_jogo,
       COUNT(a.id_avaliacao) AS reviews,
       AVG(a.nota) AS avaliacao
FROM jogo j
LEFT JOIN jogobiblioteca jb ON jb.id_jogo = j.id_jogo
LEFT JOIN avaliacao a ON a.id_jogobiblioteca = jb.id_jogobiblioteca
GROUP BY j.id_jogo;

-- 3. Aquisições consolidadas, receita bruta e preço médio por jogo
CREATE OR REPLACE VIEW vw_vendas_jogo AS
SELECT j.id_jogo,
       COUNT(jb.id_jogobiblioteca) AS copias,
       COALESCE(SUM(jb.valor_pago), 0) AS receita,
       AVG(jb.valor_pago) AS preco_medio
FROM jogo j
LEFT JOIN jogobiblioteca jb ON jb.id_jogo = j.id_jogo
GROUP BY j.id_jogo;

-- 4. Conversão de itens da lista de desejos em compras efetivas
CREATE OR REPLACE VIEW vw_desejo_conversao AS
SELECT ld.id_jogolista_desejo, ld.id_jogo, l.id_usuario, ld.data_adicao,
       jb.data_aquisicao,
       CASE WHEN jb.data_aquisicao >= ld.data_adicao THEN 1 ELSE 0 END AS convertido
FROM jogolista_desejo ld
JOIN lista_de_desejos l ON l.id_lista = ld.id_lista
LEFT JOIN biblioteca b ON b.id_usuario = l.id_usuario
LEFT JOIN jogobiblioteca jb ON jb.id_biblioteca = b.id_biblioteca AND jb.id_jogo = ld.id_jogo;

-- 5. Menor preço ativo disponível por jogo na vitrine
CREATE OR REPLACE VIEW vw_melhor_preco AS
SELECT j.id_jogo, j.nome, MIN(jm.preco_atual) AS menor_preco
FROM jogo j
LEFT JOIN jogomercado jm ON jm.id_jogo = j.id_jogo AND jm.ativo = 1
GROUP BY j.id_jogo, j.nome;


-- =====================================================
-- MANIPULAÇÃO DE DADOS (UPDATES E DELETE)
-- =====================================================

-- Registra sessão de jogo (+2.5h) na aquisição específica
UPDATE jogobiblioteca
SET horas_jogadas = horas_jogadas + 2.5
WHERE id_jogobiblioteca = 1;

-- Corrige o preço atual de uma oferta específica no mercado
UPDATE jogomercado
SET preco_atual = 29.90
WHERE id_jogomercado = 2;

-- Inativa estúdio que encerrou atividades mantendo o histórico vinculado (RN06)
UPDATE desenvolvedor
SET status = 0
WHERE id_desenvolvedor = 5;

-- Remove oferta inativa de teste sem histórico de aquisições ou campanhas promocionais
DELETE FROM jogomercado
WHERE id_jogomercado = 161
  AND ativo = 0
  AND NOT EXISTS (
      SELECT 1
      FROM jogobiblioteca jb
      WHERE jb.id_jogo = jogomercado.id_jogo AND jb.id_mercado = jogomercado.id_mercado
  )
  AND NOT EXISTS (
      SELECT 1
      FROM promocao p
      WHERE p.id_jogomercado = jogomercado.id_jogomercado
  );


-- =====================================================
-- CONSULTAS ESPECÍFICAS PROPOSTAS PELO PROFESSOR
-- =====================================================

SET @usuario = 1;
SET @referencia = '2026-10-28';
SET @inicio = '2026-01-01';
SET @fim = '2026-10-28';
SET @min_desejos = 5;
SET @limite_conversao = 30;

-- P01. Recomendação por gênero: 10 jogos dos gêneros favoritos do usuário que ele NÃO possui
WITH frequencia AS (
    SELECT jg.id_genero, COUNT(*) AS jogos
    FROM biblioteca b
    JOIN jogobiblioteca jb ON jb.id_biblioteca = b.id_biblioteca
    JOIN jogogenero jg ON jg.id_jogo = jb.id_jogo
    WHERE b.id_usuario = @usuario
    GROUP BY jg.id_genero
),
favoritos AS (
    SELECT id_genero
    FROM frequencia
    WHERE jogos = (SELECT MAX(jogos) FROM frequencia)
)
SELECT j.id_jogo, j.nome, a.avaliacao
FROM jogo j
LEFT JOIN vw_avaliacao_jogo a ON a.id_jogo = j.id_jogo
WHERE j.data_lancamento <= @referencia
  AND EXISTS (
      SELECT 1
      FROM jogogenero jg
      JOIN favoritos f ON f.id_genero = jg.id_genero
      WHERE jg.id_jogo = j.id_jogo
  )
  AND NOT EXISTS (
      SELECT 1
      FROM biblioteca b
      JOIN jogobiblioteca jb ON jb.id_biblioteca = b.id_biblioteca
      WHERE b.id_usuario = @usuario AND jb.id_jogo = j.id_jogo
  )
ORDER BY a.avaliacao DESC, a.reviews DESC, j.id_jogo
LIMIT 10;

-- P02. Jogos mais vendidos: ranking no período com quantidade, receita, preço médio e avaliação
SELECT j.id_jogo, j.nome, COUNT(*) AS quantidade, SUM(jb.valor_pago) AS receita,
       ROUND(AVG(jb.valor_pago), 2) AS preco_medio, a.avaliacao
FROM jogobiblioteca jb
JOIN jogo j ON j.id_jogo = jb.id_jogo
LEFT JOIN vw_avaliacao_jogo a ON a.id_jogo = j.id_jogo
WHERE jb.data_aquisicao BETWEEN @inicio AND @fim
GROUP BY j.id_jogo, j.nome, a.avaliacao
ORDER BY quantidade DESC, receita DESC, j.id_jogo;

-- P03. Distribuição por gênero: quantidade de jogos no catálogo vs. quantidade de compras
SELECT g.id_genero, g.nome, COUNT(jg.id_jogo) AS quantidade_jogos,
       COALESCE(SUM(v.copias), 0) AS quantidade_compras
FROM genero g
LEFT JOIN jogogenero jg ON jg.id_genero = g.id_genero
LEFT JOIN vw_vendas_jogo v ON v.id_jogo = jg.id_jogo
GROUP BY g.id_genero, g.nome
ORDER BY quantidade_compras DESC, g.id_genero;

-- P04. Desempenho developers: jogos, cópias, receita, avaliação média e usuários únicos
SELECT d.id_desenvolvedor, d.nome, COUNT(jd.id_jogo) AS jogos,
       COALESCE(SUM(v.copias), 0) AS copias, COALESCE(SUM(v.receita), 0) AS receita,
       ROUND(AVG(a.avaliacao), 2) AS avaliacao_media,
       (
           SELECT COUNT(DISTINCT b.id_usuario)
           FROM jogodesenvolvedor dx
           JOIN jogobiblioteca jb ON jb.id_jogo = dx.id_jogo
           JOIN biblioteca b ON b.id_biblioteca = jb.id_biblioteca
           WHERE dx.id_desenvolvedor = d.id_desenvolvedor
       ) AS usuarios_unicos
FROM desenvolvedor d
LEFT JOIN jogodesenvolvedor jd ON jd.id_desenvolvedor = d.id_desenvolvedor
LEFT JOIN vw_vendas_jogo v ON v.id_jogo = jd.id_jogo
LEFT JOIN vw_avaliacao_jogo a ON a.id_jogo = jd.id_jogo
GROUP BY d.id_desenvolvedor, d.nome
ORDER BY receita DESC, d.id_desenvolvedor;

-- P05. Hardcore gamers: ranking de usuários com mais jogos, valor total e gênero favorito
WITH freq AS (
    SELECT b.id_usuario, g.id_genero, g.nome, COUNT(*) AS n
    FROM biblioteca b
    JOIN jogobiblioteca jb ON jb.id_biblioteca = b.id_biblioteca
    JOIN jogogenero jg ON jg.id_jogo = jb.id_jogo
    JOIN genero g ON g.id_genero = jg.id_genero
    GROUP BY b.id_usuario, g.id_genero, g.nome
),
favoritos AS (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY id_usuario ORDER BY n DESC, id_genero) AS ordem
    FROM freq
)
SELECT u.id_usuario, u.nome, r.quantidade_jogos, r.valor_total, f.nome AS genero_favorito
FROM usuario u
JOIN vw_biblioteca_resumo r ON r.id_usuario = u.id_usuario
LEFT JOIN favoritos f ON f.id_usuario = u.id_usuario AND f.ordem = 1
ORDER BY r.quantidade_jogos DESC, r.valor_total DESC, u.id_usuario;

-- P06. Jogos mal avaliados: títulos com avaliação < 3.0, quantidade vendida e reviews
SELECT j.id_jogo, j.nome, a.avaliacao, a.reviews AS numero_reviews, v.copias AS quantidade_vendida
FROM jogo j
JOIN vw_avaliacao_jogo a ON a.id_jogo = j.id_jogo
JOIN vw_vendas_jogo v ON v.id_jogo = j.id_jogo
WHERE a.avaliacao < 3.0
ORDER BY a.avaliacao, a.reviews DESC, j.id_jogo;

-- P07. Análise de promoção: percentual de desconto, vendas antes/durante e lift
WITH janelas AS (
    SELECT p.*, jm.id_jogo, jm.id_mercado, DATEDIFF(p.fim, p.inicio) + 1 AS dias
    FROM promocao p
    JOIN jogomercado jm ON jm.id_jogomercado = p.id_jogomercado
    WHERE p.fim <= @referencia
),
contagens AS (
    SELECT p.id_promocao, p.id_jogo, p.id_mercado, p.inicio, p.fim, p.dias,
           p.preco_regular, p.preco_promocional,
           SUM(CASE WHEN jb.data_aquisicao >= DATE_SUB(p.inicio, INTERVAL p.dias DAY)
                         AND jb.data_aquisicao < p.inicio THEN 1 ELSE 0 END) AS vendas_antes,
           SUM(CASE WHEN jb.data_aquisicao BETWEEN p.inicio AND p.fim THEN 1 ELSE 0 END) AS vendas_durante
    FROM janelas p
    LEFT JOIN jogobiblioteca jb ON jb.id_jogo = p.id_jogo AND jb.id_mercado = p.id_mercado
    GROUP BY p.id_promocao, p.id_jogo, p.id_mercado, p.inicio, p.fim, p.dias,
             p.preco_regular, p.preco_promocional
)
SELECT c.*,
       ROUND(100 * (preco_regular - preco_promocional) / preco_regular, 2) AS desconto_pct,
       ROUND(1.0 * vendas_durante / NULLIF(vendas_antes, 0), 2) AS lift,
       CASE WHEN vendas_antes = 0 THEN 'SEM_BASE_ANTERIOR' ELSE 'COMPARAVEL' END AS situacao
FROM contagens c
ORDER BY lift DESC, id_promocao;

-- P08. Lista de desejos não comprada: jogos frequentes em desejos com baixa conversão
SELECT j.id_jogo, j.nome, COUNT(*) AS desejos,
       SUM(CASE WHEN d.data_aquisicao BETWEEN d.data_adicao AND @referencia THEN 1 ELSE 0 END) AS convertidos,
       ROUND(100.0 * SUM(CASE WHEN d.data_aquisicao BETWEEN d.data_adicao AND @referencia THEN 1 ELSE 0 END) / COUNT(*), 2) AS conversao_pct
FROM vw_desejo_conversao d
JOIN jogo j ON j.id_jogo = d.id_jogo
WHERE d.data_adicao <= @referencia
GROUP BY j.id_jogo, j.nome
HAVING COUNT(*) >= @min_desejos
   AND 100.0 * SUM(CASE WHEN d.data_aquisicao BETWEEN d.data_adicao AND @referencia THEN 1 ELSE 0 END) / COUNT(*) < @limite_conversao
ORDER BY desejos DESC, conversao_pct, j.id_jogo;

-- P09. Ciclo de vida: data de lançamento vs. mês de pico, quantidade no pico e meses até atingir
WITH mensal AS (
    SELECT jb.id_jogo, CAST(DATE_FORMAT(jb.data_aquisicao, '%Y-%m-01') AS DATE) AS mes, COUNT(*) AS quantidade
    FROM jogobiblioteca jb
    JOIN jogo j ON j.id_jogo = jb.id_jogo
    WHERE j.data_lancamento IS NOT NULL
      AND j.data_lancamento <= @referencia
      AND jb.data_aquisicao BETWEEN j.data_lancamento AND @referencia
    GROUP BY jb.id_jogo, CAST(DATE_FORMAT(jb.data_aquisicao, '%Y-%m-01') AS DATE)
),
ranking AS (
    SELECT *, ROW_NUMBER() OVER (PARTITION BY id_jogo ORDER BY quantidade DESC, mes) AS ordem
    FROM mensal
)
SELECT j.id_jogo, j.nome, j.data_lancamento, r.mes AS mes_pico,
       COALESCE(r.quantidade, 0) AS quantidade_no_pico,
       CASE WHEN r.mes IS NOT NULL THEN
           12 * (YEAR(r.mes) - YEAR(j.data_lancamento)) + MONTH(r.mes) - MONTH(j.data_lancamento)
       END AS meses_ate_atingir,
       CASE
           WHEN j.data_lancamento IS NULL THEN 'SEM_DATA'
           WHEN j.data_lancamento > @referencia THEN 'FUTURO'
           WHEN r.mes IS NULL THEN 'SEM_VENDAS'
           ELSE 'PICO_OBSERVADO'
       END AS situacao
FROM jogo j
LEFT JOIN ranking r ON r.id_jogo = j.id_jogo AND r.ordem = 1
ORDER BY j.id_jogo;

-- P10. Dashboard KPIs: usuários ativos, receita, receita por usuário, conversão e tendências
WITH usuarios_ativos AS (
    SELECT COUNT(*) AS ativos
    FROM usuario
    WHERE ultimo_acesso BETWEEN DATE_SUB(@referencia, INTERVAL 29 DAY) AND @referencia
),
vendas AS (
    SELECT COALESCE(SUM(valor_pago), 0) AS receita, COUNT(DISTINCT id_biblioteca) AS compradores
    FROM jogobiblioteca
    WHERE data_aquisicao BETWEEN @inicio AND @fim
),
coorte AS (
    SELECT COUNT(*) AS desejos,
           SUM(CASE WHEN data_aquisicao BETWEEN data_adicao AND @referencia THEN 1 ELSE 0 END) AS convertidos
    FROM vw_desejo_conversao
    WHERE data_adicao <= @referencia
),
tendencia AS (
    SELECT SUM(CASE WHEN data_aquisicao BETWEEN DATE_SUB(@referencia, INTERVAL 29 DAY) AND @referencia THEN 1 ELSE 0 END) AS ultimos_30,
           SUM(CASE WHEN data_aquisicao >= DATE_SUB(@referencia, INTERVAL 59 DAY)
                         AND data_aquisicao < DATE_SUB(@referencia, INTERVAL 29 DAY) THEN 1 ELSE 0 END) AS anteriores_30
    FROM jogobiblioteca
),
base AS (
    SELECT COUNT(*) AS usuarios
    FROM usuario
    WHERE data_cadastro <= @fim
)
SELECT u.ativos AS usuarios_ativos_30d,
       v.receita,
       v.compradores,
       ROUND(v.receita / NULLIF(b.usuarios, 0), 2) AS receita_por_usuario_cadastrado,
       ROUND(100.0 * c.convertidos / NULLIF(c.desejos, 0), 2) AS conversao_desejos_pct,
       t.ultimos_30,
       t.anteriores_30,
       ROUND(100.0 * (t.ultimos_30 - t.anteriores_30) / NULLIF(t.anteriores_30, 0), 2) AS variacao_volume_pct
FROM usuarios_ativos u
CROSS JOIN vendas v
CROSS JOIN coorte c
CROSS JOIN tendencia t
CROSS JOIN base b;
