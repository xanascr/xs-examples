// ⚡ XanaScript ORM Example — CRUD com TABELA

TABELA Usuario {
  nome: TEXTO,
  idade: NUMERO,
  email: TEXTO
}

CRIA repo = Usuario

// CREATE
SOLTA O GRITO("=== CREATE ===")
repo.criar({ nome: "João", idade: 30, email: "joao@email.com" })
repo.criar({ nome: "Maria", idade: 25, email: "maria@email.com" })
repo.criar({ nome: "Pedro", idade: 35, email: "pedro@email.com" })

// READ ALL
SOLTA O GRITO("=== LISTAR ===")
CRIA todos = repo.listar()
SOLTA O GRITO(todos)

// READ BY ID
SOLTA O GRITO("=== BUSCAR ===")
CRIA usuario = repo.buscar(1)
SOLTA O GRITO("Usuário 1:", usuario)

// UPDATE
SOLTA O GRITO("=== ATUALIZAR ===")
repo.atualizar(1, { nome: "João Silva", idade: 31 })
SOLTA O GRITO("Atualizado:", repo.buscar(1))

// DELETE
SOLTA O GRITO("=== DELETAR ===")
repo.deletar(3)
SOLTA O GRITO("Após deletar:", repo.listar())

// FILTER
SOLTA O GRITO("=== BUSCAR ONDE ===")
CRIA jovens = repo.buscarOnde({ idade: 25 })
SOLTA O GRITO("Jovens:", jovens)

// COUNT
SOLTA O GRITO("=== CONTAR ===")
SOLTA O GRITO("Total:", repo.contar())
