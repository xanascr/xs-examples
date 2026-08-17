traz-ai "./express.xs" as ROTA

cria app = ROTA.cria()

app.use((req, res, next) => {
  grita-ae("->", req.metodo, req.url)
  next()
})

app.use((req, res, next) => {
  req.usuario = { nome: "Anonimo", role: "guest" }
  next()
})

app.get("/", (req, res) => {
  res.enviar("Bem-vindo ao XanaScript Express! Tente /json, /api, /user/123", "text/html")
})

app.get("/json", (req, res) => {
  res.json({
    mensagem: "XanaScript Express",
    versao: "2.0",
    features: ["rotas", "middleware", "params", "query"],
    autor: "@flazo0"
  })
})

app.get("/api", (req, res) => {
  res.json({
    status: "ok",
    usuario: req.usuario,
    linguagem: "XanaScript"
  })
})

app.get("/user/:id", (req, res) => {
  res.json({
    usuario: {
      id: req.params.id,
      nome: "Usuario " + req.params.id,
      email: "user" + req.params.id + "@email.com"
    },
    consulta: req.query
  })
})

app.get("/search", (req, res) => {
  res.json({
    termo: req.query.q || "vazio",
    pagina: req.query.page || 1,
    resultados: ["item1", "item2", "item3"]
  })
})

app.ouvir(3333, () => {
  grita-ae("")
  grita-ae("  Fire app rodando em http://localhost:3333")
  grita-ae("")
})