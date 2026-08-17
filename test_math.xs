crush "adição básica" {
  cria r = 2 + 3
  deu-match(r == 5)
}

crush "subtração" {
  cria r = 10 - 4
  deu-match(r == 6)
}

crush "multiplicação" {
  cria r = 3 * 7
  deu-match(r == 21)
}

crush "divisão" {
  cria r = 20 / 4
  deu-match(r == 5)
}

crush "módulo" {
  cria r = 17 % 5
  deu-match(r == 2)
}

crush "precedência" {
  cria r = 2 + 3 * 4
  deu-match(r == 14)
}

crush "date" {
  date(2 + 2, 4)
}