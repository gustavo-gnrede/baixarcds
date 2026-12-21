-- ============================================================
-- SóMp3Top - Banco de Dados Completo
-- Versão 1.0
-- ============================================================

CREATE DATABASE IF NOT EXISTS somp3top CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE somp3top;

SET FOREIGN_KEY_CHECKS = 0;

-- ------------------------------------------------------------
-- USUÁRIOS
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS usuarios (
    id            INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nome          VARCHAR(100) NOT NULL,
    email         VARCHAR(150) NOT NULL,
    senha         VARCHAR(255) NOT NULL,
    tipo          ENUM('admin','artista','usuario') NOT NULL DEFAULT 'usuario',
    avatar        VARCHAR(255) DEFAULT NULL,
    bio           TEXT DEFAULT NULL,
    cidade        VARCHAR(100) DEFAULT NULL,
    estado        CHAR(2) DEFAULT NULL,
    status        ENUM('ativo','inativo','banido') NOT NULL DEFAULT 'ativo',
    token_rec     VARCHAR(64) DEFAULT NULL,
    token_expira  DATETIME DEFAULT NULL,
    ultimo_login  DATETIME DEFAULT NULL,
    created_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at    TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uq_email (email),
    INDEX idx_tipo (tipo),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- GÊNEROS
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS generos (
    id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    nome       VARCHAR(100) NOT NULL,
    slug       VARCHAR(120) NOT NULL,
    descricao  TEXT DEFAULT NULL,
    icone      VARCHAR(20)  DEFAULT NULL,
    cor        VARCHAR(7)   NOT NULL DEFAULT '#7c3aed',
    imagem     VARCHAR(255) DEFAULT NULL,
    status     TINYINT(1)   NOT NULL DEFAULT 1,
    destaque   TINYINT(1)   NOT NULL DEFAULT 0,
    ordem      INT          NOT NULL DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_slug (slug),
    INDEX idx_status (status)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- ARTISTAS
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS artistas (
    id                  INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    usuario_id          INT UNSIGNED NOT NULL,
    nome_artistico      VARCHAR(150) NOT NULL,
    slug                VARCHAR(180) NOT NULL,
    foto                VARCHAR(255) DEFAULT NULL,
    banner              VARCHAR(255) DEFAULT NULL,
    bio                 TEXT DEFAULT NULL,
    cidade              VARCHAR(100) DEFAULT NULL,
    estado              CHAR(2) DEFAULT NULL,
    genero_principal_id INT UNSIGNED DEFAULT NULL,
    facebook            VARCHAR(255) DEFAULT NULL,
    instagram           VARCHAR(255) DEFAULT NULL,
    twitter             VARCHAR(255) DEFAULT NULL,
    youtube             VARCHAR(255) DEFAULT NULL,
    spotify             VARCHAR(255) DEFAULT NULL,
    site                VARCHAR(255) DEFAULT NULL,
    total_plays         INT UNSIGNED NOT NULL DEFAULT 0,
    total_downloads     INT UNSIGNED NOT NULL DEFAULT 0,
    total_seguidores    INT UNSIGNED NOT NULL DEFAULT 0,
    destaque            TINYINT(1) NOT NULL DEFAULT 0,
    verificado          TINYINT(1) NOT NULL DEFAULT 0,
    status              ENUM('ativo','inativo','pendente','banido') NOT NULL DEFAULT 'pendente',
    created_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at          TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uq_slug (slug),
    UNIQUE KEY uq_usuario (usuario_id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    FOREIGN KEY (genero_principal_id) REFERENCES generos(id) ON DELETE SET NULL,
    INDEX idx_status (status),
    INDEX idx_destaque (destaque),
    INDEX idx_plays (total_plays)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- ÁLBUNS
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS albuns (
    id               INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    artista_id       INT UNSIGNED NOT NULL,
    titulo           VARCHAR(200) NOT NULL,
    slug             VARCHAR(220) NOT NULL,
    descricao        TEXT DEFAULT NULL,
    capa             VARCHAR(255) DEFAULT NULL,
    ano              YEAR DEFAULT NULL,
    genero_id        INT UNSIGNED DEFAULT NULL,
    tipo             ENUM('album','ep','single','coletanea') NOT NULL DEFAULT 'album',
    total_plays      INT UNSIGNED NOT NULL DEFAULT 0,
    total_downloads  INT UNSIGNED NOT NULL DEFAULT 0,
    destaque         TINYINT(1) NOT NULL DEFAULT 0,
    status           ENUM('publicado','rascunho','aguardando') NOT NULL DEFAULT 'rascunho',
    created_at       TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at       TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uq_slug (slug),
    FOREIGN KEY (artista_id) REFERENCES artistas(id) ON DELETE CASCADE,
    FOREIGN KEY (genero_id) REFERENCES generos(id) ON DELETE SET NULL,
    INDEX idx_status (status),
    INDEX idx_destaque (destaque),
    INDEX idx_artista (artista_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- MÚSICAS
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS musicas (
    id               INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    artista_id       INT UNSIGNED NOT NULL,
    album_id         INT UNSIGNED DEFAULT NULL,
    titulo           VARCHAR(200) NOT NULL,
    slug             VARCHAR(220) NOT NULL,
    capa             VARCHAR(255) DEFAULT NULL,
    arquivo          VARCHAR(255) NOT NULL,
    letra            LONGTEXT DEFAULT NULL,
    duracao          INT UNSIGNED DEFAULT 0,
    numero_faixa     SMALLINT UNSIGNED DEFAULT NULL,
    genero_id        INT UNSIGNED DEFAULT NULL,
    subgenero        VARCHAR(100) DEFAULT NULL,
    total_plays      INT UNSIGNED NOT NULL DEFAULT 0,
    total_downloads  INT UNSIGNED NOT NULL DEFAULT 0,
    destaque         TINYINT(1) NOT NULL DEFAULT 0,
    permite_download TINYINT(1) NOT NULL DEFAULT 1,
    status           ENUM('publicado','rascunho','aguardando') NOT NULL DEFAULT 'rascunho',
    created_at       TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at       TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uq_slug (slug),
    FOREIGN KEY (artista_id) REFERENCES artistas(id) ON DELETE CASCADE,
    FOREIGN KEY (album_id) REFERENCES albuns(id) ON DELETE SET NULL,
    FOREIGN KEY (genero_id) REFERENCES generos(id) ON DELETE SET NULL,
    INDEX idx_status (status),
    INDEX idx_destaque (destaque),
    INDEX idx_artista (artista_id),
    INDEX idx_album (album_id),
    INDEX idx_plays (total_plays)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- PLAYLISTS
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS playlists (
    id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT UNSIGNED NOT NULL,
    nome       VARCHAR(200) NOT NULL,
    descricao  TEXT DEFAULT NULL,
    privada    TINYINT(1) NOT NULL DEFAULT 0,
    capa       VARCHAR(255) DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    INDEX idx_usuario (usuario_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

CREATE TABLE IF NOT EXISTS playlist_musicas (
    id          INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    playlist_id INT UNSIGNED NOT NULL,
    musica_id   INT UNSIGNED NOT NULL,
    ordem       INT UNSIGNED NOT NULL DEFAULT 0,
    created_at  TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_pm (playlist_id, musica_id),
    FOREIGN KEY (playlist_id) REFERENCES playlists(id) ON DELETE CASCADE,
    FOREIGN KEY (musica_id) REFERENCES musicas(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- SEGUIDORES
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS seguidores (
    id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT UNSIGNED NOT NULL,
    artista_id INT UNSIGNED NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_seg (usuario_id, artista_id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    FOREIGN KEY (artista_id) REFERENCES artistas(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- CURTIDAS
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS curtidas (
    id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT UNSIGNED NOT NULL,
    musica_id  INT UNSIGNED NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    UNIQUE KEY uq_cur (usuario_id, musica_id),
    FOREIGN KEY (usuario_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    FOREIGN KEY (musica_id) REFERENCES musicas(id) ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- REPRODUÇÕES
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS reproducoes (
    id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT UNSIGNED DEFAULT NULL,
    musica_id  INT UNSIGNED NOT NULL,
    ip         VARCHAR(45) DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (musica_id) REFERENCES musicas(id) ON DELETE CASCADE,
    INDEX idx_musica (musica_id),
    INDEX idx_usuario (usuario_id),
    INDEX idx_data (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- DOWNLOADS
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS downloads (
    id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    usuario_id INT UNSIGNED DEFAULT NULL,
    musica_id  INT UNSIGNED NOT NULL,
    ip         VARCHAR(45) DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (musica_id) REFERENCES musicas(id) ON DELETE CASCADE,
    INDEX idx_musica (musica_id),
    INDEX idx_data (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- BANNERS
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS banners (
    id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    titulo     VARCHAR(200) DEFAULT NULL,
    subtitulo  VARCHAR(300) DEFAULT NULL,
    imagem     VARCHAR(255) DEFAULT NULL,
    link       VARCHAR(500) DEFAULT NULL,
    btn_texto  VARCHAR(100) DEFAULT NULL,
    posicao    VARCHAR(50)  NOT NULL DEFAULT 'home_hero',
    ativo      TINYINT(1)   NOT NULL DEFAULT 1,
    ordem      INT          NOT NULL DEFAULT 0,
    expira_em  DATE         DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- CONFIGURAÇÕES
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS configuracoes (
    id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    chave      VARCHAR(100) NOT NULL,
    valor      TEXT DEFAULT NULL,
    descricao  VARCHAR(300) DEFAULT NULL,
    updated_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    UNIQUE KEY uq_chave (chave)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

-- ------------------------------------------------------------
-- LOGS ADMIN
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS logs_admin (
    id         INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    admin_id   INT UNSIGNED NOT NULL,
    acao       VARCHAR(100) NOT NULL,
    detalhes   TEXT DEFAULT NULL,
    ip         VARCHAR(45) DEFAULT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (admin_id) REFERENCES usuarios(id) ON DELETE CASCADE,
    INDEX idx_admin (admin_id),
    INDEX idx_data (created_at)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

SET FOREIGN_KEY_CHECKS = 1;

-- ============================================================
-- DADOS INICIAIS
-- ============================================================

INSERT INTO generos (nome, slug, cor, ordem) VALUES
('Forró',       'forro',       '#f59e0b', 1),
('Sertanejo',   'sertanejo',   '#10b981', 2),
('Pagode',      'pagode',      '#3b82f6', 3),
('Funk',        'funk',        '#ef4444', 4),
('Axé',         'axe',         '#8b5cf6', 5),
('Gospel',      'gospel',      '#06b6d4', 6),
('MPB',         'mpb',         '#ec4899', 7),
('Rock',        'rock',        '#6366f1', 8),
('Pop',         'pop',         '#14b8a6', 9),
('Rap/Hip-Hop', 'rap-hip-hop', '#f97316', 10),
('Reggae',      'reggae',      '#22c55e', 11),
('Eletrônica',  'eletronica',  '#a855f7', 12),
('Arrocha',     'arrocha',     '#e11d48', 13),
('Piseiro',     'piseiro',     '#84cc16', 14),
('Brega Funk',  'brega-funk',  '#0ea5e9', 15);

INSERT INTO configuracoes (chave, valor, descricao) VALUES
('site_nome',          'SóMp3Top',                                     'Nome do site'),
('site_descricao',     'A maior plataforma de música independente do Brasil', 'Descrição'),
('site_keywords',      'música independente, mp3, artistas, forró, sertanejo', 'Keywords SEO'),
('email_contato',      'contato@somp3top.com',                         'E-mail de contato'),
('manutencao',         '0',                                            'Modo manutenção'),
('cadastro_artistas',  '1',                                            'Permite cadastro de artistas'),
('aprovacao_musicas',  '0',                                            'Requer aprovação de músicas'),
('max_upload_mp3',     '50',                                           'Tamanho máximo MP3 (MB)'),
('max_upload_imagem',  '5',                                            'Tamanho máximo imagem (MB)');

-- Admin padrão: admin@somp3top.com / admin123
-- IMPORTANTE: Rode o arquivo setup.php para criar o admin com hash correto
