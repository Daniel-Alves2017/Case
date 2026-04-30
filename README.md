# SauceDemo — Plano de Testes e Automação Robot Framework

Projeto de qualidade completo para a aplicação [SauceDemo](https://www.saucedemo.com), cobrindo planejamento, casos de teste BDD e automação com Robot Framework + SeleniumLibrary.

**110 casos de teste implementados | 8 suites | 6 tipos de usuário | Page Object Model**

---

## Estrutura do Projeto

```
c:\case\
├── docs/
│   ├── plano_de_testes.md              ← Plano completo + pirâmide de testes
│   └── relatorio_consolidado.md        ← Relatório de execução manual e automatizada
├── features/                           ← Casos de teste em BDD (Gherkin)
│   ├── login.feature
│   ├── inventory.feature
│   ├── cart.feature
│   ├── checkout.feature
│   ├── problem_user.feature
│   ├── error_user.feature
│   ├── glitch_user.feature
│   └── visual_user.feature
├── robot/
│   ├── resources/
│   │   ├── pages/                      ← Page Objects (POM)
│   │   │   ├── LoginPage.robot
│   │   │   ├── InventoryPage.robot
│   │   │   ├── CartPage.robot
│   │   │   ├── CheckoutPage.robot
│   │   │   └── MultiUserPage.robot     ← Page Object compartilhado para perfis especiais
│   │   ├── variables/
│   │   │   └── variables.robot         ← Variáveis globais
│   │   └── keywords/
│   │       └── common_keywords.robot
│   ├── tests/                          ← Suites de teste automatizados
│   │   ├── login_tests.robot           ← 8 casos
│   │   ├── inventory_tests.robot       ← 13 casos
│   │   ├── cart_tests.robot            ← 5 casos
│   │   ├── checkout_tests.robot        ← 8 casos
│   │   ├── problem_user_tests.robot    ← 19 casos (bugs documentados)
│   │   ├── error_user_tests.robot      ← 18 casos (bugs documentados)
│   │   ├── glitch_user_tests.robot     ← 18 casos (timeouts estendidos)
│   │   └── visual_user_tests.robot     ← 21 casos (bugs visuais)
│   └── results/                        ← Resultados gerados (log.html, report.html)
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

---

## Executar os Testes

### Todos os testes

```bash
robot --outputdir robot/results robot/tests/
```

### Por módulo (fluxo standard)

```bash
robot --outputdir robot/results robot/tests/login_tests.robot
robot --outputdir robot/results robot/tests/inventory_tests.robot
robot --outputdir robot/results robot/tests/cart_tests.robot
robot --outputdir robot/results robot/tests/checkout_tests.robot
```

### Por perfil de usuário especial

```bash
robot --outputdir robot/results robot/tests/problem_user_tests.robot
robot --outputdir robot/results robot/tests/error_user_tests.robot
robot --outputdir robot/results robot/tests/glitch_user_tests.robot
robot --outputdir robot/results robot/tests/visual_user_tests.robot
```

### Por tag

```bash
robot --include smoke --outputdir robot/results robot/tests/
robot --include regressao --outputdir robot/results robot/tests/
robot --include bug_conhecido --outputdir robot/results robot/tests/
```

### Modo headless (CI/CD)

```bash
robot --variable HEADLESS:True --outputdir robot/results robot/tests/
```

### Ver relatório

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
| `bug_conhecido` | Casos que documentam bugs conhecidos da aplicação |

---

## Pirâmide de Testes

```
              /\
             /E2E\         ← 109 casos — Robot Framework + Selenium
            /------\
           /Integração\    ← 1 caso  — persistência localStorage entre páginas
          /------------\
         /  Unitários   \  ← conceitual — sort/cálculo (executados via Robot)
        /----------------\
```

> Os casos classificados como "Unitário" no plano (ordenações, validações de campo, cálculo de total) testam lógica isolada conceitualmente, mas são executados via Robot Framework + Selenium — portanto são E2E na prática. Consulte `docs/plano_de_testes.md` para o detalhamento completo.

---

## Usuários de Teste

| Usuário | Senha | Comportamento |
|---------|-------|---------------|
| `standard_user` | `secret_sauce` | Fluxo normal |
| `locked_out_user` | `secret_sauce` | Acesso bloqueado |
| `problem_user` | `secret_sauce` | Imagens incorretas, bugs de sort e navegação |
| `performance_glitch_user` | `secret_sauce` | Lentidão intencional em todas as ações |
| `error_user` | `secret_sauce` | Erros em ordenação, remoção e campo Last Name |
| `visual_user` | `secret_sauce` | Bugs de layout e preços corrompidos |

---

## Cobertura

| Suite | Casos | Status |
|-------|-------|--------|
| Login | 8 | ✅ 100% |
| Inventário | 13 | ✅ 100% |
| Carrinho | 5 | ✅ 100% |
| Checkout | 8 | ✅ 100% |
| Problem User | 19 | ✅ 100% |
| Error User | 18 | ✅ 100% |
| Glitch User | 18 | ✅ 100% |
| Visual User | 21 | ✅ 100% |
| **Total** | **110** | ✅ **100%** |
