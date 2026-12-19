# language: pt
Funcionalidade: Envio de um cadastro novo no staging
  @CT-019
  Cenário: Cadastrar pessoa até a solicitação de confirmação
    Dado que acesso o cadastro com largura de 1366 pixels
    Quando envio dados fictícios válidos com uma caixa inédita
    Então chego à tela de verificação do e-mail
