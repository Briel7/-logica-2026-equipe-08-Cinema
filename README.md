# -logica-2026-equipe-08-Cinema
Sistema de cinema desenvolvido no Portugol
# Cinema Informais — Sistema de Reserva de Assentos

## Sobre o trabalho

Este trabalho é um sistema de autoatendimento para uma sala de cinema, desenvolvido em Portugol. O objetivo é permitir que o usuário escolha um assento, realize a reserva e, caso necessário, faça o cancelamento de forma simples e direta.

A sala possui 20 assentos, organizados em 4 fileiras, de A até D, com 5 cadeiras em cada uma, numeradas de 1 a 5. Sendo assim, os assentos vão de A1 até D5.

Para o desenvolvimento, foram utilizados conceitos de lógica de programação vistos em sala: vetores, estruturas de repetição com faca...enquanto e para, condicionais com se...senao e funções para deixar o código mais organizado.

## Divisão das tarefas

Gabriel — Base do sistema
Responsável pelo cabeçalho, pela criação dos vetores assento[20] e ocupado[20], pelo mapeamento dos códigos de A1 a D5 e pela inicialização de todos os assentos como livres.

Emanuel — Menu e fluxo
Responsável pelo laço principal que mantém o programa em execução, pela leitura da opção escolhida pelo usuário e pela organização das opções de 1 a 4, e 0 para sair.

Sofia — Reserva
Responsável pela parte de reserva. Verifica se o assento existe e se está livre. Se estiver, marca como ocupado. Caso já esteja ocupado ou não exista, exibe a mensagem de erro correspondente.

Arlen — Cancelamento e consulta
Responsável pelo cancelamento da reserva, pela listagem dos assentos livres e pela exibição apenas dos assentos que já foram reservados.

Henzo — Funções, testes e documentação
Responsável pela criação das funções mostrar e preço, pela realização dos testes para verificar se não havia erros e pela organização da documentação e do repositório no GitHub.

## O que o sistema faz

1. Reservar: o usuário digita o código do assento, como B3, e se ele estiver livre, a reserva é confirmada.
2. Cancelar: permite liberar um assento que havia sido reservado, deixando-o disponível novamente.
3. Ver os livres: mostra todos os assentos que ainda podem ser escolhidos.
4. Ver os meus: mostra somente os assentos que já foram reservados.
5. Sair: encerra o programa com uma mensagem de despedida.

### Funcionalidades adicionadas na versão final

Além das funcionalidades iniciais, foram adicionados novos recursos para tornar o sistema mais completo:

- **Cadastro de clientes:** durante a reserva, o usuário informa seu nome, que fica associado ao assento escolhido.
- **Faturamento total:** calcula o valor arrecadado com base na quantidade de assentos ocupados. O valor fixo de cada ingresso é de 20 reais.
- **Busca de cadastro:** permite procurar um cliente pelo nome e visualizar o assento reservado por ele.
- **Consulta de assento específico:** permite informar um código de assento e verificar se ele está disponível ou ocupado. Caso esteja ocupado, também mostra o nome do cliente responsável pela reserva.
- **Cancelamento atualizado:** ao cancelar uma reserva, o sistema libera o assento e apaga o nome do cliente associado a ele.
- **Validação do menu:** caso o usuário digite uma opção que não existe, o sistema informa que a opção é inválida.

Na versão final, o menu possui as seguintes opções:

1. Reservar assentos.
2. Cancelar reserva.
3. Mostrar assentos disponíveis.
4. Mostrar assentos ocupados.
5. Faturamento total.
6. Buscar cadastro.
7. Consultar assento específico.
8. Fechar programa.

## Como executar

1. Acesse o Portugol WebStudio pelo navegador ou abra o Portugol Studio no computador.
2. Baixe o arquivo programa.por do repositório ou copie o código-fonte.
3. Cole o código no editor e clique em Executar.
4. Siga as opções do menu no console. Os códigos dos assentos devem ser digitados em letra maiúscula, como A1 ou C4.

## Testes realizados

1. Reserva de um assento livre
   Foi digitada a opção 1 e o assento A1. O sistema exibiu a mensagem "Assento disponivel! Reserva realizada" e o assento ficou marcado como ocupado.

2. Tentativa de reservar o mesmo assento duas vezes
   Foi digitada a opção 1 e novamente o assento A1. O sistema exibiu "Assento indisponivel, selecione um disponivel" e manteve a reserva original, sem alterações.

3. Digitação de um assento inexistente
   Foi digitada a opção 1 e o assento Z9. O sistema exibiu "Assento inexistente!, selecione um dos listados" e não alterou o estado dos vetores.

4. Cancelamento de uma reserva
   Foi digitada a opção 2 e o assento A1. O sistema exibiu "cancela realizada com sucesso!" e o assento voltou a aparecer na lista de disponíveis.

5. Cancelamento de um assento sem reserva
   Foi digitada a opção 2 e o assento B2. O sistema exibiu "Esse assento não possui uma reserva." e continuou funcionando normalmente.

6. Consulta de um assento específico
   Foi digitada a opção 7 e o assento A1. O sistema informa o estado do assento e, caso esteja ocupado, mostra o nome do cliente que realizou a reserva.

7. Busca de cadastro
   Foi digitada a opção 6 e o nome de um cliente cadastrado. O sistema mostra o nome do cliente e o assento reservado por ele.

8. Consulta do faturamento total
   Foi digitada a opção 5. O sistema calcula a quantidade de assentos ocupados multiplicada pelo valor de 20 reais por ingresso e exibe o faturamento total.

