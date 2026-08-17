DB Usuario {
  nome: eh-palavra,
  idade: eh-numero,
  email: eh-palavra
}

cria repo = Usuario

grita-ae("=== CREATE ===")
repo.bota-ai({ nome: "João", idade: 30, email: "joao@email.com" })
repo.bota-ai({ nome: "Maria", idade: 25, email: "maria@email.com" })
repo.bota-ai({ nome: "Pedro", idade: 35, email: "pedro@email.com" })

grita-ae("=== LISTAR ===")
cria todos = repo.vê()
grita-ae(todos)

grita-ae("=== BUSCAR ===")
cria usuario = repo.acha(1)
grita-ae("Usuário 1:", usuario)

grita-ae("=== ATUALIZAR ===")
repo.alterakkkk(1, { nome: "João Silva", idade: 31 })
grita-ae("Atualizado:", repo.acha(1))

grita-ae("=== DELETAR ===")
repo.apaga-ae(3)
grita-ae("Após deletar:", repo.vê())

grita-ae("=== BUSCAR ONDE ===")
cria jovens = repo.achaOnde({ idade: 25 })
grita-ae("Jovens:", jovens)

grita-ae("=== CONTAR ===")
grita-ae("Total:", repo.quantos?())