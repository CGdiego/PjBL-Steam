USE `playdex`;

-- =====================================================
-- POPULAÇÃO DAS TABELAS PRINCIPAIS
-- =====================================================

-- 1. USUARIO (20 registros)
INSERT INTO `usuario` (`id_usuario`, `nome`, `email`, `senha`, `data_cadastro`, `pais`) VALUES
(1, 'Diego Soares', 'diego.soares@email.com', 'hash_senha_01', '2024-01-10', 'Brasil'),
(2, 'Gustavo Luciano', 'gustavo.luciano@email.com', 'hash_senha_02', '2024-01-12', 'Brasil'),
(3, 'Lucas Ikeda', 'lucas.ikeda@email.com', 'hash_senha_03', '2024-01-15', 'Brasil'),
(4, 'Ana Beatriz', 'ana.beatriz@email.com', 'hash_senha_04', '2024-02-01', 'Brasil'),
(5, 'Carlos Eduardo', 'carlos.edu@email.com', 'hash_senha_05', '2024-02-05', 'Portugal'),
(6, 'Mariana Costa', 'mariana.costa@email.com', 'hash_senha_06', '2024-02-10', 'Brasil'),
(7, 'Rafael Mendes', 'rafael.mendes@email.com', 'hash_senha_07', '2024-02-14', 'Brasil'),
(8, 'Juliana Rocha', 'juliana.rocha@email.com', 'hash_senha_08', '2024-02-20', 'Brasil'),
(9, 'Fernando Alves', 'fernando.alves@email.com', 'hash_senha_09', '2024-03-01', 'Argentina'),
(10, 'Camila Martins', 'camila.martins@email.com', 'hash_senha_10', '2024-03-05', 'Brasil'),
(11, 'Bruno Ferreira', 'bruno.ferreira@email.com', 'hash_senha_11', '2024-03-10', 'Brasil'),
(12, 'Larissa Gomes', 'larissa.gomes@email.com', 'hash_senha_12', '2024-03-15', 'Chile'),
(13, 'Thiago Ribeiro', 'thiago.ribeiro@email.com', 'hash_senha_13', '2024-03-20', 'Brasil'),
(14, 'Patrícia Lima', 'patricia.lima@email.com', 'hash_senha_14', '2024-04-01', 'Brasil'),
(15, 'Gabriel Souza', 'gabriel.souza@email.com', 'hash_senha_15', '2024-04-05', 'Brasil'),
(16, 'Beatriz Nunes', 'beatriz.nunes@email.com', 'hash_senha_16', '2024-04-10', 'Portugal'),
(17, 'Rodrigo Castro', 'rodrigo.castro@email.com', 'hash_senha_17', '2024-04-15', 'Brasil'),
(18, 'Vanessa Dias', 'vanessa.dias@email.com', 'hash_senha_18', '2024-04-20', 'Brasil'),
(19, 'Matheus Pinto', 'matheus.pinto@email.com', 'hash_senha_19', '2024-05-01', 'Brasil'),
(20, 'Isabela Cardoso', 'isabela.cardoso@email.com', 'hash_senha_20', '2024-05-05', 'Brasil');

-- 2. JOGO (20 registros)
INSERT INTO `jogo` (`id_jogo`, `nome`, `classificacao_etaria`, `data_lancamento`) VALUES
(1, 'Elden Ring', 16, '2022-02-25'),
(2, 'The Witcher 3: Wild Hunt', 18, '2015-05-19'),
(3, 'Red Dead Redemption 2', 18, '2018-10-26'),
(4, 'Cyberpunk 2077', 18, '2020-12-10'),
(5, 'Hades', 14, '2020-09-17'),
(6, 'Hollow Knight', 10, '2017-02-24'),
(7, 'Stardew Valley', 0, '2016-02-26'),
(8, 'Baldur''s Gate 3', 18, '2023-08-03'),
(9, 'God of War', 18, '2018-04-20'),
(10, 'Celeste', 10, '2018-01-25'),
(11, 'Sekiro: Shadows Die Twice', 18, '2019-03-22'),
(12, 'Portal 2', 10, '2011-04-19'),
(13, 'Terraria', 10, '2011-05-16'),
(14, 'Dark Souls III', 16, '2016-03-24'),
(15, 'Disco Elysium', 16, '2019-10-15'),
(16, 'Outer Wilds', 10, '2019-05-28'),
(17, 'Resident Evil 4 Remake', 18, '2023-03-24'),
(18, 'Horizon Zero Dawn', 14, '2017-02-28'),
(19, 'Cuphead', 10, '2017-09-29'),
(20, 'Dead Cells', 14, '2018-08-07');

