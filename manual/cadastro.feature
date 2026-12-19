# language: pt
Funcionalidade: Cadastro e personalização

  @CT-001 @manual
  Cenário: Cadastro vazio
    Dado que deixo campos e aceites em branco
    Quando aciono Cadastrar
    Então o envio é bloqueado e os campos pendentes são identificados

  @CT-002 @manual
  Cenário: Confirmação divergente
    Dado que informo um e-mail válido
    Quando confirmo com outro endereço válido
    Então o formulário impede o cadastro

  @CT-003 @manual
  Cenário: Formato inválido repetido
    Dado que preencho o e-mail com emoji
    Quando repito o conteúdo na confirmação
    Então o cadastro é bloqueado sem indicação contraditória de sucesso

  @CT-004 @manual
  Cenário: Nome inválido
    Dado que estou no cadastro
    Quando digito números ou emojis nos campos de nome
    Então a interface informa o erro

  @CT-005 @manual
  Cenário: Nome curto
    Dado que estou no cadastro
    Quando preencho cada nome com uma letra
    Então registro a validação de cada campo para revisão de produto

  @CT-006 @manual
  Cenário: Aceite após erro
    Dado que já tentei enviar o formulário vazio
    Quando marco os termos mantendo o e-mail inválido
    Então o erro de aceite desaparece

  @CT-007 @manual
  Cenário: Acentuação
    Dado que abro o cadastro
    Quando informo um nome com acento
    Então o campo aceita o nome

  @CT-008 @manual
  Cenário: Sobrenome com apóstrofo
    Dado que abro o cadastro
    Quando digito d'ávila como sobrenome
    Então o sobrenome é aceito

  @CT-009 @manual
  Cenário: Senha Unicode
    Dado que cumpro os requisitos de senha
    Quando acrescento emojis e confirmo o valor
    Então a validação visual aceita os campos iguais

  @CT-010 @manual
  Cenário: E-mail já cadastrado
    Dado que existe uma conta de teste
    Quando envio o formulário válido com o mesmo endereço
    Então a duplicação é impedida e só o erro pertinente é indicado

  @CT-018 @manual
  Cenário: Contato institucional
    Dado que há um cliente de correio configurado
    Quando aciono o ícone de e-mail do rodapé
    Então o cliente de correio abre

  @CT-019 @manual
  Cenário: Cadastro até a busca
    Dado que tenho uma caixa temporária nova
    Quando crio a conta, confirmo o e-mail e concluo as cinco etapas
    Então a tela de busca fica disponível

  @CT-029 @manual
  Cenário: Correção de e-mail
    Dado que há divergência entre os endereços
    Quando corrijo o primeiro campo sem sair dele
    Então o aviso de divergência desaparece

  @CT-030 @manual
  Cenário: Pronome por texto
    Dado que estou na etapa de pronome
    Quando aciono o texto de uma opção
    Então o botão de opção correspondente é marcado

  @CT-032 @manual
  Cenário: Senha abaixo do mínimo
    Dado que os demais campos estão válidos
    Quando informo uma senha curta e idêntica na confirmação
    Então o cadastro é bloqueado

  @CT-033 @manual
  Cenário: Senhas diferentes no cadastro
    Dado que a senha é válida
    Quando digito uma confirmação diferente
    Então o cadastro é bloqueado

  @CT-034 @manual
  Cenário: Termos isolados
    Dado que apenas o aceite de termos está pendente
    Quando tento cadastrar
    Então sou orientado a aceitar os termos

  @CT-035 @manual
  Cenário: Maioridade isolada
    Dado que apenas a confirmação de idade está pendente
    Quando tento cadastrar
    Então sou orientado a confirmar a maioridade
