var database = require("../database/config");

function autenticar(email, senha) {
    // SELECT de autenticacao para login.
    var instrucaoSql = `
        SELECT id, nome, email, senha
        FROM usuario
        WHERE email = '${email}' AND senha = '${senha}';
    `;

    return database.executar(instrucaoSql);
}

function cadastrar(nome, email, senha) {
    // INSERT de cadastro de novo usuario.
    var instrucaoSql = `
        INSERT INTO usuario (nome, email, senha)
        VALUES ('${nome}', '${email}', '${senha}');
    `;

    return database.executar(instrucaoSql);
}

function inserirRespostaQuiz(fkUsuario, fkRacaDesejada, tipo_moradia, tempo_passeio, tempo_sozinho, experiencia, porcentagem_compatibilidade) {
    // INSERT da resposta do quiz com a pontuacao final calculada no controller.
    var instrucaoSql = `
        INSERT INTO resposta_quiz
        (fkUsuario, fkRacaDesejada, tipo_moradia, tempo_passeio, tempo_sozinho, experiencia, porcentagem_compatibilidade)
        VALUES
        (${fkUsuario}, ${fkRacaDesejada}, ${tipo_moradia}, ${tempo_passeio}, ${tempo_sozinho}, ${experiencia}, ${porcentagem_compatibilidade});
    `;

    return database.executar(instrucaoSql);
}

function buscarRespostaComRacaDesejada(idUsuario) {
    // SELECT + JOIN: traz a ultima resposta do usuario junto dos dados da raca desejada.
    var instrucaoSql = `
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
        WHERE rq.fkUsuario = ${idUsuario}
        ORDER BY rq.dtResposta DESC, rq.idResposta DESC
        LIMIT 1;
    `;

    return database.executar(instrucaoSql);
}

function listarRacas() {
    // SELECT de base para os calculos de compatibilidade entre perfil e raca.
    var instrucaoSql = `
        SELECT idRaca, nome, min_moradia, min_passeio, max_sozinho, exp_requerida
        FROM raca
        ORDER BY idRaca;
    `;

    return database.executar(instrucaoSql);
}

function listarRespostasQuiz() {
    // SELECT de todas as respostas para calcular KPIs globais da dashboard.
    var instrucaoSql = `
        SELECT fkUsuario, fkRacaDesejada, tipo_moradia, tempo_passeio, tempo_sozinho, experiencia
        FROM resposta_quiz;
    `;

    return database.executar(instrucaoSql);
}

function buscarRacaMaisQuerida() {
    // SELECT agregado: raca mais escolhida pelos usuarios.
    var instrucaoSql = `
        SELECT r.idRaca, r.nome, COUNT(*) AS totalEscolhas
        FROM resposta_quiz rq
        INNER JOIN raca r ON r.idRaca = rq.fkRacaDesejada
        GROUP BY r.idRaca, r.nome
        ORDER BY totalEscolhas DESC
        LIMIT 1;
    `;

    return database.executar(instrucaoSql);
}

function buscarTopRacasQueridas(limite) {
    // SELECT agregado com LIMIT para montar o grafico Top 5 da dashboard.
    var instrucaoSql = `
        SELECT r.nome, COUNT(*) AS totalEscolhas
        FROM resposta_quiz rq
        INNER JOIN raca r ON r.idRaca = rq.fkRacaDesejada
        GROUP BY r.idRaca, r.nome
        ORDER BY totalEscolhas DESC
        LIMIT ${limite};
    `;

    return database.executar(instrucaoSql);
}

function buscarTotalPessoasQuiz() {
    // SELECT de total de respostas registradas no quiz.
    var instrucaoSql = `
        SELECT COUNT(*) AS totalPessoas
        FROM resposta_quiz;
    `;

    return database.executar(instrucaoSql);
}

module.exports = {
    autenticar,
    cadastrar,
    inserirRespostaQuiz,
    buscarRespostaComRacaDesejada,
    listarRacas,
    listarRespostasQuiz,
    buscarRacaMaisQuerida,
    buscarTopRacasQueridas,
    buscarTotalPessoasQuiz
};
