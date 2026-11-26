var usuarioModel = require("../models/usuarioModel");

// Regra de pontuacao por eixo:
// diferenca 0 = 25 | diferenca 1 = 18 | diferenca 2 = 10 | diferenca >= 3 = 4.
// Isso permite comparar o perfil do usuario com o requisito da raca.
function calcularPontosPorEixo(valorUsuario, valorRaca) {
    var diferenca = Math.abs(Number(valorUsuario) - Number(valorRaca));

    if (diferenca == 0) {
        return 25;
    } else if (diferenca == 1) {
        return 18;
    } else if (diferenca == 2) {
        return 10;
    } else {
        return 4;
    }
}

// Soma a pontuacao dos 4 eixos do quiz:
// moradia, passeio, tempo sozinho e experiencia.
// Faixa final: 16 a 100 pontos.
function calcularCompatibilidade(perfilUsuario, raca) {
    var total = 0;

    total += calcularPontosPorEixo(perfilUsuario.moradia, raca.min_moradia);
    total += calcularPontosPorEixo(perfilUsuario.passeio, raca.min_passeio);
    total += calcularPontosPorEixo(perfilUsuario.sozinho, raca.max_sozinho);
    total += calcularPontosPorEixo(perfilUsuario.experiencia, raca.exp_requerida);

    return total;
}

// Busca uma raca pelo id dentro da lista carregada do banco.
function buscarRacaPorId(listaRacas, idRaca) {
    for (var i = 0; i < listaRacas.length; i++) {
        if (Number(listaRacas[i].idRaca) == Number(idRaca)) {
            return listaRacas[i];
        }
    }

    return null;
}

function autenticar(req, res) {
    var email = req.body.emailServer;
    var senha = req.body.senhaServer;

    if (email == undefined) {
        res.status(400).send("Seu email está undefined!");
    } else if (senha == undefined) {
        res.status(400).send("Sua senha está indefinida!");
    } else {
        usuarioModel.autenticar(email, senha)
            .then(function (resultadoAutenticar) {
                if (resultadoAutenticar.length == 1) {
                    res.json({
                        id: resultadoAutenticar[0].id,
                        email: resultadoAutenticar[0].email,
                        nome: resultadoAutenticar[0].nome,
                        senha: resultadoAutenticar[0].senha,
                    });
                } else if (resultadoAutenticar.length == 0) {
                    res.status(403).send("Email e/ou senha inválido(s)");
                } else {
                    res.status(403).send("Mais de um usuário com o mesmo login e senha!");
                }
            })
            .catch(function (erro) {
                console.log(erro);
                res.status(500).json(erro.sqlMessage);
            });
    }
}

function cadastrar(req, res) {
    var nome = req.body.nomeServer;
    var email = req.body.emailServer;
    var senha = req.body.senhaServer;

    if (nome == undefined) {
        res.status(400).send("Seu nome está undefined!");
    } else if (email == undefined) {
        res.status(400).send("Seu email está undefined!");
    } else if (senha == undefined) {
        res.status(400).send("Sua senha está undefined!");
    } else {
        usuarioModel.cadastrar(nome, email, senha)
            .then(function (resultado) {
                res.json(resultado);
            })
            .catch(function (erro) {
                console.log(erro);
                res.status(500).json(erro.sqlMessage);
            });
    }
}

function responder(req, res) {
    var idUsuario = req.body.idUsuarioServer;
    var moradia = req.body.moradiaServer;
    var passeio = req.body.passeioServer;
    var sozinho = req.body.sozinhoServer;
    var experiencia = req.body.experienciaServer;
    var desejada = req.body.desejadaServer;

    if (idUsuario == undefined) {
        res.status(400).send("O ID do usuário está undefined!");
    } else if (moradia == undefined) {
        res.status(400).send("Defina sua moradia!");
    } else if (passeio == undefined) {
        res.status(400).send("Escolha o tempo de passeio diário!");
    } else if (sozinho == undefined) {
        res.status(400).send("Quanto tempo o cão ficará só?");
    } else if (experiencia == undefined) {
        res.status(400).send("Quanto tempo de experiência?");
    } else if (desejada == undefined) {
        res.status(400).send("Qual raça deseja?");
    } else {
        // 1) Carrega todas as racas para descobrir a raca escolhida pelo usuario.
        usuarioModel.listarRacas()
            .then(function (racas) {
                var racaDesejada = buscarRacaPorId(racas, desejada);

                if (!racaDesejada) {
                    res.status(404).send("Raça desejada não encontrada.");
                    return;
                }

                var perfilUsuario = {
                    moradia: Number(moradia),
                    passeio: Number(passeio),
                    sozinho: Number(sozinho),
                    experiencia: Number(experiencia)
                };

                // 2) Calcula a compatibilidade da raca desejada com o perfil do usuario.
                var porcentagem = calcularCompatibilidade(perfilUsuario, racaDesejada);

                // 3) Persiste o resultado do quiz para uso na dashboard e nos KPIs globais.
                usuarioModel.inserirRespostaQuiz(
                    idUsuario,
                    desejada,
                    moradia,
                    passeio,
                    sozinho,
                    experiencia,
                    porcentagem
                )
                    .then(function () {
                        res.status(201).json({
                            atualizado: false,
                            mensagem: "Quiz enviado com sucesso!"
                        });
                    })
                    .catch(function (erro) {
                        console.log(erro);
                        res.status(500).json(erro.sqlMessage);
                    });
            })
            .catch(function (erro) {
                console.log(erro);
                res.status(500).json(erro.sqlMessage);
            });
    }
}

