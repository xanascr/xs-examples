// ⚡ Express.js para XanaScript
// Framework web minimalista estilo Express
//
// Uso:
//   IMPORTA "./express.xs" as ROTA
//   CRIA app = ROTA.cria()
//   app.get("/", (req, res) => { res.enviar("Oi") })
//   app.ouvir(3000)

// Converte /user/:id/posts/:pid pra regex
CHAMA ESSE CARA pathToRegex(caminho) {
  CRIA regexStr = "^"
  CRIA paramNames = []
  CRIA i = 0

  REPETE AI (i < TAMANHO(caminho)) {
    SE LIGA SO (caminho[i] == ":") {
      CRIA paramName = ""
      i++
      REPETE AI (i < TAMANHO(caminho) && caminho[i] != "/") {
        paramName = paramName + caminho[i]
        i++
      }
      paramNames[TAMANHO(paramNames)] = paramName
      regexStr = regexStr + "([^/]+)"
    } SENAO {
      regexStr = regexStr + caminho[i]
      i++
    }
  }

  regexStr = regexStr + "$"

  VOLTA {
    regex: regexStr,
    params: paramNames
  }
}

// Extrai query string: "?nome=Joao&age=30" -> { nome: "Joao", age: "30" }
CHAMA ESSE CARA parseQuery(queryStr) {
  CRIA query = {}
  SE LIGA SO (queryStr != "" && queryStr != nil) {
    CRIA parts = DIVIDE_TEXTO(queryStr, "&")
    REPETE NA MORAL (CRIA i = 0; i < TAMANHO(parts); i++) {
      CRIA kv = DIVIDE_TEXTO(parts[i], "=")
      SE LIGA SO (TAMANHO(kv) == 2) {
        query[kv[0]] = DECODIFICA_URL(kv[1])
      }
    }
  }
  VOLTA query
}

// Cria uma nova aplicacao Rota
CHAMA ESSE CARA cria() {
  CRIA rotas = []
  CRIA middlewares = []

  // Handler interno: processa requisicao
  CHAMA ESSE CARA handler(req, res) {
    // Executa middlewares primeiro
    CHAMA ESSE CARA runMiddleware(idx) {
      SE LIGA SO (idx < TAMANHO(middlewares)) {
        middlewares[idx](req, res, () => {
          runMiddleware(idx + 1)
        })
      } SENAO {
        CRIA encontrou = FALSO
        REPETE NA MORAL (CRIA j = 0; j < TAMANHO(rotas); j++) {
          CRIA rota = rotas[j]
          SE LIGA SO (rota.metodo == "ALL" || rota.metodo == req.metodo) {
            SE LIGA SO (req.url ~= rota.regex) {
              CRIA params = {}
              SE LIGA SO (TAMANHO(rota.paramNames) > 0) {
                CRIA matches = ENCONTRA(req.url, rota.regex)
                REPETE NA MORAL (CRIA k = 1; k < TAMANHO(matches); k++) {
                  params[rota.paramNames[k - 1]] = matches[k]
                }
              }
              req.params = params
              rota.handler(req, res)
              encontrou = VERDADEIRO
              VOA()
            }
          }
        }

        SE LIGA SO (!encontrou) {
          res.status(404).json({ erro: "Rota nao encontrada", url: req.url })
        }
      }
    }

    // Parseia query string
    CRIA queryParts = DIVIDE_TEXTO(req.url, "?")
    req.query = TAMANHO(queryParts) > 1 ? parseQuery(queryParts[1]) : {}
    req.path = queryParts[0]

    runMiddleware(0)
  }

  // Objeto app com metodos de rota
  CRIA app = {

    get: (caminho, handlerFn) => {
      CRIA parsed = pathToRegex(caminho)
      rotas[TAMANHO(rotas)] = {
        metodo: "GET",
        regex: parsed.regex,
        paramNames: parsed.params,
        handler: handlerFn
      }
    },

    post: (caminho, handlerFn) => {
      CRIA parsed = pathToRegex(caminho)
      rotas[TAMANHO(rotas)] = {
        metodo: "POST",
        regex: parsed.regex,
        paramNames: parsed.params,
        handler: handlerFn
      }
    },

    put: (caminho, handlerFn) => {
      CRIA parsed = pathToRegex(caminho)
      rotas[TAMANHO(rotas)] = {
        metodo: "PUT",
        regex: parsed.regex,
        paramNames: parsed.params,
        handler: handlerFn
      }
    },

    deletar: (caminho, handlerFn) => {
      CRIA parsed = pathToRegex(caminho)
      rotas[TAMANHO(rotas)] = {
        metodo: "DELETE",
        regex: parsed.regex,
        paramNames: parsed.params,
        handler: handlerFn
      }
    },

    use: (middlewareFn) => {
      middlewares[TAMANHO(middlewares)] = middlewareFn
    },

    ouvir: (porta, callback) => {
      CRIA SERVIDOR(porta, (req, res) => {
        handler(req, res)
      })
      SE LIGA SO (callback) {
        callback()
      }
    }
  }

  VOLTA app
}

EXPORTA cria
