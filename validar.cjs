const fs = require('node:fs')
const {generateMessages} = require('@cucumber/gherkin')
const {SourceMediaType,IdGenerator} = require('@cucumber/messages')
const {createEsbuildPlugin} = require('@badeball/cypress-cucumber-preprocessor/esbuild')
const config = require('./cypress.config.js').e2e
const entries = []
let count=0
for(const dir of ['manual','cypress/e2e']){
  for(const file of fs.readdirSync(dir).filter(n=>n.endsWith('.feature'))){
    const path=dir+'/'+file
    const data=generateMessages(fs.readFileSync(path,'utf8'),path,SourceMediaType.TEXT_X_CUCUMBER_GHERKIN_PLAIN,
      {newId:IdGenerator.incrementing(),includePickles:true,includeGherkinDocument:true})
    for(const item of data) {
      if(item.parseError) throw Error(JSON.stringify(item.parseError))
      if(item.pickle) count++
    }
    if(dir!=='manual') entries.push(path)
  }
}
console.log(count,'exemplos Gherkin processados')
require('esbuild').build({entryPoints:entries,outdir:'build',bundle:true,write:false,
  plugins:[createEsbuildPlugin({...config,reporter:'junit',projectRoot:process.cwd(),env:{},testingType:'e2e',excludeSpecPattern:[]})]
}).then(r=>{
  for (const file of r.outputFiles) {
    if(!file.text.includes('paciente-com-perfil')) throw Error('Passos não incluídos no bundle')
  }
  console.log(r.outputFiles.length,'especificações compiladas')
}).catch(()=>{process.exitCode=1})