function buscarResultadoQuiz(req, res) {
    var idUsuario = req.params.idUsuario;

    if (idUsuario == undefined) {
        res.status(400).send("ID do usuário não enviado.");
    } else {
        usuarioModel.buscarRespostaComRacaDesejada(idUsuario)
            .then(function (resultadoResposta) {
                if (resultadoResposta.length == 0) {
                    res.status(404).send("Usuário ainda não respondeu o quiz.");
                    return;
                }

                usuarioModel.listarRacas()
                    .then(function (racas) {
                        var resposta = resultadoResposta[0];
                        var perfilUsuario = {
                            moradia: Number(resposta.tipo_moradia),
                            passeio: Number(resposta.tempo_passeio),
                            sozinho: Number(resposta.tempo_sozinho),
                            experiencia: Number(resposta.experiencia)
                        };
                        var idRacaDesejada = Number(resposta.idRaca);
                        var compatibilidadeDesejada = Number(resposta.porcentagem_compatibilidade);

                        var melhorRaca = null;
                        var maiorCompatibilidade = -1;
                        var i = 0;

                        // Recalcula a pontuacao para todas as racas e escolhe a maior.
                        while (i < racas.length) {
                            var racaAtual = racas[i];
                            var pontos = calcularCompatibilidade(perfilUsuario, racaAtual);

                            if (pontos > maiorCompatibilidade) {
                                maiorCompatibilidade = pontos;
                                melhorRaca = racaAtual;
                            } else if (pontos == maiorCompatibilidade && Number(racaAtual.idRaca) == idRacaDesejada) {
                                melhorRaca = racaAtual;
                            }

                            i++;
                        }

                        var desejadaAceitavel = compatibilidadeDesejada >= 80;
                        var existeOpcaoMaisIndicada = maiorCompatibilidade > compatibilidadeDesejada;
                        var mensagemRecomendacao = "";

                        // Mensagens finais de recomendacao para exibir na dashboard.
                        if (desejadaAceitavel && existeOpcaoMaisIndicada) {
                            mensagemRecomendacao =
                                "Sua raça desejada tem " + compatibilidadeDesejada + "% e já pode ser aceita. " +
                                "Porém, pelo seu perfil, o cão mais indicado é o " + melhorRaca.nome +
                                " com " + maiorCompatibilidade + "% de Cãopatibilidade.";
                        } else if (desejadaAceitavel && !existeOpcaoMaisIndicada) {
                            mensagemRecomendacao =
                                "Sua raça desejada tem " + compatibilidadeDesejada + "% e já pode ser aceita. " +
                                "Ela também é a opção mais indicada para o seu perfil.";
                        } else {
                            mensagemRecomendacao =
                                "Sua raça desejada foi o " + resposta.nome + " com " + compatibilidadeDesejada +
                                "% de compatibilidade. Pelo seu perfil, o cão mais indicado é o " +
                                melhorRaca.nome + " com " + maiorCompatibilidade + "% de Cãopatibilidade.";
                        }

                        res.status(200).json({
                            perfilUsuario: perfilUsuario,
                            racaDesejada: {
                                id: idRacaDesejada,
                                nome: resposta.nome,
                                eixos: {
                                    moradia: Number(resposta.min_moradia),
                                    passeio: Number(resposta.min_passeio),
                                    sozinho: Number(resposta.max_sozinho),
                                    experiencia: Number(resposta.exp_requerida)
                                },
                                compatibilidade: compatibilidadeDesejada
                            },
                            racaCompativel: {
                                id: Number(melhorRaca.idRaca),
                                nome: melhorRaca.nome,
                                compatibilidade: Number(maiorCompatibilidade),
                                eixos: {
                                    moradia: Number(melhorRaca.min_moradia),
                                    passeio: Number(melhorRaca.min_passeio),
                                    sozinho: Number(melhorRaca.max_sozinho),
                                    experiencia: Number(melhorRaca.exp_requerida)
                                }
                            },
                            analiseCompatibilidade: {
                                desejadaAceitavel: desejadaAceitavel,
                                existeOpcaoMaisIndicada: existeOpcaoMaisIndicada,
                                mensagem: mensagemRecomendacao
                            }
                        });
                    })
                    .catch(function (erro) {
                        console.log(erro);
                        res.status(500).json(erro.sqlMessage);
                    });
            })
            .catch(function (erro) {
                console.log(erro);
                res.status(500).json(erro.sqlMessage);
            });
    }
}

