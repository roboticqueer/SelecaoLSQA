# language: pt
Funcionalidade: Busca e contato

  @CT-020 @manual
  Cenário: Busca sem resultados
    Dado que estou na busca
    Quando pesquiso um termo ausente da base
    Então a tela indica a ausência de correspondências

  @CT-021 @manual
  Cenário: Busca vazia
    Dado que existem dois perfis disponíveis
    Quando pesquiso sem preencher o termo
    Então a listagem apresenta os dois perfis

  @CT-022 @manual
  Cenário: Busca por símbolos
    Dado que estou na busca
    Quando pesquiso apenas um emoji
    Então o tratamento da entrada é compreensível

  @CT-023 @manual
  Cenário: Busca por termo
    Dado que há um perfil que corresponde ao termo
    Quando pesquiso por profissional
    Então é exibido o perfil correspondente

  @CT-024 @manual
  Cenário: Busca por tag
    Dado que conheço uma tag exclusiva de um perfil
    Quando pesquiso o texto da tag
    Então a lista inclui o perfil correspondente

  @CT-025 @manual
  Cenário: Expandir informações
    Dado que vejo um cartão de profissional
    Quando aciono o texto Informações e depois o ícone
    Então ambas as áreas permitem expandir o cartão

  @CT-026 @manual
  Cenário: Telefone inválido
    Dado que o contato exige confirmação
    Quando informo um número inválido
    Então não avanço para o contato

  @CT-027 @manual
  Cenário: Verificação por SMS
    Dado que há um número de teste autorizado
    Quando confirmo o código recebido
    Então o sistema libera as opções de contato

  @CT-028 @manual
  Cenário: Canais disponíveis
    Dado que a verificação foi concluída
    Quando abro a página de contato
    Então vejo WhatsApp, Telefone e Buscar mais profissionais

  @CT-031 @manual
  Cenário: Cartão com texto longo
    Dado que estou na busca
    Quando comparo a lista completa e o segundo perfil isolado
    Então a largura do cartão e a legibilidade são preservadas

  @CT-038 @manual
  Cenário: Retorno à lista
    Dado que abri um perfil pela busca
    Quando aciono Buscar mais profissionais
    Então posso pesquisar novamente e verificar a preservação do termo

  @CT-039 @manual
  Cenário: Destinos de contato
    Dado que a página de contato está disponível
    Quando verifico os destinos de WhatsApp e Telefone sem concluir a comunicação
    Então os canais apresentam o destino do profissional selecionado
