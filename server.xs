escuta(3000, (req, res) => {
  grita-ae(req.metodo, req.url)

  se-pah (req.url == "/") {
    res.enviar("Bem-vindo ao XanaScript Server!")
  } ai se-pah (req.url == "/json") {
    res.json({ mensagem: "Olá!", versao: "2.0" })
  } ai se-pah (req.url == "/api") {
    cria dados = {
      status: "ok",
      linguagem: "XanaScript",
      features: ["classes", "wasm", "pattern-matching"]
    }
    res.json(dados)
  } ai {
    res.status(404).enviar("404 - Rota não encontrada")
  }
})

grita-ae("Servidor rodando em http://localhost:3000")
grita-ae("Pressione Ctrl+C para parar.")