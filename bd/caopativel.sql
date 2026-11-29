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

INSERT INTO raca (nome, porte, min_passeio, min_moradia, max_sozinho, exp_requerida, tags, descricao) VALUES
('Pastor Alemão', 'Grande', 3, 3, 2, 3, 'Guarda, Inteligência de Trabalho, Leal, Equilibrado', 'Cão de trabalho e guarda de excelência. Necessita de espaço amplo, estímulo mental e exercícios físicos diários.'),
('Vira-Lata Caramelo', 'Médio', 2, 1, 1, 1, 'Excelente Custo Benefício, Imune, Sem Frescura, Adaptável', 'O maior símbolo brasileiro. Altíssima adaptabilidade, ótimo custo-benefício, resistente e afetuoso para qualquer rotina.'),
('Dálmata', 'Grande', 4, 3, 2, 2, 'Atleta Resistente, Pintado, Energético, Independente', 'Histórico de alta resistência física para longas corridas. Exige tutores muito ativos e rotina diária de exercícios.'),
('Vira-Lata Fiapo de Manga', 'Médio/Pequeno', 2, 1, 1, 1, 'Sensacional, Baixa Manutenção, Rústico, Companheiro', 'O clássico vira-lata de pelo espetado. Extremamente esperto, companheiro, rústico e perfeito para qualquer ambiente.'),
('Dobermann', 'Grande', 4, 3, 3, 3, 'Guarda Família, Leal, Atleta, Protetor', 'Cão de guarda imponente e muito apegado à família. Exige drenagem diária de energia e tutor firme no manejo.'),
('Husky Siberiano', 'Grande', 4, 3, 2, 2, 'Pelagem Densa, Uivador, Atleta de Matilha, Frio', 'Cão de alta resistência e pelagem exuberante. Exige rotina de escovação, passeios longos e atenção contra fugas.'),
('Labrador Retriever', 'Grande', 3, 3, 2, 1, 'Amigável, Ama Água, Ativo, Excelente para Família', 'Extremamente dócil, brincalhão e familiar. Necessita de rotina frequente de exercícios para evitar obesidade.'),
('Lhasa Apso', 'Pequeno', 1, 1, 1, 2, 'Calmo, Independente, Guarda de Ambiente, Pelagem Longa', 'Cão de companhia calmo e reservado. Tolera bem ficar sozinho durante a rotina do tutor e vive bem em apartamentos.'),
('Pastor Belga Malinois', 'Grande', 4, 4, 4, 3, 'Trabalho Extremo, Alta Energia, Foco Absoluto, Exige Manejo', 'Cão de trabalho de alta performance. Requer tutores muito experientes e grande espaço aberto para gastar energia.'),
('Pinscher', 'Pequeno', 1, 1, 2, 2, 'Pequeno Porte, Alerta, Valente, Ideal para Apê', 'Pequeno no tamanho e gigante na atitude. Excelente alarme natural, adapta-se bem a apartamentos.'),
('American Pit Bull Terrier', 'Médio/Grande', 4, 3, 2, 3, 'Forte, Foco em Temperamento, Ativo, Afetuoso', 'Atleta de altíssima energia. Exige tutores comprometidos com passeios vigorosos, estímulo mental e adestramento.'),
('Poodle (Toy/Anão)', 'Pequeno', 2, 1, 2, 1, 'Inteligência Alta, Hipoalergênico, Família, Companheiro', 'Uma das raças mais inteligentes do mundo. Adapta-se fácil a apartamentos, solta pouco pelo e é ótimo para famílias.'),
('Pug', 'Pequeno', 1, 1, 2, 1, 'Baixa Energia, Ideal Apê, Carinhoso, Braquiocefálico', 'Companheiro tranquilo para ambientes internos. Passeios curtos devido à sensibilidade respiratória.'),
('Dachshund (Salsicha Lendário)', 'Pequeno', 2, 1, 2, 2, 'Lendário, Corajoso, Caçador, Fiel, Característico', 'O lendário cão rebaixado. Corajoso, curioso e cheio de personalidade. Excelente para apartamentos, mas requer cuidado com a coluna.'),
('Yorkshire Terrier', 'Pequeno', 1, 1, 2, 2, 'Porte Mini, Pelagem Longa, Alerta, Vida em Apartamento', 'Porte pequeno com temperamento alerta. Excelente para apartamentos, exigindo cuidados periódicos com a pelagem.');


use caopativel;
SHOW TABLES;
SELECT idRaca, nome, porte, tags FROM raca;
select * from usuario;
select * from resposta_quiz;
SHOW INDEX FROM resposta_quiz;
SHOW INDEX FROM resposta_quiz;
SHOW INDEX FROM resposta_quiz;



-- SELECTS DA API 

-- login
SELECT id, nome, email, senha
FROM usuario
WHERE email = 'email' AND senha = 'senha';


-- Resultado do quiz do usuário (com JOIN na raça)
SELECT
    rq.fkUsuario,
    rq.fkRacaDesejada,
    rq.tipo_moradia,
    rq.tempo_passeio,
    rq.tempo_sozinho,
    rq.experiencia,
    rq.porcentagem_compatibilidade,
    r.idRaca,
    r.nome,
    r.min_moradia,
    r.min_passeio,
    r.max_sozinho,
    r.exp_requerida
FROM resposta_quiz rq
INNER JOIN raca r ON r.idRaca = rq.fkRacaDesejada
WHERE rq.fkUsuario = 2
ORDER BY rq.dtResposta DESC, rq.idResposta DESC
LIMIT 1;


-- Listar raças

SELECT idRaca, nome, min_moradia, min_passeio, max_sozinho, exp_requerida
FROM raca
ORDER BY idRaca;



-- Listar respostas do quiz (base para KPIs)

SELECT fkUsuario, fkRacaDesejada, tipo_moradia, tempo_passeio, tempo_sozinho, experiencia
FROM resposta_quiz;


-- Raça mais querida

SELECT r.idRaca, r.nome, COUNT(*) AS totalEscolhas
FROM resposta_quiz rq
INNER JOIN raca r ON r.idRaca = rq.fkRacaDesejada
GROUP BY r.idRaca, r.nome
ORDER BY totalEscolhas DESC
LIMIT 1;


--  Top raças mais queridas (Top N)

SELECT r.nome, COUNT(*) AS totalEscolhas
FROM resposta_quiz rq
INNER JOIN raca r ON r.idRaca = rq.fkRacaDesejada
GROUP BY r.idRaca, r.nome
ORDER BY totalEscolhas DESC
LIMIT 1;

-- Total de pessoas que fizeram quiz
SELECT COUNT(*) AS totalPessoas
FROM resposta_quiz;


-- SELECT auxiliar no SQL de banco (script)

SELECT idRaca, nome, porte FROM raca;


