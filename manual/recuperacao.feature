# language: pt
Funcionalidade: Recuperação de senha

  @CT-011 @manual
  Cenário: Senhas diferentes
    Dado que abri o link de recuperação
    Quando preencho duas senhas diferentes e tento salvar
    Então a senha permanece inalterada e a divergência é sinalizada

  @CT-012 @manual
  Cenário: Correção da senha
    Dado que há erro de confirmação
    Quando igualo os dois valores sem mudar o foco
    Então o aviso é removido assim que a confirmação coincide

  @CT-013 @manual
  Cenário: Redefinição válida
    Dado que solicitei e recebi o link da conta de teste
    Quando envio duas senhas válidas e idênticas
    Então a redefinição é concluída

  @CT-014 @manual
  Cenário: Link com sessão ativa
    Dado que a sessão está ativa e o perfil está incompleto
    Quando abro o link de recuperação
    Então registro a página de destino e verifico a opção de sair

  @CT-015 @manual
  Cenário: Reutilização do link
    Dado que já redefini a senha e estou sem sessão
    Quando abro novamente o mesmo link
    Então a aplicação impede a reutilização e oferece novo envio

  @CT-016 @manual
  Cenário: Senha anterior
    Dado que a senha foi alterada
    Quando tento entrar com a senha antiga
    Então o acesso é recusado

  @CT-017 @manual
  Cenário: Senha atual
    Dado que a senha foi alterada
    Quando entro com a nova senha
    Então acesso a área da pessoa paciente

  @CT-036 @manual
  Cenário: Recuperação sem endereço
    Dado que estou na recuperação
    Quando tento solicitar sem e-mail
    Então a interface aponta o preenchimento obrigatório

  @CT-037 @manual
  Cenário: Recuperação com formato inválido
    Dado que estou na recuperação
    Quando informo um endereço sem arroba
    Então a interface indica o formato inválido
