DROP DATABASE IF EXISTS biblioteca;
CREATE DATABASE biblioteca CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE biblioteca;

CREATE TABLE autores (
    id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(100) NOT NULL,
    nacionalidade VARCHAR(50),
    data_nascimento DATE,
    biografia TEXT
) ENGINE=InnoDB;

CREATE TABLE categorias (
    id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(30) NOT NULL UNIQUE,
    descricao VARCHAR(100)
) ENGINE=InnoDB;

CREATE TABLE livros (
    id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    titulo VARCHAR(100) NOT NULL,
    isbn CHAR(13) NOT NULL UNIQUE CHECK (CHAR_LENGTH(isbn) = 13),
    categoria_id INT UNSIGNED NOT NULL,
    ano YEAR,
    numero_paginas INT UNSIGNED CHECK (numero_paginas > 0),
    preco_reposicao DECIMAL(8,2),
    quantidade_estoque INT UNSIGNED NOT NULL DEFAULT 1,
    status ENUM('disponivel', 'manutencao', 'descontinuado') NOT NULL DEFAULT 'disponivel',
    atualizado_em DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP ON UPDATE CURRENT_TIMESTAMP,
    FOREIGN KEY (categoria_id) REFERENCES categorias(id) ON DELETE RESTRICT
) ENGINE=InnoDB;
CREATE TABLE autores_livros(
    autor_id INT UNSIGNED NOT NULL,
    FOREIGN KEY (autor_id) REFERENCES autores(id) ON DELETE RESTRICT,
    livro_id INT UNSIGNED NOT NULL,
    FOREIGN KEY (livro_id) REFERENCES livros(id) ON DELETE RESTRICT,
    PRIMARY KEY(autor_id,livro_id)
) ENGINE=InnoDB;
CREATE TABLE categorias_livros(
    categoria_id INT UNSIGNED NOT NULL,
    livro_id INT UNSIGNED NOT NULL,
    FOREIGN KEY (categoria_id) REFERENCES categorias(id) ON DELETE CASCADE,
    FOREIGN KEY (livro_id) REFERENCES livros(id) ON DELETE CASCADE,
    PRIMARY KEY (categoria_id, livro_id)
) ENGINE = InnoDB;
CREATE TABLE membros (
    id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    documento VARCHAR(20) NOT NULL UNIQUE,
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    telefone VARCHAR(30),
    data_de_cadastro DATE NOT NULL DEFAULT CURDATE(),
    ativo BOOLEAN NOT NULL DEFAULT 1
) ENGINE=InnoDB;

CREATE TABLE emprestimos (
    id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    livro_id INT UNSIGNED NOT NULL,
    membro_id INT UNSIGNED NOT NULL,
    data_hora DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    data_prevista_devolucao DATE NOT NULL,
    data_devolucao DATE,
    multa DECIMAL(8,2) NOT NULL DEFAULT 0.00,
    FOREIGN KEY (livro_id) REFERENCES livros(id) ON DELETE RESTRICT,
    FOREIGN KEY (membro_id) REFERENCES membros(id) ON DELETE RESTRICT
) ENGINE=InnoDB;

CREATE TABLE reservas (
    id INT UNSIGNED PRIMARY KEY AUTO_INCREMENT,
    livro_id INT UNSIGNED NOT NULL,
    membro_id INT UNSIGNED NOT NULL,
    data_hora_reserva DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    situacao ENUM('pendente', 'atendida', 'cancelada') NOT NULL DEFAULT 'pendente',
    CONSTRAINT uq_livro_membro_data_hora UNIQUE (livro_id, membro_id, data_hora_reserva),
    FOREIGN KEY (livro_id) REFERENCES livros(id) ON DELETE CASCADE,
    FOREIGN KEY (membro_id) REFERENCES membros(id) ON DELETE CASCADE
) ENGINE=InnoDB;