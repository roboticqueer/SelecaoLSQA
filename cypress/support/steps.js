const { Given, When, Then } = require('@badeball/cypress-cucumber-preprocessor')
const cadastro = '/saude/paciente/cadastrar/'
const busca = '/saude/paciente/profissionais/buscar/'
const pesquisar = () => cy.contains('button', /^Pesquisar$/i).should('be.visible')
function secret(key) {
  const value = Cypress.env(key)
  if (!value || typeof value !== 'string') throw new Error('Configure ' + key + ' fora do Git')
  return value
}
function preencher(campo, valor) {
  campo.should('be.visible').clear({log:false}).type(valor, {log:false,parseSpecialCharSequences:false})
}
Given('que acesso o cadastro com largura de {int} pixels', width => {
  cy.viewport(width, width < 1024 ? 844 : 768)
  cy.visit(cadastro)
  cy.contains('button', /^Cadastrar$/i).should('be.visible')
})
When('aciono Cadastrar sem preencher o formulário', () => {
  cy.contains('button', /^Cadastrar$/i).click()
})
Then('vejo os erros de obrigatoriedade e continuo no cadastro', () => {
  cy.contains('Este campo é obrigatório').should('be.visible')
  cy.contains(/você precisa concordar/i).should('be.visible')
  cy.contains(/você deve ter 18 anos/i).should('be.visible')
  cy.location('pathname').should('eq', cadastro)
})
When('envio dados fictícios válidos com uma caixa inédita', () => {
  const email = secret('NEW_EMAIL')
  const senha = secret('NEW_PASSWORD')
  preencher(cy.get('#firstName'), 'Alex')
  preencher(cy.get('#lastName'), 'Teste')
  preencher(cy.get('#email'), email)
  preencher(cy.get('#email2'), email)
  preencher(cy.get('#password1'), senha)
  preencher(cy.get('#password2'), senha)
  for (const id of ['acceptedPrivacyDocument','is18YearsOldOrMore']) {
    cy.get('#'+id).check().should('be.checked')
  }
  cy.contains('button', /^Cadastrar$/i).should('be.enabled').click()
})
Then('chego à tela de verificação do e-mail', () => {
  cy.location('pathname',{timeout:30000}).should('match',/\/verificar-email\/?$/)
  cy.get('main').should('be.visible').and('contain.text','e-mail')
})
Given('que acesso a busca com uma sessão de teste', () => {
  cy.session('paciente-com-perfil', () => {
    cy.visit('/login/')
    preencher(cy.get('#email'), secret('USER_EMAIL'))
    preencher(cy.get('#password'), secret('USER_PASSWORD'))
    cy.get('button[type=submit]').contains(/^Entrar$/i).click()
    cy.location('pathname',{timeout:30000}).should('eq',busca)
    pesquisar()
  }, {validate() {
    cy.visit(busca)
    pesquisar()
    cy.location('pathname').should('eq',busca)
  }})
  cy.visit(busca)
})
Then('vejo o controle de pesquisa', () => { pesquisar() })
When('pesquiso sem termo', () => {
  cy.get('main input:visible').should('have.length',1).clear()
  pesquisar().click()
})
Then('vejo ao menos uma opção de agendamento', () => {
  cy.contains(/Agendar consulta/i).should('be.visible')
})
