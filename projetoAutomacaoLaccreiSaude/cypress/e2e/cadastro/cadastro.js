// cypress/e2e/cadastro/cadastro.js
import { Given, When, Then } from '@badeball/cypress-cucumber-preprocessor'

Given('que estou na página de cadastro', () => {
  cy.viewport(375, 812); // simula iPhone X
  cy.log('Step iniciado!'); // 🔹 log para confirmar execução
  cy.visit('https://paciente-staging.lacreisaude.com.br/');
  cy.xpath('//*[@id="main-content"]/div/div[1]/main/button/span' , { timeout: 10000 }).click();
  
})

When('preencho todos os campos obrigatórios corretamente', () => {
  cy.log('Preenchendo campos obrigatórios...');

  // Espera 2s para garantir que o React carregou os elementos
  cy.wait(2000);

  cy.xpath('//*[@id="firstName"]', { timeout: 10000 }).as('firstName');
  cy.get('@firstName').should('be.visible').type('Thallyssa', { delay: 50 });

  cy.xpath('//*[@id="lastName"]', { timeout: 10000 }).as('lastName');
  cy.get('@lastName').should('be.visible').type('Gama', { delay: 50 });

  cy.xpath('//*[@id="email"]', { timeout: 10000 }).as('email');
  cy.get('@email').should('be.visible').type('Thallyssag2@email.com', { delay: 50 });

  cy.xpath('//*[@id="email2"]', { timeout: 10000 }).as('email2');
  cy.get('@email2').should('be.visible').type('Thallyssag2@email.com', { delay: 50 });

  cy.xpath('//*[@id="password1"]', { timeout: 10000 }).as('pass1');
  cy.get('@pass1').should('be.visible').type('Senha123!', { delay: 50 });

  cy.xpath('//*[@id="password2"]', { timeout: 10000 }).as('pass2');
  cy.get('@pass2').should('be.visible').type('Senha123!', { delay: 50 });
});


When('concordo com "Termo de uso e Política de Privacidade"', () => {
  cy.xpath('//*[@id="main-content"]/div/div[1]/main/form/div[7]/div[1]/label/span/span', { timeout: 10000 })
    .should('be.visible')
    .click();
})

When('confirmo "Tenho 18 anos ou mais"', () => {
  cy.xpath('//*[@id="main-content"]/div/div[1]/main/form/div[7]/div[2]/label/span/span', { timeout: 10000 })
    .should('be.visible')
    .click();
})

When('clico em "Cadastrar"', () => {
  cy.xpath('//*[@id="main-content"]/div/div[1]/main/form/div[8]/button[1]', { timeout: 10000 })
    .should('be.visible')
    .click();
})

Then('devo ver uma mensagem "Estamos quase lá..."', () => {
  cy.xpath('//*[@id="main-content"]/div/div[1]/main/div[1]/h3', { timeout: 20000 })
    .should('be.visible')
    .should(($el) => {
      const text = $el.text().trim();
      expect(text).to.eq('Estamos quase lá...');
    });
});