function buscarKpisQuiz(req, res) {
    // Executa consultas em paralelo para reduzir tempo de resposta da dashboard.
    Promise.all([
        usuarioModel.buscarRacaMaisQuerida(),
        usuarioModel.buscarTotalPessoasQuiz(),
        usuarioModel.listarRespostasQuiz(),
        usuarioModel.listarRacas(),
        usuarioModel.buscarTopRacasQueridas(5)
    ]).then(function (resultados) {
        var racaMaisQueridaResultado = resultados[0];
        var totalPessoasResultado = resultados[1];
        var respostasQuiz = resultados[2];
        var racas = resultados[3];
        var topRacasResultado = resultados[4];

        var totalPessoas = 0;
        if (totalPessoasResultado.length > 0) {
            totalPessoas = Number(totalPessoasResultado[0].totalPessoas);
        }

        var contagemIndicacoes = {};
        for (var i = 0; i < respostasQuiz.length; i++) {
            var perfil = {
                moradia: Number(respostasQuiz[i].tipo_moradia),
                passeio: Number(respostasQuiz[i].tempo_passeio),
                sozinho: Number(respostasQuiz[i].tempo_sozinho),
                experiencia: Number(respostasQuiz[i].experiencia)
            };

            var melhorRaca = null;
            var melhorPontos = -1;

            // Para cada resposta, identifica qual raca teria a maior aderencia.
            for (var j = 0; j < racas.length; j++) {
                var pontos = calcularCompatibilidade(perfil, racas[j]);
                if (pontos > melhorPontos) {
                    melhorPontos = pontos;
                    melhorRaca = racas[j];
                }
            }

            if (melhorRaca) {
                var chave = String(melhorRaca.idRaca);
                if (contagemIndicacoes[chave] == undefined) {
                    contagemIndicacoes[chave] = 0;
                }
                contagemIndicacoes[chave] += 1;
            }
        }

        var idMaisIndicado = null;
        var totalIndicacoes = 0;
        // Escolhe a raca com maior numero de "primeiro lugar" entre todos os usuarios.
        for (var idRaca in contagemIndicacoes) {
            if (contagemIndicacoes[idRaca] > totalIndicacoes) {
                totalIndicacoes = contagemIndicacoes[idRaca];
                idMaisIndicado = Number(idRaca);
            }
        }

        var racaMaisIndicada = null;
        if (idMaisIndicado != null) {
            racaMaisIndicada = buscarRacaPorId(racas, idMaisIndicado);
        }

        var racaMaisQuerida = null;
        if (racaMaisQueridaResultado.length > 0) {
            racaMaisQuerida = {
                id: Number(racaMaisQueridaResultado[0].idRaca),
                nome: racaMaisQueridaResultado[0].nome,
                totalEscolhas: Number(racaMaisQueridaResultado[0].totalEscolhas)
            };
        }

        res.status(200).json({
            kpis: {
                caoMaisIndicado: racaMaisIndicada
                    ? {
                        id: Number(racaMaisIndicada.idRaca),
                        nome: racaMaisIndicada.nome,
                        totalIndicacoes: Number(totalIndicacoes)
                    }
                    : null,
                caoMaisQuerido: racaMaisQuerida,
                pessoasQueFizeramQuiz: totalPessoas
            },
            topRacasQueridas: topRacasResultado
        });
    }).catch(function (erro) {
        console.log(erro);
        res.status(500).json(erro.sqlMessage);
    });
}

module.exports = {
    autenticar,
    cadastrar,
    responder,
    buscarResultadoQuiz,
    buscarKpisQuiz
};
