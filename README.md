# SauceDemo — Plano de Testes e Automação Robot Framework

Projeto de qualidade completo para a aplicação [SauceDemo](https://www.saucedemo.com), cobrindo planejamento, casos de teste BDD e automação com Robot Framework + SeleniumLibrary.

---

## Estrutura do Projeto

```
c:\case\
├── docs/
│   ├── plano_de_testes.md          ← Plano completo + pirâmide de testes
│   └── relatorio_consolidado.md    ← Relatório de execução manual e automatizada
├── features/                       ← Casos de teste em BDD (Gherkin)
│   ├── login.feature
│   ├── inventory.feature
│   ├── cart.feature
│   └── checkout.feature
├── robot/
│   ├── resources/
│   │   ├── pages/                  ← Page Objects (POM)
│   │   │   ├── LoginPage.robot
│   │   │   ├── InventoryPage.robot
│   │   │   ├── CartPage.robot
│   │   │   └── CheckoutPage.robot
│   │   ├── variables/
│   │   │   └── variables.robot     ← Variáveis globais
│   │   └── keywords/
│   │       └── common_keywords.robot
│   ├── tests/                      ← Suites de teste automatizados
│   │   ├── login_tests.robot
│   │   ├── inventory_tests.robot
│   │   ├── cart_tests.robot
│   │   └── checkout_tests.robot
│   └── results/                    ← Resultados gerados (log.html, report.html)
└── requirements.txt
```

---

## Pré-requisitos

- Python 3.10+
- Google Chrome instalado
- pip

## Instalação

```bash
pip install -r requirements.txt
```

## Executar Todos os Testes

```bash
robot --outputdir robot/results robot/tests/
```

## Executar por Módulo

```bash
# Apenas login
robot --outputdir robot/results robot/tests/login_tests.robot

# Apenas inventário
robot --outputdir robot/results robot/tests/inventory_tests.robot

# Apenas carrinho
robot --outputdir robot/results robot/tests/cart_tests.robot

# Apenas checkout
robot --outputdir robot/results robot/tests/checkout_tests.robot
```

## Executar por Tag

```bash
# Apenas smoke tests
robot --include smoke --outputdir robot/results robot/tests/

# Apenas regressão
robot --include regressao --outputdir robot/results robot/tests/

# Testes de validação de formulário
robot --include validacao --outputdir robot/results robot/tests/
```

## Executar em Modo Headless (CI/CD)

```bash
robot --variable HEADLESS:True --outputdir robot/results robot/tests/
```

## Ver Relatório

Após a execução, abra `robot/results/report.html` no browser.

---

## Tags Disponíveis

| Tag | Descrição |
|-----|-----------|
| `smoke` | Testes críticos de sanidade |
| `regressao` | Suite de regressão completa |
| `E2E` | Testes end-to-end |
| `login` | Testes de autenticação |
| `inventario` | Testes da página de inventário |
| `carrinho` | Testes do carrinho |
| `checkout` | Testes do fluxo de checkout |
| `ordenacao` | Testes de ordenação de produtos |
| `validacao` | Testes de validação de formulários |
| `navegacao` | Testes de navegação entre páginas |
| `calculo` | Testes de cálculo de totais |

---

## Pirâmide de Testes

```
       /\
      /E2E\          28 casos — automação Robot Framework
     /------\
    / Integr.\       3 casos — persistência de estado, sessão
   /----------\
  /  Unitários \     2 casos — lógica de sort/cálculo
 /--------------\
```

---

## Usuários de Teste

| Usuário | Senha | Comportamento |
|---------|-------|---------------|
| standard_user | secret_sauce | Normal |
| locked_out_user | secret_sauce | Bloqueado |
| problem_user | secret_sauce | Bugs visuais e de comportamento |
| performance_glitch_user | secret_sauce | Lentidão intencional |
