// Testes de operações matemáticas
// Uso: xs test examples/

TESTE "adição básica" {
  CRIA r = 2 + 3
  AFIRMA(r == 5)
}

TESTE "subtração" {
  CRIA r = 10 - 4
  AFIRMA(r == 6)
}

TESTE "multiplicação" {
  CRIA r = 3 * 7
  AFIRMA(r == 21)
}

TESTE "divisão" {
  CRIA r = 20 / 4
  AFIRMA(r == 5)
}

TESTE "módulo" {
  CRIA r = 17 % 5
  AFIRMA(r == 2)
}

TESTE "precedência" {
  CRIA r = 2 + 3 * 4
  AFIRMA(r == 14)
}

TESTE "ASSUNTO" {
  ASSUNTO(2 + 2, 4)
}

TESTE "ASSUNTO falha proposital" {
  // Esse teste vai falhar - pra ver o formato de erro
  // ASSUNTO(1, 2)
}
