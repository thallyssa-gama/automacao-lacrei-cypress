# 🧪 Projeto de Garantia de Qualidade: Lacrei Saúde

Este repositório documenta a estratégia de testes e automação de ponta a ponta para o fluxo de **Cadastro de Pacientes** na plataforma Lacrei Saúde (Ambiente Staging).

📍 **Ambiente:** [Lacrei Saúde Staging](https://paciente-staging.lacreisaude.com.br/)  


---

## 🚀 Tecnologias & Ferramentas
| Finalidade | Ferramenta |
| :--- | :--- |
| **Automação Web** | Cypress + Cucumber (BDD) |
| **Performance** | Lighthouse |
| **Acessibilidade** | Lighthouse |
| **CI/CD** | GitHub Actions |
| **Gestão & Docs** | Notion e GitHub Issues |

---

## 📋 Planejamento e Testes Manuais

A análise foi baseada em cenários escritos em **Gherkin**.
O cenário principal de cadastro foi validado com sucesso, garantindo que o fluxo crítico (Happy Path) está funcional no ambiente de staging.

### Resumo da Execução (Mobile)
| ID | Cenário | Status | Observação |
| :--- | :--- | :--- | :--- |
| **CT01** | Cadastrar Usuário  | ✅ **Passou** | Redirecionamento e mensagem de sucesso validados. |


---

###  ⚠️ **Bug Crítico Identificado:** `CT20` - Falha no Redirecionamento de Recuperação de Senha.
 ℹ️ Informações Gerais

- **Severidade:** 🔴 Crítica
- **Impacto:** ⛔ Bloqueante (Impede o usuário de recuperar o acesso à conta)
- **Ambiente:** [Staging - Lacrei Saúde](https://paciente-staging.lacreisaude.com.br/)
- **Relatado por:** Thallyssa QA Team

---

## **Teste de Desempenho**

### ⚡Relatório de Performance e Qualidade Web

**Funcionalidade:** Fluxo de Cadastro

**Status Geral:** 🔴 **Crítico,** 🟡 Atenção

 **Métricas de Performance (Lighthouse)**
 | Métrica | Resultado | Status | Impacto na Experiência (UX) |
| :--- | :--- | :--- | :--- |
| **Performance Score** | 42/100  | 🔴  | Baixa conversão e alta taxa de abandono. |
| **Total Blocking Time (TBT)** | 3,020ms | 🔴 | Crítico: O navegador fica travado por >3s processando scripts. |
| **Cumulative Layout Shift (CLS)** | 0.721 | 🔴 | Instabilidade: Elementos "pula" na tela durante o carregamento. |
| **Speed Index** | 4.4s | 🟡 | Lentidão perceptível para o conteúdo visual aparecer. |

---

## Teste de Acessibilidade 

### 🩺 Relatório de Acessibilidade: Fluxo de Cadastro

**Ambiente:** Staging

**Dispositivo:** Mobile (Simulação Lighthouse)

### ♿ Acessibilidade (Lighthouse)

| Categoria | Descrição |
| :--- | :--- |
| **🎯 Objetivo** | Validar conformidade WCAG em ambiente de Staging |
| **🛠️ Ferramenta** | Google Lighthouse (Simulação Mobile) |
| **🏆 Score Final** | **96 / 100** 🟢 |
| **⚠️ Pontos Críticos** | Atributos ARIA redundantes com a semântica nativa |
| **💡 Melhorias** | Otimizar ARIA roles para melhor interpretação de leitores de ecrã |

---

## Teste de Responsividade
## 🎯 Objetivo
Confirmar que a interface da página de cadastro se adapta adequadamente a diferentes tamanhos de tela, mantendo usabilidade e legibilidade.

### Cenários Avaliados

| Cenário | Resolução | Status | Observações Técnicas |
| :--- | :--- | :---: | :--- |
| **Mobile (Portrait)** | 412 × 915 | ✅ Adequado | Layout fluido, textos legíveis e campos acessíveis. |
| **Mobile (Landscape)** | 915 × 412 | ⚠️ Atenção | A ilustração consome excessiva área útil (viewport), dificultando a visualização do formulário. |
| **Desktop** | ≥ 1032 px | ✅ Adequado | Estrutura centralizada; ausência de quebras de layout ou sobreposição de elementos.. |


## **💡Sugestão de Melhoria (UX)**

No modo landscape em telas  pequenas, o elemento ilustrativo recebe maior peso visual que o formulário, afetando a fluidez da interação.

Sugestão: Ajustar limite de tamanho da imagem ou priorizar o formulário em orientação horizontal.

---

# 🧪 Automação de Testes: Fluxo de Cadastro

Este projeto automatiza o fluxo crítico de cadastro de pacientes na plataforma **Lacrei Saúde (Ambiente Staging)**. A solução utiliza **Cypress** com **Cucumber (BDD)**, focando em uma abordagem de testes mobile-first.


### 🚀 Tecnologias Utilizadas

- **Cypress**: Framework de automação.
- **Cucumber (BDD)**: Escrita de cenários em Gherkin para melhor legibilidade.
- **XPath**: Estratégia de localização de elementos dinâmicos.
- **GitHub Actions**: Pipeline de CI/CD para execução automatizada.

### 📱 Cenário Automatizado (Gherkin)

O teste simula o comportamento em um **iPhone X (375x812)**:

### 📝 Cenário de Teste (BDD)

```gherkin
Funcionalidade: Cadastro
  Como utilizador da Lacrei Saúde
  Quero efetuar o meu cadastro
  Para que eu possa utilizar a plataforma

  Cenário: Cadastrar Usuário com Dados Válidos (Happy Path)
    Dado que estou na página de cadastro
    Quando preencho todos os campos obrigatórios corretamente
    E concordo com "Termo de uso e Política de Privacidade"
    E confirmo "Tenho 18 anos ou mais"
    E clico em "Cadastrar"
    Então devo ver uma mensagem "Estamos quase lá..."
```
## 📂 Estrutura do Repositório

Abaixo está a organização de pastas e arquivos do projeto de automação da **Lacrei Saúde**, estruturado para suportar testes BDD e Integração Contínua:

```text
projetoAutomacaoLaccreiSaude/
├── .github/                   # Configurações de automação do GitHub
│   └── workflows/
│       └── main.yml           # Pipeline de CI (Execução automática dos testes)
├── cypress/                   # Pasta principal do framework Cypress
│   ├── downloads/             # Arquivos gerados durante a execução dos testes
│   ├── e2e/                   # Testes End-to-End divididos por funcionalidade
│   │   └── cadastro/
│   │       ├── cadastro.feature   # Especificação dos cenários em BDD (Gherkin)
│   │       └── cadastro.js        # Implementação técnica dos passos (Steps)
│   ├── fixtures/              # Massas de dados estáticas (JSON)
│   │   └── example.json       # Exemplo de payload para testes
│   └── support/               # Comandos customizados e arquivos de suporte
│       ├── commands.js        # Reutilização de funções (Custom Commands)
│       └── e2e.js             # Configurações e hooks globais
├── documentacao/              # Gestão de evidências e artefatos de QA
│   ├── Bugs/                  # Gravações (.mp4) e logs de falhas encontradas
│   ├── Evidencias/            # Prints e logs de sucessos (por fluxo)
│   └── TestesManuais/         # Documentação de validações não automatizadas
├── node_modules/              # Dependências instaladas do projeto
├── cypress.config.js          # Arquivo de configuração principal do Cypress
├── package.json               # Gerenciador de dependências e scripts npm
├── package-lock.json          # Trava de versões das dependências
└── README.md                  # Documentação principal do projeto
---
```
## CI/CD – GitHub Actions
Este projeto possui pipeline configurado para:

Evento Ação push Executa testes pull_request Executa testes Resultado Aparece no separador Actions do GitHub

Workflow: .github/workflows/main.yml

---

## 🔗 Documentação Detalhada
Toda a análise estratégica, bug reports e evidências detalhadas estão centralizadas no Notion:

👉 Acessar Documentação no [Notion.com/thallyssa-gama](https://www.notion.so/Execu-o-de-Testes-Lacrei-Sa-de-320437a022aa80b3ab54e9fa85ec306f?source=copy_link)










    
```
