// ⚡ App web com Express-like em XanaScript
// Uso: xs run examples/app.xs
// Depois acesse: http://localhost:3333

PARTIU()

// Importa o framework Express-like
IMPORTA "./express.xs" as ROTA

// Cria aplicacao
CRIA app = ROTA.cria()

// Middleware global: loga requisicoes
app.use((req, res, next) => {
  SOLTA O GRITO("->", req.metodo, req.url)
  next()
})

// Middleware de autenticacao fake
app.use((req, res, next) => {
  req.usuario = { nome: "Anonimo", role: "guest" }
  next()
})

// Rotas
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

// Rota com parametro :id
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

// Rota com query string
app.get("/search", (req, res) => {
  res.json({
    termo: req.query.q || "vazio",
    pagina: req.query.page || 1,
    resultados: ["item1", "item2", "item3"]
  })
})

// Inicia servidor
app.ouvir(3333, () => {
  SOLTA O GRITO("")
  SOLTA O GRITO("  Fire app rodando em http://localhost:3333")
  SOLTA O GRITO("")
})

ACABOU()