-- 3. MERCADO (20 registros)
INSERT INTO `mercado` (`id_mercado`, `nome`, `descricao`) VALUES
(1, 'Steam', 'Plataforma digital da Valve para PC'),
(2, 'Epic Games Store', 'Loja digital da Epic Games com promoções semanais'),
(3, 'GOG.com', 'Plataforma focada em jogos sem DRM'),
(4, 'Nuuvem', 'Loja digital brasileira oficial de chaves para PC'),
(5, 'Green Man Gaming', 'Revendedora oficial autorizada de jogos digitais'),
(6, 'Humble Store', 'Loja digital com foco em pacotes beneficentes'),
(7, 'PlayStation Store', 'Loja digital oficial dos consoles PlayStation'),
(8, 'Xbox Store', 'Loja digital oficial do ecossistema Xbox e PC'),
(9, 'Nintendo eShop', 'Loja digital oficial para Nintendo Switch'),
(10, 'Ubisoft Store', 'Loja oficial dos títulos da Ubisoft'),
(11, 'EA App', 'Plataforma digital oficial da Electronic Arts'),
(12, 'Battle.net', 'Plataforma digital da Blizzard Entertainment'),
(13, 'itch.io', 'Marketplace voltado para jogos independentes'),
(14, 'Fanatical', 'Loja autorizada de chaves e bundles para PC'),
(15, 'GamersGate', 'Distribuidora digital global de jogos para PC'),
(16, 'Voidu', 'Loja europeia de chaves digitais oficiais'),
(17, 'WinGameStore', 'Loja especializada em jogos para Windows'),
(18, 'MacGameStore', 'Loja especializada em jogos para macOS'),
(19, 'Indiegala', 'Plataforma digital focada em títulos indie'),
(20, 'Amazon Prime Gaming', 'Catálogo de jogos e benefícios da Amazon');

-- 4. DESENVOLVEDOR (20 registros)
INSERT INTO `desenvolvedor` (`id_desenvolvedor`, `nome`, `pais`, `data_fundacao`, `status`) VALUES
(1, 'FromSoftware', 'Japão', '1986-11-01', 1),
(2, 'CD Projekt Red', 'Polônia', '2002-02-01', 1),
(3, 'Rockstar Studios', 'Estados Unidos', '1998-12-01', 1),
(4, 'Supergiant Games', 'Estados Unidos', '2009-09-01', 1),
(5, 'Team Cherry', 'Austrália', '2014-01-01', 1),
(6, 'ConcernedApe', 'Estados Unidos', '2012-01-01', 1),
(7, 'Larian Studios', 'Bélgica', '1996-01-01', 1),
(8, 'Santa Monica Studio', 'Estados Unidos', '1999-01-01', 1),
(9, 'Maddy Makes Games', 'Canadá', '2012-01-01', 1),
(10, 'Valve Corporation', 'Estados Unidos', '1996-08-24', 1),
(11, 'Re-Logic', 'Estados Unidos', '2011-01-01', 1),
(12, 'ZA/UM', 'Estônia', '2016-01-01', 1),
(13, 'Mobius Digital', 'Estados Unidos', '2013-01-01', 1),
(14, 'Capcom', 'Japão', '1979-05-30', 1),
(15, 'Guerrilla Games', 'Países Baixos', '2000-01-01', 1),
(16, 'Studio MDHR', 'Canadá', '2013-01-01', 1),
(17, 'Motion Twin', 'França', '2001-01-01', 1),
(18, 'Telltale Games', 'Estados Unidos', '2004-07-12', 0),
(19, 'Visceral Games', 'Estados Unidos', '1998-01-01', 0),
(20, 'Japan Studio', 'Japão', '1993-11-01', 0);

