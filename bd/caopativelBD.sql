-- ========================================================
-- BD do Projeto Cãopatível
-- Autor: Adriano Alves (SPTech)

CREATE DATABASE caopativel;
USE caopativel;

-- 1. Tabela de Usuários (Autenticação web-data-viz)
CREATE TABLE usuario (
    idUsuario INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(60) NOT NULL,
    email VARCHAR(60) UNIQUE NOT NULL,
    senha VARCHAR(60) NOT NULL
);

-- 2. Tabela de Catálogo de Raças e Requisitos Mínimos
CREATE TABLE raca (
    idRaca INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(50) NOT NULL,
    porte VARCHAR(20) NOT NULL,
    min_passeio TINYINT NOT NULL,   -- 1: <30min | 2: 30-60min | 3: 1-2h | 4: >2h
    min_moradia TINYINT NOT NULL,   -- 1: Ap Pequeno | 2: Ap Médio | 3: Casa | 4: Sítio/Quintal
    max_sozinho TINYINT NOT NULL,   -- 1: >8h | 2: 4-8h | 3: <4h | 4: Quase nunca
    exp_requerida TINYINT NOT NULL, -- 1: Iniciante | 2: Intermediário | 3: Experiente
    tags VARCHAR(200) NOT NULL,
    descricao TEXT NOT NULL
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
    is_compativel TINYINT NOT NULL,           -- 1 = Compatível | 0 = Incompatível
    dtResposta DATETIME DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (fkUsuario) REFERENCES usuario(idUsuario),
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


SHOW TABLES;
SELECT idRaca, nome, porte, tags FROM raca;