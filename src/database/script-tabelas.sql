-- Projeto Cãopatível

CREATE DATABASE caopativel;
USE caopativel;


CREATE TABLE usuario (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(60) NOT NULL,
    email VARCHAR(60) UNIQUE NOT NULL,
    senha VARCHAR(60) NOT NULL
);


CREATE TABLE raca (
    idRaca INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    porte VARCHAR(20) NOT NULL,
    min_passeio TINYINT NOT NULL,   -- 1: <30min | 2: 30-60min | 3: 1-2h | 4: >2h
    min_moradia TINYINT NOT NULL,   -- 1: Ap Pequeno | 2: Ap Médio | 3: Casa | 4: Sítio/Quintal
    max_sozinho TINYINT NOT NULL,   -- 1: >8h | 2: 4-8h | 3: <4h | 4: Quase nunca
    exp_requerida TINYINT NOT NULL -- 1: Iniciante | 2: Intermediário | 3: Experiente
);

-- 3. Tabela de Respostas do Quiz e Avaliação de Compatibilidade
CREATE TABLE resposta_quiz (
    idResposta INT PRIMARY KEY AUTO_INCREMENT,
    fkUsuario INT NOT NULL,
    fkRacaDesejada INT NOT NULL,
    tipo_moradia TINYINT NOT NULL,
    tempo_passeio TINYINT NOT NULL,
    tempo_sozinho TINYINT NOT NULL,
    experiencia TINYINT NOT NULL,
    porcentagem_compatibilidade INT NOT NULL, -- Valor de 0 a 100 para o Chart.js
    dtResposta DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (fkUsuario) REFERENCES usuario(id),
    FOREIGN KEY (fkRacaDesejada) REFERENCES raca(idRaca)
);


-- Carga Inicial de Dados (INSERTS DAS 15 RAÇAS DEFINIDAS)

INSERT INTO raca (nome, porte, min_passeio, min_moradia, max_sozinho, exp_requerida) VALUES
('Pastor Alemão', 'Grande', 3, 3, 2, 3),
('Vira-Lata Caramelo', 'Médio', 2, 1, 1, 1),
('Dálmata', 'Grande', 4, 3, 2, 2),
('Vira-Lata Fiapo de Manga', 'Médio/Pequeno', 2, 1, 1, 1),
('Dobermann', 'Grande', 4, 3, 3, 3),
('Husky Siberiano', 'Grande', 4, 3, 2, 2),
('Labrador Retriever', 'Grande', 3, 3, 2, 1),
('Lhasa Apso', 'Pequeno', 1, 1, 1, 2),
('Pastor Belga Malinois', 'Grande', 4, 4, 4, 3),
('Pinscher', 'Pequeno', 1, 1, 2, 2),
('American Pit Bull Terrier', 'Médio/Grande', 4, 3, 2, 3),
('Poodle (Toy/Anão)', 'Pequeno', 2, 1, 2, 1),
('Pug', 'Pequeno', 1, 1, 2, 1),
('Dachshund (Salsicha Lendário)', 'Pequeno', 2, 1, 2, 2),
('Yorkshire Terrier', 'Pequeno', 1, 1, 2, 2);