-- 5. DISTRIBUIDORA (20 registros)
INSERT INTO `distribuidora` (`id_distribuidora`, `nome`, `pais`, `descricao`, `status`) VALUES
(1, 'Bandai Namco Entertainment', 'Japão', 'Publicadora global de jogos eletrônicos', 1),
(2, 'CD Projekt', 'Polônia', 'Publicadora e detentora da plataforma GOG', 1),
(3, 'Rockstar Games', 'Estados Unidos', 'Publicadora de franquias de mundo aberto', 1),
(4, 'Supergiant Games', 'Estados Unidos', 'Publicadora independente', 1),
(5, 'Team Cherry', 'Austrália', 'Publicadora independente', 1),
(6, 'ConcernedApe', 'Estados Unidos', 'Autopublicação independente', 1),
(7, 'Larian Studios', 'Bélgica', 'Publicadora especializada em RPGs', 1),
(8, 'PlayStation PC LLC', 'Estados Unidos', 'Divisão de publicação da Sony para PC', 1),
(9, 'Extremely OK Games', 'Canadá', 'Estúdio e publicadora indie', 1),
(10, 'Activision', 'Estados Unidos', 'Publicadora global de jogos AAA', 1),
(11, 'Valve', 'Estados Unidos', 'Publicadora e operadora da Steam', 1),
(12, 'Re-Logic', 'Estados Unidos', 'Publicadora independente', 1),
(13, 'ZA/UM', 'Reino Unido', 'Publicadora independente', 1),
(14, 'Annapurna Interactive', 'Estados Unidos', 'Publicadora de jogos autorais e indies', 1),
(15, 'Capcom', 'Japão', 'Publicadora japonesa tradicional', 1),
(16, 'Studio MDHR', 'Canadá', 'Publicadora independente', 1),
(17, 'Motion Twin', 'França', 'Cooperativa e publicadora indie', 1),
(18, 'Devolver Digital', 'Estados Unidos', 'Publicadora de títulos independentes', 1),
(19, 'Focus Entertainment', 'França', 'Publicadora europeia', 1),
(20, 'THQ', 'Estados Unidos', 'Antiga publicadora de jogos', 0);

-- 6. GENERO (20 registros)
INSERT INTO `genero` (`id_genero`, `nome`, `descricao`, `data_cadastro`) VALUES
(1, 'RPG', 'Jogos de interpretação de papéis e progressão', '2024-01-01'),
(2, 'Ação', 'Jogos focados em combate e reflexos rápidos', '2024-01-01'),
(3, 'Aventura', 'Jogos baseados em exploração e narrativa', '2024-01-01'),
(4, 'Mundo Aberto', 'Mapas amplos com liberdade de exploração', '2024-01-01'),
(5, 'Soulslike', 'Subgênero de RPG de ação desafiador', '2024-01-01'),
(6, 'Roguelike', 'Fases procedurais e morte permanente', '2024-01-01'),
(7, 'Metroidvania', 'Exploração não linear em mapas interconectados', '2024-01-01'),
(8, 'Simulação', 'Simulação de atividades, fazendas ou gestão', '2024-01-01'),
(9, 'Indie', 'Produções de estúdios independentes', '2024-01-01'),
(10, 'Plataforma', 'Desafios de salto e precisão entre plataformas', '2024-01-01'),
(11, 'Quebra-Cabeça', 'Resolução de enigmas e lógica', '2024-01-01'),
(12, 'Terror', 'Sobrevivência e suspense psicológico', '2024-01-01'),
(13, 'Tiro em Primeira Pessoa', 'Combate armado em perspectiva FPS', '2024-01-01'),
(14, 'Tiro em Terceira Pessoa', 'Combate armado com câmera externa', '2024-01-01'),
(15, 'Ficção Científica', 'Ambientação futurista ou espacial', '2024-01-01'),
(16, 'Fantasia', 'Universos mágicos e medievais', '2024-01-01'),
(17, 'Estratégia', 'Planejamento tático e gestão de recursos', '2024-01-01'),
(18, 'Sandbox', 'Liberdade criativa e construção', '2024-01-01'),
(19, 'Narrativa Interativa', 'Foco em diálogos e escolhas do jogador', '2024-01-01'),
(20, 'Cooperativo', 'Jogabilidade voltada para múltiplos jogadores', '2024-01-01');

