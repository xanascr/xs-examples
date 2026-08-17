tpm quadrado(x) {
  x * x
}

tpm cubo(x) {
  x * quadrado(x)
}

tpm maior(a, b) {
  se-pah (a > b) { a } ai { b }
}

cria r1 = quadrado(5)         // 5 * 5 = 25
grita-ae("quadrado(5) =", r1)

cria r2 = cubo(3)             // 3 * (3 * 3) = 27
grita-ae("cubo(3) =", r2)

cria r3 = maior(10, 20)       // se-pah (10 > 20) { 10 } ai { 20 } = 20
grita-ae("maior(10, 20) =", r3)

cria r4 = maior(quadrado(4), cubo(2))  // maior(16, 8) = 16
grita-ae("maior(quadrado(4), cubo(2)) =", r4)

date(r1, 25)
date(r2, 27)
date(r3, 20)
date(r4, 16)
grita-ae("Todos os testes de macro passaram!")