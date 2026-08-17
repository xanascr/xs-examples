tarefa build-app {
  grita-ae("Buildando app...")
  grita-ae("  Build concluído")
}

tarefa test-all {
  grita-ae("Rodando testes...")
  grita-ae("  Testes passaram")
}

tarefa clean {
  grita-ae("Limpando...")
  grita-ae("  Limpo!")
}

tarefa docs {
  grita-ae("Gerando docs...")
  grita-ae("  docs/index.html")
}

tarefa dev {
  grita-ae("Modo dev...")
  grita-ae("  Assistindo...")
}

tarefa all {
  grita-ae("Executando tudo...")
  grita-ae("  clean")
  grita-ae("  test-all")
  grita-ae("  build-app")
  grita-ae("  docs")
  grita-ae("  Tudo concluído!")
}