
Feature: Cadastro
Como utilizador
Quero efetuar meu cadastro
Para que eu possa utilizar a plataforma

Scenario: Cadastrar Usuário  

@happy_path 
Given que estou na página de cadastro
When preencho todos os campos obrigatórios corretamente
And concordo com "Termo de uso e Política de Privacidade"
And confirmo "Tenho 18 anos ou mais"
And clico em "Cadastrar"
Then devo ver uma mensagem "Estamos quase lá... Para sua segurança, enviamos um link de verificação para o e-mail cadastrado " 
And devo receber um e-mail de verificação contendo um link para ativar minha conta


Scenario: Botão Desabilitado 

@non_happy_path
Given que estou na página de cadastro 
When não preencho os campos obrigatórios
Then o botão "Cadastrar" fica desabilitado


Scenario: Exibir mensagem de erro 

@non_happy_path
Given que estou na página de cadastro
When eu preencho o campo "<campo>" 
Then o sistema deve exibir a mensagem de erro "<mensagem>"


Exemplos:
    | Campo                 |          | mensagem                                                                            |
    | Nome civil ou social  |          | Este campo é obrigatório.                                                           |
    | Sobrenome             |          | Este campo é obrigatório.                                                           |
    | E-mail                |          | Este campo é obrigatório.                                                           |
    | Confirme seu e-mail   |          | Este campo é obrigatório.                                                           |
    | Senha                 |          | Sua senha deve atender aos seguintes critérios:                                     |
    | Confirme sua senha    |          | Este campo é obrigatório.                                                           |






