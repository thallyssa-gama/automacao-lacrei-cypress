
Feature: Buscar Profissional
Como utilizador com acesso 
Quero buscar um profissional da saúde
Para que eu possa marcar uma consulta       

Scenario: Buscar um profissional da saúde   

@happy_path 
Given que estou na página de "Buscar um porfissional"
When não preencho o "Campo de pesquisa"
And clico no botão "Pesquisar"
Then sou redirecionado para "Página de resultados"


Scenario: Ver informações do Profissional

@happy_path
Given que estou na "Página de resultados"
When clico no nome do profissional  
Then consigo ver as "informações" do respectivo profissional


Scenario: Agendar Consultas

@happy_path
Given que estou na "Página de resultados"
And escolho o profissional "<Angélica de Sá"> 
When clico em "Agendar consulta"
Then sou redirecionado para página "Não possui clínica"

exemplos: 
   |Angélica de Sá       |
   |Jhonattan Gomes      |    
   |Romero Guerra        |
   |Dr Kaio Herculano    | 
   |Tahan Souza          |
   |Medico Teste elimina |
   |para eliminar        |
   |Liniker Ferronato    |
   |Jose Santos          |
   |Ana Julia Martins    |
   |Marcela Carla        |
   |Pedro Teste          |
   |Suelem Martins       |
   |Joyce Teste API      |



Scenario: Agendar consultas com profissionais que possui agendamentos

@happy_path
Given que estou na página de "Página de resultados"
And escolho o profissional "<Marcelo Jota"> 
When clico em  "Agendar consulta"
Then devo ver a página "Agendamentos"


exemplos: 
   |Marcelo Jota       |
   |Paulo Nunes        |
   |Pedro Teste        |
   |Novo Profissional  |
   |Teste Profissional |
   |profissional teste |



Scenario : Contatar profissional que possui agendamentos

@happy_path
Given que estou na página de "Agendamentos"
When clico em "Exibir contato"
Then devo ver a página "Contatar Profissional"






















