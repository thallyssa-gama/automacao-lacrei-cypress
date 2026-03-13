// cypress/support/commands.js

// ***********************************************
// Exemplo de custom commands
// ***********************************************

// Adicione este bloco para ignorar erros React minificados durante os testes
Cypress.on('uncaught:exception', (err, runnable) => {
  // Ignora erros React minificados #418 e #423
  if (err.message.includes('Minified React error #418') || err.message.includes('Minified React error #423')) {
    return false; 
  }
 
  return true;
});

