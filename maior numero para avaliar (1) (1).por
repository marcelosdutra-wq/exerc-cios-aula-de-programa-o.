programa {
  funcao inicio() {
    // houve alteração no maiornúmero
    inteiro numero, maiorNumero = -999

    // 
    inteiro quantidadeNumeros
    escreva("Quantos números ? ")
    leia(quantidadeNumeros)
    // corpo do programa
    // Loop para ler os números e encontrar o maior
    para(inteiro i = 0; i < quantidadeNumeros; i++) {
      escreva("Informe o dígito ", i+1, ": ")
      leia(numero)

      // Verifica se o número atual é maior que o maior número encontrado até agora
      se (numero > maiorNumero) {
        maiorNumero = numero
      }
    }

    // Exibe o resultado
    escreva("O maior número informado é: ", maiorNumero)
  }
}