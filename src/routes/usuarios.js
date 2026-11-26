var express = require("express");
var router = express.Router();

var usuarioController = require("../controllers/usuarioController");

// Retorna o resultado do quiz do usuario (raca desejada x raca mais compativel).
router.get("/quiz-resultado/:idUsuario", function (req, res) {
    usuarioController.buscarResultadoQuiz(req, res);
});

// Retorna KPIs globais da dashboard (mais querido, total de respostas e top 5).
router.get("/quiz-kpis", function (req, res) {
    usuarioController.buscarKpisQuiz(req, res);
});

// Recebe as respostas do quiz, calcula a compatibilidade e persiste no banco.
router.post("/responder", function (req, res) {
    usuarioController.responder(req, res);
})
//Recebendo os dados do html e direcionando para a função cadastrar de usuarioController.js
router.post("/cadastrar", function (req, res) {
    usuarioController.cadastrar(req, res);
})

router.post("/autenticar", function (req, res) {
    usuarioController.autenticar(req, res);
});

module.exports = router;
