📌 Funcionalidades testadas

O teste automatizado cobre o seguinte fluxo:
Acessar a página de cadastro de usuário.
Preencher todos os campos obrigatórios:
Primeiro nome
Sobrenome
E-mail
Confirmação de e-mail
Senha
Confirmação de senha
Aceitar os termos de uso e política de privacidade.
Confirmar que tem 18 anos ou mais.
Clicar no botão Cadastrar.
Validar que a mensagem "Estamos quase lá..." aparece, indicando que o cadastro foi iniciado.


🛠️ Pré-requisitos
Para executar os testes, você precisará ter:
Node.js
 (versão 16 ou superior recomendada)
npm
 ou yarn
Cypress instalado (incluído nas dependências do projeto)

Instalação
Clone o repositório:
git clone https://github.com/seu-usuario/projeto-cypress-cadastro.git
cd projeto-cypress-cadastro

Instale as dependências:
npm install
# ou
yarn install



Certifique-se de ter o Cypress configurado:
npx cypress open
Isso abrirá a interface do Cypress, permitindo selecionar e rodar os testes.

