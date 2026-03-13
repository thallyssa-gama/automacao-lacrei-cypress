# cypress/e2e/cadastro/cadastro.feature

Feature: Cadastro
Como utilizador
Quero efetuar meu cadastro
Para que eu possa utilizar a plataforma

Scenario: Cadastrar Usuário  


Given que estou na página de cadastro
When preencho todos os campos obrigatórios corretamente
And concordo com "Termo de uso e Política de Privacidade"
And confirmo "Tenho 18 anos ou mais"
And clico em "Cadastrar"
Then devo ver uma mensagem "Estamos quase lá..." 


