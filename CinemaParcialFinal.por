programa {
  funcao cadeiras(cadeia assento[], logico ocupado[]) {
    para (inteiro i = 0; i < 20; i++) {
   se (ocupado[i] == falso) {
  escreva(assento[i], "\n")
 }
  }
 }
    
funcao preco() {
  escreva("O valor fixo do ingresso é 20 reais, ")
}
funcao inteiro total(logico ocupado[]) {
    inteiro quantidade=0
    para (inteiro i = 0; i < 20; i++) {
    se (ocupado[i] == verdadeiro) {
    quantidade = quantidade + 1
    }
   }

  inteiro faturamento = quantidade * 20
  retorne faturamento                
}
funcao buscarCadastro(cadeia cliente[], cadeia assento[], logico ocupado[]) {
cadeia buscarnome
escreva("Digite o nome do cliente que deseja buscar: ")
leia(buscarnome)

logico encontrou = falso
para (inteiro i = 0; i < 20; i++) {
  se (cliente[i] == buscarnome) {
    se (ocupado[i] == verdadeiro) {
      encontrou = verdadeiro
      escreva("Cliente: ", cliente[i], "\n")
      escreva("Assento reservado: ", assento[i], "\n")
    }
  }
}
se (encontrou == falso) {
  escreva("Cadastro não encontrado ou sem reserva.", "\n")
}
}

funcao consultar(cadeia assento[], cadeia cliente[], logico ocupado[]) {
  cadeia consulta
  escreva("Digite o assento que deseja consultar: ")
  leia(consulta)
  logico encontrou = falso
  para (inteiro i = 0; i < 20; i++) {
    se (assento[i] == consulta) {
      encontrou = verdadeiro
      escreva("Assento: ", assento[i], "\n")
      se (ocupado[i] == verdadeiro) {
        escreva("Estado: Ocupado", "\n")
        escreva("Reservado por: ", cliente[i], "\n")
      }
      senao {
        escreva("Estado: Disponível", "\n")
      }
    }
  }
  se (encontrou == falso) {
    escreva("Assento inexistente!", "\n")
  }
}


    


  funcao inicio() {
    cadeia assento [20]
    logico ocupado[20]
    cadeia cliente[20]
    //denominar cada assento
    escreva("_______________________________","\n") 
    escreva("      Cinema Informais","\n")  
    escreva("Central de atendimento ao cliente","\n")
    escreva("_______________________________","\n") 
    assento[0] = "A1"
    assento[1] = "A2"
    assento[2] = "A3"
    assento[3] = "A4"
    assento[4] = "A5"
    assento[5] = "B1"
    assento[6] = "B2"
    assento[7] = "B3"
    assento[8] = "B4"
    assento[9] = "B5"
    assento[10] = "C1"
    assento[11] = "C2"
    assento[12] = "C3"
    assento[13] = "C4"
    assento[14] = "C5"
    assento[15] = "D1"
    assento[16] = "D2"
    assento[17] = "D3"
    assento[18] = "D4"
    assento[19] = "D5"
    para (inteiro i = 0; i < 20; i++) {
  ocupado[i] = falso
  cliente[i] = ""
}

  //perguntar ao cliente o assento desejado e confirmar
  cadeia menu
  faca
  {
    escreva("Selecione o número correspondente a ação que deseja realizar:" , "\n")
    escreva("1. Reservar assentos" , "\n")
    escreva("2. Cancelar reserva" , "\n")
    escreva("3. Mostrar assentos disponiveis" , "\n")
    escreva("4. Mostrar assentos ocupados" , "\n")
    escreva("5. Faturamento total" ,"\n")
    escreva("6. Buscar cadastro" ,"\n")
    escreva("7. Consultar assento especifico", "\n")
    escreva("0. Fechar programa" , "\n")
    leia(menu)
    se (menu != "0" e menu != "1" e menu != "2" e menu != "3" e menu != "4" e menu != "5" e menu != "6" e menu != "7"){
  escreva("Opção inválida! Escolha uma opção do menu.", "\n")
}
    se(menu=="0"){
      escreva("Sistema finalizado, espero que tenha saido satisfeito!")
    }
    se(menu=="1")
    {
     
  
  cadeia nome
  cadeia decisao

  escreva("Digite seu nome: ")
  leia(nome)
  preco()
  escreva("Qual assento você quer reservar? ")
  leia(decisao)
  logico encontrou=falso
  para (inteiro i = 0; i < 20; i++) {
    se(assento[i]==decisao)
    {
      encontrou=verdadeiro
      se(ocupado[i] == falso)
      {
        ocupado[i] = verdadeiro
        cliente[i]=nome
      escreva("Assento disponivel! Reserva realizada" , "\n")
    }
    senao
    {
      escreva("Assento indisponivel, selecione um disponivel" , "\n")
    }
    
    
    
  }
  }
  
  se (encontrou==falso)
    {
      escreva("Assento inexistente!, selecione um dos listados" , "\n")
    }
    
    }
    cadeia cancelar
  se(menu=="2"){
  escreva("Qual assento você deseja cancelar? ")
  leia(cancelar)

  logico encontrou = falso

  para (inteiro i = 0; i < 20; i++) {
    se(assento[i] == cancelar) {
      encontrou = verdadeiro

      se(ocupado[i] == verdadeiro) {
        ocupado[i] = falso
        cliente[i] = ""
        escreva("Cancelamento realizado com sucesso!", "\n")
      }
      senao {
        escreva("Esse assento não possui uma reserva.", "\n")
      }
    }
  }

  se(encontrou == falso) {
    escreva("Assento inexistente!", "\n")
  }
}
    se(menu=="3"){
      escreva("Esses sao os assentos ainda disponíveis: " ,"\n")
      cadeiras(assento, ocupado)
    }
    se (menu=="4") {
      escreva("Esses são os assentos ocupados: " ,"\n")
      para (inteiro i = 0; i < 20; i++) {
        se(ocupado[i]==verdadeiro){
          escreva(assento[i] ,"\n")
        }
        
      }
      
    }
    se(menu=="5"){
    escreva("O faturamento total foi de " ,total(ocupado), " reais ", "\n")
    }
    se(menu=="6"){
     buscarCadastro(cliente, assento, ocupado)
    }
    se(menu=="7"){
      consultar(assento, cliente, ocupado)
    }
      }
  enquanto(menu!="0")

}
}