-- 7. BIBLIOTECA (20 registros - 1:1 com Usuario)
INSERT INTO `biblioteca` (`id_biblioteca`, `data_criacao`, `data_atualizacao`, `id_usuario`) VALUES
(1, '2024-01-10', '2024-05-01', 1),
(2, '2024-01-12', '2024-05-02', 2),
(3, '2024-01-15', '2024-05-03', 3),
(4, '2024-02-01', '2024-05-04', 4),
(5, '2024-02-05', '2024-05-05', 5),
(6, '2024-02-10', '2024-05-06', 6),
(7, '2024-02-14', '2024-05-07', 7),
(8, '2024-02-20', '2024-05-08', 8),
(9, '2024-03-01', '2024-05-09', 9),
(10, '2024-03-05', '2024-05-10', 10),
(11, '2024-03-10', '2024-05-11', 11),
(12, '2024-03-15', '2024-05-12', 12),
(13, '2024-03-20', '2024-05-13', 13),
(14, '2024-04-01', '2024-05-14', 14),
(15, '2024-04-05', '2024-05-15', 15),
(16, '2024-04-10', '2024-05-16', 16),
(17, '2024-04-15', '2024-05-17', 17),
(18, '2024-04-20', '2024-05-18', 18),
(19, '2024-05-01', '2024-05-19', 19),
(20, '2024-05-05', '2024-05-20', 20);

-- 8. LISTA_DE_DESEJOS (20 registros - 1:1 com Usuario)
INSERT INTO `lista_de_desejos` (`id_lista`, `data_criacao`, `data_atualizacao`, `id_usuario`) VALUES
(1, '2024-01-10', '2024-05-01', 1),
(2, '2024-01-12', '2024-05-02', 2),
(3, '2024-01-15', '2024-05-03', 3),
(4, '2024-02-01', '2024-05-04', 4),
(5, '2024-02-05', '2024-05-05', 5),
(6, '2024-02-10', '2024-05-06', 6),
(7, '2024-02-14', '2024-05-07', 7),
(8, '2024-02-20', '2024-05-08', 8),
(9, '2024-03-01', '2024-05-09', 9),
(10, '2024-03-05', '2024-05-10', 10),
(11, '2024-03-10', '2024-05-11', 11),
(12, '2024-03-15', '2024-05-12', 12),
(13, '2024-03-20', '2024-05-13', 13),
(14, '2024-04-01', '2024-05-14', 14),
(15, '2024-04-05', '2024-05-15', 15),
(16, '2024-04-10', '2024-05-16', 16),
(17, '2024-04-15', '2024-05-17', 17),
(18, '2024-04-20', '2024-05-18', 18),
(19, '2024-05-01', '2024-05-19', 19),
(20, '2024-05-05', '2024-05-20', 20);

-- =====================================================
-- POPULAÇÃO DAS TABELAS ASSOCIATIVAS E DE FATOS
-- =====================================================

-- 9. JOGODESENVOLVEDOR (20 registros)
INSERT INTO `jogodesenvolvedor` (`id_jogodesenvolvedor`, `id_jogo`, `id_desenvolvedor`) VALUES
(1, 1, 1), (2, 2, 2), (3, 3, 3), (4, 4, 2), (5, 5, 4),
(6, 6, 5), (7, 7, 6), (8, 8, 7), (9, 9, 8), (10, 10, 9),
(11, 11, 1), (12, 12, 10), (13, 13, 11), (14, 14, 1), (15, 15, 12),
(16, 16, 13), (17, 17, 14), (18, 18, 15), (19, 19, 16), (20, 20, 17);

-- 10. JOGODISTRIBUIDORA (20 registros)
INSERT INTO `jogodistribuidora` (`id_jogodistribuidora`, `id_jogo`, `id_distribuidora`) VALUES
(1, 1, 1), (2, 2, 2), (3, 3, 3), (4, 4, 2), (5, 5, 4),
(6, 6, 5), (7, 7, 6), (8, 8, 7), (9, 9, 8), (10, 10, 9),
(11, 11, 10), (12, 12, 11), (13, 13, 12), (14, 14, 1), (15, 15, 13),
(16, 16, 14), (17, 17, 15), (18, 18, 8), (19, 19, 16), (20, 20, 17);

-- 11. JOGOGENERO (25 registros)
INSERT INTO `jogogenero` (`id_jogogenero`, `id_jogo`, `id_genero`) VALUES
(1, 1, 1), (2, 1, 5), (3, 2, 1), (4, 2, 4), (5, 3, 2),
(6, 3, 4), (7, 4, 1), (8, 4, 15), (9, 5, 6), (10, 5, 9),
(11, 6, 7), (12, 6, 9), (13, 7, 8), (14, 7, 9), (15, 8, 1),
(16, 8, 16), (17, 9, 2), (18, 9, 3), (19, 10, 10), (20, 11, 5),
(21, 12, 11), (22, 13, 18), (23, 14, 5), (24, 15, 19), (25, 17, 12);

