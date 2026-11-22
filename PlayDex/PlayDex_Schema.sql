CREATE SCHEMA IF NOT EXISTS `playdex` DEFAULT CHARACTER SET utf8mb4;
USE `playdex`;

-- =====================================================
-- TABELAS PRINCIPAIS
-- =====================================================

-- Armazena os dados cadastrais e de acesso dos usuários da plataforma
CREATE TABLE `usuario` (
    `id_usuario` INT NOT NULL AUTO_INCREMENT,
    `nome` VARCHAR(100) NOT NULL,
    `email` VARCHAR(100) NOT NULL UNIQUE,
    `senha` VARCHAR(255) NOT NULL,
    `data_cadastro` DATE NOT NULL,
    `pais` VARCHAR(45) NOT NULL,
    `ultimo_acesso` DATE DEFAULT NULL,
    PRIMARY KEY (`id_usuario`)
);

-- Catálogo central de jogos disponíveis no sistema
CREATE TABLE `jogo` (
    `id_jogo` INT NOT NULL AUTO_INCREMENT,
    `nome` VARCHAR(100) NOT NULL,
    `classificacao_etaria` INT NOT NULL,
    `data_lancamento` DATE NOT NULL,
    PRIMARY KEY (`id_jogo`)
);

-- Biblioteca pessoal vinculada exclusivamente a um usuário (1:1)
CREATE TABLE `biblioteca` (
    `id_biblioteca` INT NOT NULL AUTO_INCREMENT,
    `data_criacao` DATE NOT NULL,
    `data_atualizacao` DATE NOT NULL,
    `id_usuario` INT NOT NULL UNIQUE,
    PRIMARY KEY (`id_biblioteca`),
    CONSTRAINT `fk_biblioteca_usuario`
        FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- Lista de desejos vinculada exclusivamente a um usuário (1:1)
CREATE TABLE `lista_de_desejos` (
    `id_lista` INT NOT NULL AUTO_INCREMENT,
    `data_criacao` DATE NOT NULL,
    `data_atualizacao` DATE NOT NULL,
    `id_usuario` INT NOT NULL UNIQUE,
    PRIMARY KEY (`id_lista`),
    CONSTRAINT `fk_lista_usuario`
        FOREIGN KEY (`id_usuario`) REFERENCES `usuario` (`id_usuario`)
        ON DELETE CASCADE
        ON UPDATE CASCADE
);

-- Lojas e plataformas digitais parceiras onde os jogos são ofertados
CREATE TABLE `mercado` (
    `id_mercado` INT NOT NULL AUTO_INCREMENT,
    `nome` VARCHAR(60) NOT NULL,
    `descricao` TEXT NOT NULL,
    PRIMARY KEY (`id_mercado`)
);

-- Estúdios responsáveis pelo desenvolvimento dos jogos
CREATE TABLE `desenvolvedor` (
    `id_desenvolvedor` INT NOT NULL AUTO_INCREMENT,
    `nome` VARCHAR(80) NOT NULL,
    `pais` VARCHAR(45) NOT NULL,
    `data_fundacao` DATE NOT NULL,
    `status` TINYINT(1) NOT NULL DEFAULT 1,
    PRIMARY KEY (`id_desenvolvedor`)
);

-- Empresas responsáveis pela publicação e distribuição dos jogos
CREATE TABLE `distribuidora` (
    `id_distribuidora` INT NOT NULL AUTO_INCREMENT,
    `nome` VARCHAR(80) NOT NULL,
    `pais` VARCHAR(45) NOT NULL,
    `descricao` TEXT NOT NULL,
    `status` TINYINT(1) NOT NULL DEFAULT 1,
    PRIMARY KEY (`id_distribuidora`)
);

-- Categorias e gêneros utilizados para classificação e recomendação
CREATE TABLE `genero` (
    `id_genero` INT NOT NULL AUTO_INCREMENT,
    `nome` VARCHAR(45) NOT NULL,
    `descricao` TEXT NOT NULL,
    `data_cadastro` DATE NOT NULL,
    PRIMARY KEY (`id_genero`)
);

-- =====================================================
-- TABELAS ASSOCIATIVAS E DE FATOS HISTÓRICOS
-- =====================================================

-- Relacionamento N:N entre jogos e seus estúdios desenvolvedores
CREATE TABLE `jogodesenvolvedor` (
    `id_jogodesenvolvedor` INT NOT NULL AUTO_INCREMENT,
    `id_jogo` INT NOT NULL,
    `id_desenvolvedor` INT NOT NULL,
    PRIMARY KEY (`id_jogodesenvolvedor`),
    UNIQUE KEY `uk_jogo_desenvolvedor` (`id_jogo`, `id_desenvolvedor`),
    CONSTRAINT `fk_jd_jogo`
        FOREIGN KEY (`id_jogo`) REFERENCES `jogo` (`id_jogo`)
        ON DELETE CASCADE,
    CONSTRAINT `fk_jd_desenvolvedor`
        FOREIGN KEY (`id_desenvolvedor`) REFERENCES `desenvolvedor` (`id_desenvolvedor`)
        ON DELETE RESTRICT
);

-- Relacionamento N:N entre jogos e seus gêneros
CREATE TABLE `jogogenero` (
    `id_jogogenero` INT NOT NULL AUTO_INCREMENT,
    `id_jogo` INT NOT NULL,
    `id_genero` INT NOT NULL,
    PRIMARY KEY (`id_jogogenero`),
    UNIQUE KEY `uk_jogo_genero` (`id_jogo`, `id_genero`),
    CONSTRAINT `fk_jg_jogo`
        FOREIGN KEY (`id_jogo`) REFERENCES `jogo` (`id_jogo`)
        ON DELETE CASCADE,
    CONSTRAINT `fk_jg_genero`
        FOREIGN KEY (`id_genero`) REFERENCES `genero` (`id_genero`)
        ON DELETE RESTRICT
);

-- Relacionamento N:N entre jogos e suas empresas distribuidoras
CREATE TABLE `jogodistribuidora` (
    `id_jogodistribuidora` INT NOT NULL AUTO_INCREMENT,
    `id_jogo` INT NOT NULL,
    `id_distribuidora` INT NOT NULL,
    PRIMARY KEY (`id_jogodistribuidora`),
    UNIQUE KEY `uk_jogo_distribuidora` (`id_jogo`, `id_distribuidora`),
    CONSTRAINT `fk_jdist_jogo`
        FOREIGN KEY (`id_jogo`) REFERENCES `jogo` (`id_jogo`)
        ON DELETE CASCADE,
    CONSTRAINT `fk_jdist_distribuidora`
        FOREIGN KEY (`id_distribuidora`) REFERENCES `distribuidora` (`id_distribuidora`)
        ON DELETE RESTRICT
);

-- Ofertas de jogos cadastradas nas lojas do mercado com preço e status ativo
CREATE TABLE `jogomercado` (
    `id_jogomercado` INT NOT NULL AUTO_INCREMENT,
    `id_jogo` INT NOT NULL,
    `id_mercado` INT NOT NULL,
    `preco_atual` DECIMAL(10,2) NOT NULL,
    `moeda` VARCHAR(10) NOT NULL DEFAULT 'BRL',
    `ativo` TINYINT(1) NOT NULL DEFAULT 1,
    PRIMARY KEY (`id_jogomercado`),
    UNIQUE KEY `uk_jogo_mercado` (`id_jogo`, `id_mercado`),
    CONSTRAINT `fk_jm_jogo`
        FOREIGN KEY (`id_jogo`) REFERENCES `jogo` (`id_jogo`)
        ON DELETE CASCADE,
    CONSTRAINT `fk_jm_mercado`
        FOREIGN KEY (`id_mercado`) REFERENCES `mercado` (`id_mercado`)
        ON DELETE RESTRICT
);

-- Itens salvos na lista de desejos de cada usuário com data e ordem de prioridade
CREATE TABLE `jogolista_desejo` (
    `id_jogolista_desejo` INT NOT NULL AUTO_INCREMENT,
    `id_jogo` INT NOT NULL,
    `id_lista` INT NOT NULL,
    `data_adicao` DATE NOT NULL,
    `posicao` INT NOT NULL DEFAULT 1,
    PRIMARY KEY (`id_jogolista_desejo`),
    UNIQUE KEY `uk_jogo_lista` (`id_jogo`, `id_lista`),
    CONSTRAINT `fk_jld_jogo`
        FOREIGN KEY (`id_jogo`) REFERENCES `jogo` (`id_jogo`)
        ON DELETE CASCADE,
    CONSTRAINT `fk_jld_lista`
        FOREIGN KEY (`id_lista`) REFERENCES `lista_de_desejos` (`id_lista`)
        ON DELETE CASCADE
);

-- Aquisições efetivadas na biblioteca do usuário com loja de origem, valor pago e horas jogadas
CREATE TABLE `jogobiblioteca` (
    `id_jogobiblioteca` INT NOT NULL AUTO_INCREMENT,
    `id_jogo` INT NOT NULL,
    `id_biblioteca` INT NOT NULL,
    `id_mercado` INT NOT NULL,
    `data_aquisicao` DATE NOT NULL,
    `valor_pago` DECIMAL(10,2) NOT NULL,
    `horas_jogadas` DECIMAL(8,2) NOT NULL DEFAULT 0.00,
    PRIMARY KEY (`id_jogobiblioteca`),
    UNIQUE KEY `uk_jogo_biblioteca` (`id_jogo`, `id_biblioteca`),
    CONSTRAINT `fk_jb_jogo`
        FOREIGN KEY (`id_jogo`) REFERENCES `jogo` (`id_jogo`)
        ON DELETE RESTRICT,
    CONSTRAINT `fk_jb_biblioteca`
        FOREIGN KEY (`id_biblioteca`) REFERENCES `biblioteca` (`id_biblioteca`)
        ON DELETE CASCADE,
    CONSTRAINT `fk_jb_mercado`
        FOREIGN KEY (`id_mercado`) REFERENCES `mercado` (`id_mercado`)
        ON DELETE RESTRICT,
    CONSTRAINT `fk_jb_jogomercado`
        FOREIGN KEY (`id_jogo`, `id_mercado`) REFERENCES `jogomercado` (`id_jogo`, `id_mercado`)
        ON DELETE RESTRICT
);

-- Avaliações vinculadas exclusivamente a jogos adquiridos na biblioteca (1:0..1)
CREATE TABLE `avaliacao` (
    `id_avaliacao` INT NOT NULL AUTO_INCREMENT,
    `id_jogobiblioteca` INT NOT NULL UNIQUE,
    `nota` INT NOT NULL,
    `data_avaliacao` DATE NOT NULL,
    PRIMARY KEY (`id_avaliacao`),
    CONSTRAINT `fk_avaliacao_jb`
        FOREIGN KEY (`id_jogobiblioteca`) REFERENCES `jogobiblioteca` (`id_jogobiblioteca`)
        ON DELETE CASCADE
);

-- Histórico de campanhas promocionais vinculadas às ofertas do mercado (1:N)
CREATE TABLE `promocao` (
    `id_promocao` INT NOT NULL AUTO_INCREMENT,
    `id_jogomercado` INT NOT NULL,
    `inicio` DATE NOT NULL,
    `fim` DATE NOT NULL,
    `preco_regular` DECIMAL(10,2) NOT NULL,
    `preco_promocional` DECIMAL(10,2) NOT NULL,
    PRIMARY KEY (`id_promocao`),
    CONSTRAINT `fk_promocao_jm`
        FOREIGN KEY (`id_jogomercado`) REFERENCES `jogomercado` (`id_jogomercado`)
        ON DELETE CASCADE
);
