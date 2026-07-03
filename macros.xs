// ⚡ XanaScript Macros Example — expansão em compile-time
//
// Macros são expandidas durante a otimização (compile-time).
// O código resultante é como se você tivesse escrito manualmente.

MACRO quadrado(x) {
  x * x
}

MACRO cubo(x) {
  x * quadrado(x)
}

MACRO maior(a, b) {
  SE LIGA SO (a > b) { a } SENAO { b }
}

// Uso das macros:
CRIA r1 = quadrado(5)         // → 5 * 5 = 25
SOLTA O GRITO("quadrado(5) =", r1)

CRIA r2 = cubo(3)             // → 3 * (3 * 3) = 27
SOLTA O GRITO("cubo(3) =", r2)

CRIA r3 = maior(10, 20)       // → SE LIGA SO (10 > 20) { 10 } SENAO { 20 } = 20
SOLTA O GRITO("maior(10, 20) =", r3)

// Macros podem usar outras macros:
CRIA r4 = maior(quadrado(4), cubo(2))  // → maior(16, 8) = 16
SOLTA O GRITO("maior(quadrado(4), cubo(2)) =", r4)

// Teste
ASSUNTO(r1, 25)
ASSUNTO(r2, 27)
ASSUNTO(r3, 20)
ASSUNTO(r4, 16)
SOLTA O GRITO("✓ Todos os testes de macro passaram!")
