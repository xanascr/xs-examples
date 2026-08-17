resolve pathToRegex(caminho) {
  cria regexStr = "^"
  cria paramNames = []
  cria i = 0

  repete-enquanto (i < tamanho(caminho)) {
    se-pah (caminho[i] == ":") {
      cria paramName = ""
      i++
      repete-enquanto (i < tamanho(caminho) && caminho[i] != "/") {
        paramName = paramName + caminho[i]
        i++
      }
      paramNames[tamanho(paramNames)] = paramName
      regexStr = regexStr + "([^/]+)"
    } ai {
      regexStr = regexStr + caminho[i]
      i++
    }
  }

  regexStr = regexStr + "$"

  volta {
    regex: regexStr,
    params: paramNames
  }
}

resolve parseQuery(queryStr) {
  cria query = {}
  se-pah (queryStr != "" && queryStr != nulo) {
    cria parts = divide-texto(queryStr, "&")
    repete-na-moral (cria i = 0; i < tamanho(parts); i++) {
      cria kv = divide-texto(parts[i], "=")
      se-pah (tamanho(kv) == 2) {
        query[kv[0]] = decodifica-url(kv[1])
      }
    }
  }
  volta query
}

resolve cria() {
  cria rotas = []
  cria middlewares = []

  resolve handler(req, res) {
    resolve runMiddleware(idx) {
      se-pah (idx < tamanho(middlewares)) {
        middlewares[idx](req, res, () => {
          runMiddleware(idx + 1)
        })
      } ai {
        cria encontrou = falso
        repete-na-moral (cria j = 0; j < tamanho(rotas); j++) {
          cria rota = rotas[j]
          se-pah (rota.metodo == "ALL" || rota.metodo == req.metodo) {
            se-pah (req.path ~= rota.regex) {
              cria params = {}
              se-pah (tamanho(rota.paramNames) > 0) {
                cria matches = encontra(req.path, rota.regex)
                repete-na-moral (cria k = 1; k < tamanho(matches); k++) {
                  params[rota.paramNames[k - 1]] = matches[k]
                }
              }
              req.params = params
              rota.handler(req, res)
              encontrou = verdadeiro
              mete-o-pe()
            }
          }
        }

        se-pah (!encontrou) {
          res.status(404).json({ erro: "Rota nao encontrada", url: req.url })
        }
      }
    }

    cria queryParts = divide-texto(req.url, "?")
    req.query = tamanho(queryParts) > 1 ? parseQuery(queryParts[1]) : {}
    req.path = queryParts[0]

    runMiddleware(0)
  }

  cria app = {

    get: (caminho, handlerFn) => {
      cria parsed = pathToRegex(caminho)
      rotas[tamanho(rotas)] = {
        metodo: "GET",
        regex: parsed.regex,
        paramNames: parsed.params,
        handler: handlerFn
      }
    },

    post: (caminho, handlerFn) => {
      cria parsed = pathToRegex(caminho)
      rotas[tamanho(rotas)] = {
        metodo: "POST",
        regex: parsed.regex,
        paramNames: parsed.params,
        handler: handlerFn
      }
    },

    put: (caminho, handlerFn) => {
      cria parsed = pathToRegex(caminho)
      rotas[tamanho(rotas)] = {
        metodo: "PUT",
        regex: parsed.regex,
        paramNames: parsed.params,
        handler: handlerFn
      }
    },

    deletar: (caminho, handlerFn) => {
      cria parsed = pathToRegex(caminho)
      rotas[tamanho(rotas)] = {
        metodo: "DELETE",
        regex: parsed.regex,
        paramNames: parsed.params,
        handler: handlerFn
      }
    },

    use: (middlewareFn) => {
      middlewares[tamanho(middlewares)] = middlewareFn
    },

    ouvir: (porta, callback) => {
      escuta(porta, (req, res) => {
        handler(req, res)
      })
      se-pah (callback) {
        callback()
      }
    }
  }

  volta app
}

manda-ai cria