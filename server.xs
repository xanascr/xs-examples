PARTIU()
// ⚡ Servidor HTTP com XanaScript
// Uso: xs run examples/server.xs
// Depois acesse: http://localhost:3000

CRIA SERVIDOR(3000, (req, res) => {
  SOLTA O GRITO("➜", req.metodo, req.url)

  SE LIGA SO (req.url == "/") {
    res.enviar("Bem-vindo ao XanaScript Server!")
  } SENAO SE LIGA SO (req.url == "/json") {
    res.json({ mensagem: "Olá!", versao: "2.0" })
  } SENAO SE LIGA SO (req.url == "/api") {
    CRIA dados = {
      status: "ok",
      linguagem: "XanaScript",
      features: ["classes", "wasm", "pattern-matching"]
    }
    res.json(dados)
  } SENAO {
    res.status(404).enviar("404 - Rota não encontrada :(")
  }
})

SOLTA O GRITO("Servidor rodando em http://localhost:3000")
SOLTA O GRITO("Pressione Ctrl+C para parar.")
ACABOU()
