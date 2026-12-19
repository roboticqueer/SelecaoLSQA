# Lacrei Saúde | Testes da jornada da pessoa paciente

**Lucas Ferreira de Almeida · Voluntariado QA · 18/12/2026**

[Plano, resultados e evidências no Notion](https://app.notion.com/p/Lacrei-Saude-QA-43a3b160809281b28f68f600dc6fcd2b?source=copy_link)

Foram realizados testes manuais de cadastro, preenchimento do perfil, recuperação de senha e busca de profissionais em desktop e em simulação mobile. No desktop, após a confirmação por SMS, foram exibidas as opções de contato por telefone e WhatsApp. Não foram enviadas mensagens nem agendadas consultas. Durante a execução, havia dois perfis disponíveis para busca.

## Leitura dos resultados

No Notion, a matriz de execução relaciona os CTs aos achados, às capturas E e às execuções Lighthouse L. Há seções de acessibilidade, responsividade, desempenho, Network, plano teórico com 30 pessoas simultâneas e limitações da automação.

| Página | Desempenho mobile / desktop | LCP mobile / desktop | Acessibilidade nos dois perfis |
|---|---|---|---|
| Login | 66 / 93 | 8,1 s / 1,7 s | 96 |
| Cadastro | 67 / 94 | 6,6 s / 1,6 s | 91 |
| Busca | 65 / 87 | 9,1 s / 2,3 s | 96 |

Resultados pontuais L10–15. A consulta de profissionais levou 333 ms no Network. A nota de acessibilidade ficou abaixo de 90 em Contato (88) e Ajuda (87) no perfil mobile. O NVDA anunciou os estados dos aceites e pronomes sem identificar as opções. A presença de texto contínuo em um perfil prejudicou a legibilidade no mobile.

## Execução manual

1. Use somente o staging autorizado em https://paciente-staging.lacreisaude.com.br/ e uma caixa descartável do https://temp-mail.org/pt. A janela comunicada vai de 14 a 18 de dezembro de 2026. Se houver controle de acesso, solicite uma nova janela à organização.
2. Leia os cenários em manual/cadastro.feature, manual/recuperacao.feature e manual/busca.feature. Execute as condições de cada CT em desktop acima de 1024 px e em viewport de 350 a 450 px. Para CT-031 compare os perfis com e sem texto contínuo.
3. Use o código recebido apenas no formulário de teste. Não conclua comunicações a profissionais. Registre dispositivo, largura, esperado, observado, impacto e evidência sanitizada no Notion. Os cenários manuais incluem propostas de reteste sem execução confirmada.
4. Na acessibilidade, percorra Tab e Shift + Tab, foco, ordem, Espaço, Enter e setas com NVDA. No Lighthouse selecione Navigation, Performance e Accessibility e registre o perfil. No Network filtre Fetch/XHR e compare a linha da operação com o tempo até a tela responder.

## Instalação · Node 22 e npm

Execute na raiz extraída. O primeiro comando instala as versões fixadas no lockfile e requer acesso ao download do Cypress.

```powershell
npm ci
npm run check
npm test
```

O comando `npm run check` verifica a sintaxe dos cenários em Gherkin e compila as especificações do Cypress. O teste padrão exercita o cadastro vazio em quatro larguras, sem conta. O modo interativo está disponível com `npm run abrir`. Não rode todas as especificações de uma vez sem configurar os dados de cada fluxo.

## Conta descartável e sessão

Copie o modelo apenas se ainda não existir um arquivo privado.

```powershell
if (!(Test-Path cypress.env.json)) { Copy-Item cypress.env.example.json cypress.env.json }
notepad cypress.env.json
```

- Para `npm run cadastro`, preencha NEW_EMAIL com um endereço temporário inédito e NEW_PASSWORD com uma senha de teste que satisfaça os cinco critérios exibidos na tela. Esse teste envia o formulário e marca os dois aceites. Execute somente se puder confirmar os requisitos do cadastro de teste. Cada repetição requer outro endereço.
- A verificação externa é manual. Abra a mensagem na caixa descartável, confirme a conta e conclua as cinco etapas do perfil até a busca. Não salve o link no repositório. O teste de cadastro automatiza até a tela de verificação. A ativação e o pós-cadastro permanecem manuais.
- Para `npm run login`, configure USER_EMAIL e USER_PASSWORD com a conta de teste já ativada e perfil concluído. A suíte usa cy.session() com validação pelo acesso à busca. O segundo cenário reutiliza a sessão e exige ao menos um perfil de teste disponível.

## GitHub Actions

Em Settings → Secrets and variables → Actions, configure os Repository Secrets CYPRESS_USER_EMAIL e CYPRESS_USER_PASSWORD. O workflow testes.yml executa em push e PR. A validação de cadastro vazio é pública. A suíte autenticada roda na branch padrão fora dos PRs quando os dois Secrets estão definidos. Sem as credenciais, o log indica a omissão. Para o envio real, configure também CYPRESS_NEW_EMAIL e CYPRESS_NEW_PASSWORD e selecione criar_conta em Actions → Run workflow na branch padrão. Renove a caixa antes de repetir.

O fluxo foi configurado para armazenar os relatórios XML do JUnit em Actions → Artifacts por sete dias. Se a instalação falhar antes da execução, não haverá XML. Confira os cenários realmente executados e registre o link do run e eventuais falhas no Notion. Um resultado verde do fluxo padrão não comprova ativação de conta.

## Checklist de segurança

- O modelo não contém valores. cypress.env.json, capturas, vídeos e relatórios locais estão ignorados. Confira com `git check-ignore cypress.env.json` e `git status --short` antes de publicar.
- Os valores sensíveis são digitados sem log do comando. Capturas automáticas e vídeos estão desligados. Revise os logs e artefatos antes de compartilhar.
- Use dados fictícios, remova credenciais, links de ativação, e-mails e códigos de todas as evidências públicas. Não envie dados de acesso em prompts. Descarte as credenciais após o teste.
- Não há teste real de carga, serviço externo de SMS automatizado ou mecanismo de contorno do controle de acesso.

## Rollback

1. Cancele a execução com problema em Actions. Se houver risco de repetição, desabilite temporariamente o workflow.
2. Identifique o último run válido e o commit causador com `git log --oneline`. Crie uma branch com `git switch -c corrigir-suite`.
3. Para um commit comum use `git revert SHA_DO_COMMIT`. Para restaurar apenas o workflow, use `git restore --source SHA_VALIDO -- .github/workflows/testes.yml`, adicione o arquivo e faça commit.
4. Execute `npm run check` e `npm test`, abra um PR e confira o relatório. Reative o workflow se preciso. Reverter código não exclui contas criadas.

## Validação realizada

Foi realizada a execução dos testes automatizados com Cypress, Cucumber e GitHub Actions. Na segunda tentativa, foram aprovados os seis cenários executados, sem falhas, em um tempo total de 58 segundos. Foram validados os campos obrigatórios em quatro resoluções, a autenticação, a recuperação de sessão e a listagem de profissionais. O cenário automatizado de criação de uma nova conta permaneceu sem execução. Os relatórios foram gerados no formato JUnit XML.

Foi realizado um reteste independente do cadastro vazio com Playwright e Chromium nas larguras de 350, 390, 450 e 1366 px. O envio foi bloqueado em todas. Na janela de 350 px, o documento ocupou 375 px. As capturas foram reunidas na seção de reteste do Notion.

## Uso de IA e Refatoração

Foi utilizado o ChatGPT para correção ortográfica e elaboração dos testes automatizados. Na versão inicial, alguns seletores dependiam dos textos de exemplo dos campos, e o botão de login era procurado pelo nome acessível em vez do texto exibido. Após a inspeção do formulário, foram adotados os IDs dos campos e ajustada a identificação do botão “Entrar”.
