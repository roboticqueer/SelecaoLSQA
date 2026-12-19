# language: pt
Funcionalidade: Acesso à busca com perfil concluído
  Cenário: Acessar busca autenticada
    Dado que acesso a busca com uma sessão de teste
    Então vejo o controle de pesquisa
  @CT-021
  Cenário: Recuperar sessão e listar profissionais
    Dado que acesso a busca com uma sessão de teste
    Quando pesquiso sem termo
    Então vejo ao menos uma opção de agendamento
