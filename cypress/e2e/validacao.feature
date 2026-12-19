# language: pt
Funcionalidade: Bloqueio do cadastro incompleto
  @CT-001
  Esquema do Cenário: Validar obrigatoriedade em <largura> pixels
    Dado que acesso o cadastro com largura de <largura> pixels
    Quando aciono Cadastrar sem preencher o formulário
    Então vejo os erros de obrigatoriedade e continuo no cadastro

    Exemplos:
      | largura |
      | 1366    |
      | 350     |
      | 390     |
      | 450     |
