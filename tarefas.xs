// ⚡ Tarefas XanaScript
// Uso: xs <tarefa> (auto-detectado)
//
// Exemplos:
//   xs build-app
//   xs test-all
//   xs clean

TAREFA build-app {
  SOLTA O GRITO("📦 Buildando app...")
  // Na prática: xs build --opt src/app.xs
  SOLTA O GRITO("  ✓ Build concluído")
}

TAREFA test-all {
  SOLTA O GRITO("🧪 Rodando testes...")
  // Na prática: xs test .
  SOLTA O GRITO("  ✓ Testes passaram")
}

TAREFA clean {
  SOLTA O GRITO("🧹 Limpando...")
  // Na prática: rm -rf dist/ docs/
  SOLTA O GRITO("  ✓ Limpo!")
}

TAREFA docs {
  SOLTA O GRITO("📖 Gerando docs...")
  // Na prática: xs docs src/ docs/
  SOLTA O GRITO("  ✓ docs/index.html")
}

TAREFA dev {
  SOLTA O GRITO("🔥 Modo dev...")
  // Na prática: xs dev src/index.xs
  SOLTA O GRITO("  ✓ Assistindo...")
}

TAREFA all {
  SOLTA O GRITO("⚡ Executando tudo...")
  // Executa tarefas dependentes
  SOLTA O GRITO("  → clean")
  SOLTA O GRITO("  → test-all")
  SOLTA O GRITO("  → build-app")
  SOLTA O GRITO("  → docs")
  SOLTA O GRITO("  ✓ Tudo concluído!")
}
