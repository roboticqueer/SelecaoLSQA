const { defineConfig } = require('cypress')
const bundler = require('@bahmutov/cypress-esbuild-preprocessor')
const { addCucumberPreprocessorPlugin } = require('@badeball/cypress-cucumber-preprocessor')
const { createEsbuildPlugin } = require('@badeball/cypress-cucumber-preprocessor/esbuild')
module.exports = defineConfig({
  video: false, screenshotOnRunFailure: false, retries: 0,
  viewportWidth: 1366, viewportHeight: 768, defaultCommandTimeout: 15000,
  reporter: 'junit', reporterOptions: { mochaFile: 'relatorios/qa-[hash].xml' },
  e2e: {
    baseUrl: 'https://paciente-staging.lacreisaude.com.br',
    specPattern: 'cypress/e2e/*.feature', supportFile: false,
    async setupNodeEvents(on, config) {
      await addCucumberPreprocessorPlugin(on, config)
      on('file:preprocessor', bundler({ plugins: [createEsbuildPlugin(config)] }))
      return config
    }
  }
})
