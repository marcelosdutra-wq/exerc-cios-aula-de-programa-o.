programa {
  const inteiro MAX_USUARIOS = 5
  cadeia usuarios[MAX_USUARIOS][3]
  real energiaAtual[MAX_USUARIOS]  
  inteiro totalUsuarios = 0
  logico logado = falso
  cadeia usuarioAtual = ""

  funcao cadastrarUsuarios() {
    se (totalUsuarios >= MAX_USUARIOS){
      escreva("Limite de usuários atingido!\n")
    } senao {
      escreva("Digite seu nome de usuário: ")
      leia(usuarios[totalUsuarios][0])
      escreva("Digite sua senha: ")
      leia(usuarios[totalUsuarios][1])
      energiaAtual[totalUsuarios] = 50  
      totalUsuarios = totalUsuarios + 1
      escreva("Digite um nome para o seu tamagotchi: ")
      leia(usuarios[totalUsuarios][2])
      escreva("Usuário cadastrado com sucesso!\n")
    }
  }

  funcao logico login() {
    cadeia nome, senha
    para (inteiro tentativas = 1; tentativas <= 3; tentativas++) {
      escreva("Digite seu nome de usuário: ")
      leia(nome)
      escreva("Digite a senha: ")
      leia(senha)

      para (inteiro i = 0; i < totalUsuarios; i++) {
        se (usuarios[i][0] == nome e usuarios[i][1] == senha) {
          usuarioAtual = nome
          logado = verdadeiro
          escreva("Login efetuado com sucesso!\n")
          retorne verdadeiro
        }
      }

      se (tentativas < 3) {
        escreva("Usuário ou senha incorretos.\n")
        se (tentativas == 2) {
          escreva("Atenção!! Resta apenas uma tentativa!!\n")
        }
      }
    }

    escreva("Número máximo de tentativas atingido. Encerrando login.\n")
    retorne falso
  }

  funcao inteiro encontrarIndiceUsuario(cadeia nome) {
    para (inteiro i = 0; i < totalUsuarios; i++) {
      se (usuarios[i][0] == nome) {
        retorne i
      }
    }
    retorne -1
  }

  funcao real alimentarTamagotchi() {
    caracter opcao
    real valor
    inteiro indice = encontrarIndiceUsuario(usuarioAtual)
    se (indice == -1) {
      escreva("Erro: usuário não encontrado.\n")
      retorne 0
    }

    real valor
    escreva("Escolha o que alimentar o tamagotchi:\n 1-Maçã(+10)\n 2-Banana(+10)\n 3-Morango(+4)\n 4-Uva(+5)\n 5-Bolo de cenoura raiz(com cobertura de chocolate(obviamente))(+50)\n")
    escreva("Escolha uma opção: ")
    leia(opcao)
          escolha (opcao) {
        caso '1':
          valor = 10.0
          pare
        caso '2':
          valor = 10.0
          pare
        caso '3':
          valor = 4.0
          pare
        caso '4':
          valor = 5.0
          pare
        caso '5':
          valor = 50.0
          pare
        caso contrario:
          escreva("Opção inválida. Tente novamente.\n")
          }
    se (valor > 0) {
      energiaAtual[indice] = energiaAtual[indice] + valor
      escreva("Tamagoshi alimentado! energia+",valor,".\n")
    } senao {
      escreva("Alimento inválido.\n")
    }

    retorne energiaAtual[indice]
  }

  funcao real brincar() {
    caracter opcaoBrincar
    caracter opcao
    real valor
    inteiro indice = encontrarIndiceUsuario(usuarioAtual)
    se (indice == -1) {
      escreva("Erro: usuário não encontrado.\n")
      retorne 0
    }
    escreva("Você quer brincar com o seu tamagotchi? (S/N) ")
    leia(opcaoBrincar)
    se(opcaoBrincar == 'S' ou opcaoBrincar == 's'){2
      escreva("Qual atividade você quer fazer: \n 1-Jogar bola(-30)\n 2-Pular corda(-20)\n 3-Correr(-50)\n 4-Jogar damas(-4)\n")
      escreva("Escolha uma opção: ")
          leia(opcao)
            escolha (opcao) {
          caso '1':
            valor = 30.0
            pare
          caso '2':
            valor = 20.0
            pare
          caso '3':
            valor = 50.0
            pare
          caso '4':
            valor = 4.0
            pare
          caso contrario:
            escreva("Opção inválida. Tente novamente.\n")
            }
      se (valor > 0 e valor <= energiaAtual[indice]) {
        energiaAtual[indice] = energiaAtual[indice] - valor
        escreva("Voce brincou com o seu Tamagotchi! Energia gasta: -",valor,".\n")
      } senao {
        escreva("Seu Tamagotchi está cansado demais. \n")
      }
    } senao se(opcaoBrincar == 'N' ou opcaoBrincar == 'n'){
      escreva("Que pena.\n")
      menuSistema()
    } senao{
      escreva("Opção inválida. \n")
      brincar()
    }

    retorne energiaAtual[indice]
  }

  funcao real exibirEnergia() {
    inteiro indice = encontrarIndiceUsuario(usuarioAtual)
    se (indice == -1) {
      escreva("Erro: usuário não encontrado.\n")
      retorne 0
    }

    escreva("Seu Tamagotchi possui ", energiaAtual[indice], " de energia.\n")
    retorne energiaAtual[indice]
  }

  funcao menuSistema() {
    caracter opcao

    faca {
      escreva("\nBem vindo ao seu Tamagotchi: ",usuarios[totalUsuarios][2]," quer saber o que fazer...\n")
      escreva("1 - Alimentar\n")
      escreva("2 - Brincar\n")
      escreva("3 - Exibir energia atual\n")
      escreva("4 - Sair\n")
      escreva("Escolha uma opção: ")
      leia(opcao)

      escolha (opcao) {
        caso '1':
          alimentarTamagotchi()
          pare
        caso '2':
          brincar()
          pare
        caso '3':
          exibirEnergia()
          pare
        caso '4':
          escreva("Saindo do sistema...\n")
          logado = falso
          pare
        caso contrario:
          escreva("Opção inválida. Tente novamente.\n")
      }
    } enquanto (logado)
  }

  funcao inicio() {
    caracter opcao
    faca {
      escreva("\n=== Tamagotchi ===\n")
      escreva("1 - Cadastrar usuário\n")
      escreva("2 - Fazer login\n")
      escreva("3 - Sair\n")
      escreva("Escolha uma opção: ")
      leia(opcao)

      escolha (opcao) {
        caso '1':
          cadastrarUsuarios()
          pare
        caso '2':
          se (login()) {
            menuSistema()
          }
          pare
        caso '3':
          escreva("Encerrando o programa.\n")
          pare
        caso contrario:
          escreva("Opção inválida.\n")
      }
    } enquanto (opcao != '3')
  }
}
