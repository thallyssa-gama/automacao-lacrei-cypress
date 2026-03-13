
Feature: Pós-cadastro
Como utilizador que já efetuou o cadastro 
Quero finalizar o pós-cadastro 
Para poder usar os serviços da plataforma



Scenario: Continuar cadastro

Context
Given que já efetuei o cadastro
And já fiz a confirmação do "link de verificação" 
When efetuo o login
And clico em "Continuar cadastro"

@happy_path
Scenario: Continuar cadastro

And seleciono um "Pronome" 
And e clico no botão "Próximo"
And seleciono uma "Etinia"
And e clico no botão "Próximo"
And seleciono um "Gênero"
And e clico no botão "Próximo"
And seleciono uma "Sexualidade"
And e clico no botão "Próximo"
And seleciono uma "Deficiência"
And e clico no botão "Conlcuir"
Then sou redirecionado a pãgina "Finalizado" 
And aparece a mensagem "Seu cadastro foi concluído!"




@non_happy_path
Scenario: Exibir mensagem de erro

And seleciono "<caracteristica">
And e clico no botão "Próximo"
Then o sistema deve exibir a mensagem de erro "Por favor, selecione uma das opções disponíveis."


exemple
    |caracteristica   |
    |Pronome          |
    |Etinia           |
    |Gênero           |
    |Sexualidade      |
    |Deficiência      |
    





    



