-- 12. JOGOMERCADO (25 registros - ofertas nas lojas)
INSERT INTO `jogomercado` (`id_jogomercado`, `id_jogo`, `id_mercado`, `preco_atual`, `moeda`, `ativo`) VALUES
(1, 1, 1, 229.90, 'BRL', 1), (2, 1, 4, 199.90, 'BRL', 1),
(3, 2, 1, 129.99, 'BRL', 1), (4, 2, 3, 99.90, 'BRL', 1),
(5, 3, 1, 299.90, 'BRL', 1), (6, 3, 2, 249.90, 'BRL', 1),
(7, 4, 1, 199.90, 'BRL', 1), (8, 4, 3, 179.90, 'BRL', 1),
(9, 5, 1, 73.99, 'BRL', 1), (10, 5, 2, 59.90, 'BRL', 1),
(11, 6, 1, 46.99, 'BRL', 1), (12, 7, 1, 24.99, 'BRL', 1),
(13, 8, 1, 199.99, 'BRL', 1), (14, 9, 1, 199.90, 'BRL', 1),
(15, 10, 1, 36.99, 'BRL', 1), (16, 11, 1, 274.00, 'BRL', 1),
(17, 12, 1, 32.99, 'BRL', 1), (18, 13, 1, 19.99, 'BRL', 1),
(19, 14, 1, 229.90, 'BRL', 1), (20, 15, 1, 75.49, 'BRL', 1),
(21, 16, 1, 67.99, 'BRL', 1), (22, 17, 1, 169.00, 'BRL', 1),
(23, 18, 2, 149.90, 'BRL', 1), (24, 19, 1, 36.99, 'BRL', 0),
(25, 20, 1, 47.49, 'BRL', 0);

-- 13. JOGOLISTA_DESEJO (22 registros)
INSERT INTO `jogolista_desejo` (`id_jogolista_desejo`, `id_jogo`, `id_lista`, `data_adicao`, `posicao`) VALUES
(1, 5, 1, '2024-03-01', 1), (2, 8, 1, '2024-03-05', 2),
(3, 9, 2, '2024-03-02', 1), (4, 17, 2, '2024-03-08', 2),
(5, 1, 3, '2024-03-10', 1), (6, 1, 4, '2024-03-11', 1),
(7, 1, 5, '2024-03-12', 1), (8, 1, 6, '2024-03-13', 1),
(9, 1, 7, '2024-03-14', 1), (10, 8, 8, '2024-03-15', 1),
(11, 8, 9, '2024-03-16', 1), (12, 8, 10, '2024-03-17', 1),
(13, 8, 11, '2024-03-18', 1), (14, 4, 12, '2024-03-19', 1),
(15, 3, 13, '2024-03-20', 1), (16, 6, 14, '2024-03-21', 1),
(17, 7, 15, '2024-03-22', 1), (18, 10, 16, '2024-03-23', 1),
(19, 11, 17, '2024-03-24', 1), (20, 14, 18, '2024-03-25', 1),
(21, 16, 19, '2024-03-26', 1), (22, 19, 20, '2024-03-27', 1);

-- 14. JOGOBIBLIOTECA (25 registros - aquisições)
INSERT INTO `jogobiblioteca` (`id_jogobiblioteca`, `id_jogo`, `id_biblioteca`, `id_mercado`, `data_aquisicao`, `valor_pago`, `horas_jogadas`) VALUES
(1, 1, 1, 1, '2024-01-20', 229.90, 120.50),
(2, 2, 1, 3, '2024-02-15', 99.90, 65.00),
(3, 1, 2, 1, '2024-01-22', 229.90, 95.00),
(4, 2, 2, 1, '2024-01-25', 129.99, 40.00),
(5, 3, 2, 1, '2024-02-01', 299.90, 78.50),
(6, 4, 2, 1, '2024-02-10', 199.90, 52.00),
(7, 5, 2, 1, '2024-02-18', 73.99, 34.50),
(8, 6, 2, 1, '2024-03-01', 46.99, 28.00),
(9, 7, 2, 1, '2024-03-10', 24.99, 60.00),
(10, 8, 2, 1, '2024-03-20', 199.99, 110.00),
(11, 1, 3, 4, '2024-02-05', 199.90, 88.00),
(12, 2, 4, 3, '2024-02-12', 99.90, 45.00),
(13, 3, 5, 2, '2024-02-20', 249.90, 70.00),
(14, 4, 6, 3, '2024-03-02', 179.90, 39.50),
(15, 5, 7, 2, '2024-03-08', 59.90, 22.00),
(16, 6, 8, 1, '2024-03-12', 46.99, 31.00),
(17, 7, 9, 1, '2024-03-15', 24.99, 55.00),
(18, 8, 10, 1, '2024-03-22', 199.99, 92.00),
(19, 9, 11, 1, '2024-03-25', 199.90, 41.00),
(20, 10, 12, 1, '2024-04-01', 36.99, 18.50),
(21, 11, 13, 1, '2024-04-05', 274.00, 64.00),
(22, 12, 14, 1, '2024-04-08', 32.99, 14.00),
(23, 13, 15, 1, '2024-04-12', 19.99, 130.00),
(24, 14, 16, 1, '2024-04-15', 229.90, 49.00),
(25, 17, 17, 1, '2024-04-20', 169.00, 26.50);

-- 15. AVALIACAO (20 registros - vinculadas às aquisições)
INSERT INTO `avaliacao` (`id_avaliacao`, `id_jogobiblioteca`, `nota`, `data_avaliacao`) VALUES
(1, 1, 10, '2024-02-10'), (2, 2, 9, '2024-03-01'),
(3, 3, 9, '2024-02-15'), (4, 4, 10, '2024-02-20'),
(5, 5, 10, '2024-03-05'), (6, 6, 8, '2024-03-12'),
(7, 7, 9, '2024-03-18'), (8, 8, 10, '2024-03-25'),
(9, 9, 9, '2024-04-02'), (10, 10, 10, '2024-04-10'),
(11, 11, 9, '2024-03-01'), (12, 12, 8, '2024-03-10'),
(13, 13, 9, '2024-03-15'), (14, 14, 8, '2024-03-28'),
(15, 15, 9, '2024-04-01'), (16, 16, 10, '2024-04-05'),
(17, 17, 9, '2024-04-08'), (18, 18, 10, '2024-04-12'),
(19, 19, 9, '2024-04-18'), (20, 20, 9, '2024-04-22');

-- 16. PROMOCAO (20 registros - histórico promocional de ofertas)
INSERT INTO `promocao` (`id_promocao`, `id_jogomercado`, `inicio`, `fim`, `preco_regular`, `preco_promocional`) VALUES
(1, 1, '2024-01-01', '2024-01-15', 229.90, 160.90),
(2, 2, '2024-02-01', '2024-02-10', 199.90, 139.90),
(3, 3, '2024-01-10', '2024-01-20', 129.99, 38.99),
(4, 4, '2024-02-05', '2024-02-18', 99.90, 29.90),
(5, 5, '2024-01-15', '2024-01-30', 299.90, 98.90),
(6, 6, '2024-02-10', '2024-02-25', 249.90, 82.40),
(7, 7, '2024-02-01', '2024-02-14', 199.90, 99.95),
(8, 8, '2024-03-01', '2024-03-15', 179.90, 89.95),
(9, 9, '2024-02-15', '2024-02-28', 73.99, 36.99),
(10, 10, '2024-03-01', '2024-03-10', 59.90, 29.95),
(11, 11, '2024-02-20', '2024-03-05', 46.99, 23.49),
(12, 12, '2024-03-05', '2024-03-15', 24.99, 14.99),
(13, 13, '2024-03-10', '2024-03-20', 199.99, 179.99),
(14, 14, '2024-03-15', '2024-03-28', 199.90, 99.95),
(15, 15, '2024-03-20', '2024-04-01', 36.99, 9.24),
(16, 16, '2024-03-25', '2024-04-05', 274.00, 137.00),
(17, 17, '2024-04-01', '2024-04-10', 32.99, 6.59),
(18, 18, '2024-04-05', '2024-04-15', 19.99, 9.99),
(19, 19, '2024-04-10', '2024-04-20', 229.90, 114.95),
(20, 22, '2024-04-15', '2024-04-25', 169.00, 111.54);
