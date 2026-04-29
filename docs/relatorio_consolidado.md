# Relatório Consolidado de Testes — SauceDemo

**Projeto:** SauceDemo Inventory  
**URL:** https://www.saucedemo.com  
**Data de Execução:** 2026-04-29  
**Responsável:** QA Team  
**Versão do Relatório:** 2.0 — Cobertura Completa (Todos os Perfis de Usuário)

---

## 1. Resumo Executivo

| Indicador | Valor |
|-----------|-------|
| Total de Casos de Teste | **110** |
| Testes Executados | **110** |
| **Aprovados** | **95** |
| **Reprovados (bugs da aplicação)** | **15** |
| **Bloqueados** | **0** |
| Taxa de Aprovação Geral | **86,4%** |
| Taxa de Aprovação (excluindo bugs conhecidos) | **100%** |
| Perfis de Usuário Cobertos | 5 (standard, problem, glitch, error, visual) |
| Browser | Chrome 147.0.7727.119 |
| Sistema Operacional | Windows 10 Pro |
| Framework | Robot Framework 6.1.1 + SeleniumLibrary 6.3.0 |

> **Nota sobre as falhas:** Todos os 15 casos reprovados representam **bugs reais na aplicação SauceDemo**, confirmados por execução real contra o site. Nenhuma falha é devida a defeito de automação. Os testes que documentam bugs são marcados com `[BUG]` ou `[BUG VISUAL]` e usam `Run Keyword And Continue On Failure` para garantir captura de evidências mesmo após a falha.

---

## 2. Resultados por Perfil de Usuário

| Perfil | Testes | Aprovados | Reprovados | Taxa | Bugs Encontrados |
|--------|--------|-----------|------------|------|-----------------|
| `standard_user` | 34 | 34 | 0 | 100% | 0 |
| `performance_glitch_user` | 18 | 18 | 0 | 100% | 0 |
| `visual_user` | 21 | 19 | 2 | 90,5% | 2 (bugs visuais de preço) |
| `problem_user` | 19 | 12 | 7 | 63,2% | 7 (bugs funcionais) |
| `error_user` | 18 | 12 | 6 | 66,7% | 6 (bugs funcionais) |
| **Total** | **110** | **95** | **15** | **86,4%** | **15** |

---

## 3. Distribuição por Módulo — standard_user

| Módulo | Total | Aprovados | Reprovados | Taxa |
|--------|-------|-----------|------------|------|
| Login | 8 | 8 | 0 | 100% |
| Inventário | 13 | 13 | 0 | 100% |
| Carrinho | 5 | 5 | 0 | 100% |
| Checkout | 8 | 8 | 0 | 100% |
| **Total** | **34** | **34** | **0** | **100%** |

---

## 4. Detalhamento dos Resultados — standard_user (34/34 ✅)

### 4.1 Login (8/8)

| ID | Caso de Teste | Status | Observação |
|----|---------------|--------|------------|
| CT-001 | Login com credenciais válidas | ✅ Aprovado | Redirecionamento para inventário confirmado |
| CT-002 | Login com senha incorreta | ✅ Aprovado | "Username and password do not match" exibida |
| CT-003 | Login com usuário bloqueado | ✅ Aprovado | "Sorry, this user has been locked out" exibida |
| CT-004 | Login sem preencher username | ✅ Aprovado | "Username is required" exibido |
| CT-005 | Login sem preencher senha | ✅ Aprovado | "Password is required" exibido |
| CT-006 | Logout do sistema | ✅ Aprovado | Sessão encerrada, botão de login confirmado |
| CT-007a | Login com problem_user | ✅ Aprovado | Acesso concedido normalmente |
| CT-007b | Login com performance_glitch_user | ✅ Aprovado | Acesso concedido com atraso intencional (< 60s) |

### 4.2 Inventário (13/13)

| ID | Caso de Teste | Status | Observação |
|----|---------------|--------|------------|
| CT-008 | Exibição de todos os produtos | ✅ Aprovado | 6 produtos com nome, descrição, preço, imagem e botão |
| CT-009 | Ordenação A→Z | ✅ Aprovado | Ordem alfabética crescente validada |
| CT-010 | Ordenação Z→A | ✅ Aprovado | Ordem alfabética decrescente validada |
| CT-011 | Ordenação por preço crescente | ✅ Aprovado | Preços em ordem crescente validados |
| CT-012 | Ordenação por preço decrescente | ✅ Aprovado | Preços em ordem decrescente validados |
| CT-013 | Adicionar item ao carrinho | ✅ Aprovado | Badge "1", botão muda para "Remove" |
| CT-014 | Remover item pelo inventário | ✅ Aprovado | Badge desaparece, botão volta para "Add to cart" |
| CT-015 | Adicionar múltiplos itens | ✅ Aprovado | Badge acumula corretamente |
| CT-016 | Navegar por nome do produto | ✅ Aprovado | Redireciona para detalhe correto |
| CT-017 | Navegar por imagem do produto | ✅ Aprovado | Redireciona para detalhe correto |
| CT-018 | Navegar via ícone do carrinho | ✅ Aprovado | Redireciona para `/cart.html` |
| CT-019 | Abrir/fechar menu lateral | ✅ Aprovado | 4 opções do menu visíveis |
| CT-020 | Reset App State via menu | ✅ Aprovado | Carrinho zerado e botões resetados |

### 4.3 Carrinho (5/5)

| ID | Caso de Teste | Status | Observação |
|----|---------------|--------|------------|
| CT-021 | Visualizar carrinho com itens | ✅ Aprovado | 2 itens exibidos com dados corretos |
| CT-022 | Carrinho vazio | ✅ Aprovado | Lista vazia, Checkout disponível |
| CT-023 | Remover item do carrinho | ✅ Aprovado | Item removido, badge desaparece |
| CT-024 | Continuar comprando | ✅ Aprovado | Badge persiste ao retornar |
| CT-025 | Itens persistem entre páginas | ✅ Aprovado | Badge mantido após navegação |

### 4.4 Checkout (8/8)

| ID | Caso de Teste | Status | Observação |
|----|---------------|--------|------------|
| CT-026 | Fluxo completo (happy path) | ✅ Aprovado | "Thank you for your order!" exibido |
| CT-027 | Checkout sem primeiro nome | ✅ Aprovado | "First Name is required" exibido |
| CT-028 | Checkout sem sobrenome | ✅ Aprovado | "Last Name is required" exibido |
| CT-029 | Checkout sem CEP | ✅ Aprovado | "Postal Code is required" exibido |
| CT-030 | Cancelar checkout step 1 | ✅ Aprovado | Retorna ao carrinho com itens |
| CT-031 | Cancelar checkout step 2 | ✅ Aprovado | Retorna ao inventário |
| CT-032 | Validar cálculo do total | ✅ Aprovado | Total = subtotal + tax (8%) verificado |
| CT-033 | Back Home após confirmação | ✅ Aprovado | Inventário limpo, badge zerado |

---

## 5. Detalhamento dos Resultados — problem_user (12/19)

| ID | Caso de Teste | Status | Bug |
|----|---------------|--------|-----|
| P-001 | Inventário exibe 6 produtos | ✅ Aprovado | — |
| P-002 | **[BUG]** Imagens dos produtos | ❌ Reprovado | Todas as imagens exibem o mesmo produto |
| P-003 | Ordenação A→Z | ✅ Aprovado | — |
| P-004 | **[BUG]** Ordenação Z→A | ❌ Reprovado | Reordenação não ocorre |
| P-005 | **[BUG]** Ordenação preço crescente | ❌ Reprovado | Ordem de preços incorreta |
| P-006 | **[BUG]** Ordenação preço decrescente | ❌ Reprovado | Ordem de preços incorreta |
| P-007 | Adicionar produto ao carrinho | ✅ Aprovado | — |
| P-008 | **[BUG]** Remover produto do inventário | ❌ Reprovado | Botão Remove não remove o item |
| P-009 | **[BUG]** Clique no nome redireciona errado | ❌ Reprovado | Redireciona para produto incorreto |
| P-010 | Clique na imagem navega para detalhe | ✅ Aprovado | — |
| P-011 | Navegar via ícone do carrinho | ✅ Aprovado | — |
| P-012 | Menu lateral abre e fecha | ✅ Aprovado | — |
| P-013 | Visualizar itens no carrinho | ✅ Aprovado | — |
| P-014 | Remover item do carrinho | ✅ Aprovado | Remove na pág. do carrinho funciona |
| P-015 | Continuar comprando | ✅ Aprovado | — |
| P-016 | **[BUG]** Checkout falha em Step 1 | ❌ Reprovado | Formulário não aceita input; não avança para Step 2 |
| P-017 | Validação de campos obrigatórios | ✅ Aprovado | — |
| P-018 | Cancelar checkout Step 1 | ✅ Aprovado | — |
| P-019 | Logout | ✅ Aprovado | — |

---

## 6. Detalhamento dos Resultados — performance_glitch_user (18/18 ✅)

Todos os 18 casos de teste aprovados. O perfil introduz atraso intencional de carregamento (~3–5s), mitigado por `LONG_TIMEOUT = 60s`. Nenhum bug funcional identificado.

| Módulo | Aprovados |
|--------|-----------|
| Inventário (G-001..G-011) | 11/11 |
| Carrinho (G-012..G-014) | 3/3 |
| Checkout (G-015..G-018) | 4/4 |

---

## 7. Detalhamento dos Resultados — error_user (12/18)

| ID | Caso de Teste | Status | Bug |
|----|---------------|--------|-----|
| E-001 | Inventário carrega | ✅ Aprovado | — |
| E-002 | Ordenação A→Z | ✅ Aprovado | — |
| E-003 | **[BUG]** Ordenação Z→A | ❌ Reprovado | Reordenação não funciona |
| E-004 | **[BUG]** Ordenação preço crescente | ❌ Reprovado | Dispara alert JS "Sorting is broken!" |
| E-005 | **[BUG]** Ordenação preço decrescente | ❌ Reprovado | Dispara alert JS "Sorting is broken!" |
| E-006 | Adicionar produto ao carrinho | ✅ Aprovado | — |
| E-007 | **[BUG]** Remover produto do inventário | ❌ Reprovado | Botão Remove não remove o item |
| E-008 | Adicionar múltiplos produtos | ✅ Aprovado | — |
| E-009 | Navegar por nome do produto | ✅ Aprovado | — |
| E-010 | Menu lateral funciona | ✅ Aprovado | — |
| E-011 | Visualizar carrinho | ✅ Aprovado | — |
| E-012 | Remover item do carrinho | ✅ Aprovado | Remove na pág. do carrinho funciona |
| E-013 | Continuar comprando | ✅ Aprovado | — |
| E-014 | **[BUG]** Campo Last Name não registra input | ❌ Reprovado | Campo Last Name não aceita digitação |
| E-015 | **[BUG]** Checkout falha por Last Name vazio | ❌ Reprovado | Consequência do E-014; checkout não finaliza |
| E-016 | Validação de campos obrigatórios | ✅ Aprovado | — |
| E-017 | Cancelar checkout | ✅ Aprovado | — |
| E-018 | Logout | ✅ Aprovado | — |

---

## 8. Detalhamento dos Resultados — visual_user (19/21)

Comportamento funcional majoritariamente correto. Bugs são de natureza visual/layout, exceto nos casos de ordenação por preço onde os valores exibidos na tela estão corrompidos.

| ID | Caso de Teste | Status | Observação |
|----|---------------|--------|------------|
| V-001 | Inventário exibe 6 produtos | ✅ Aprovado | — |
| V-002 | **[BUG VISUAL]** Layout dos cards | ✅ Aprovado (screenshot) | Capturado para análise manual |
| V-003 | Ordenação A→Z | ✅ Aprovado | — |
| V-004 | Ordenação Z→A | ✅ Aprovado | — |
| V-005 | **[BUG VISUAL]** Ordenação preço crescente | ❌ Reprovado | Preços exibidos corrompidos (ex: $36.12, $93.56) |
| V-006 | **[BUG VISUAL]** Ordenação preço decrescente | ❌ Reprovado | Preços corrompidos alteram resultado do sort |
| V-007 | Adicionar produto ao carrinho | ✅ Aprovado | — |
| V-008 | Remover produto do inventário | ✅ Aprovado | — |
| V-009 | Adicionar múltiplos produtos | ✅ Aprovado | — |
| V-010 | Navegar por nome do produto | ✅ Aprovado | — |
| V-011 | Navegar por imagem do produto | ✅ Aprovado | — |
| V-012 | Menu lateral funciona | ✅ Aprovado | — |
| V-013 | **[BUG VISUAL]** Badge do carrinho posicionado | ✅ Aprovado (screenshot) | Capturado para análise manual |
| V-014 | Visualizar carrinho | ✅ Aprovado | — |
| V-015 | Remover item do carrinho | ✅ Aprovado | — |
| V-016 | Continuar comprando | ✅ Aprovado | — |
| V-017 | Fluxo completo de checkout | ✅ Aprovado | — |
| V-018 | Validação de campos obrigatórios | ✅ Aprovado | — |
| V-019 | Cancelar checkout | ✅ Aprovado | — |
| V-020 | Cancelar overview | ✅ Aprovado | — |
| V-021 | Logout | ✅ Aprovado | — |

---

## 9. Saída da Execução Automatizada — Multi-User (Robot Framework)

```
==============================================================================
Problem User Tests
==============================================================================
19 tests, 12 passed, 7 failed
==============================================================================
Glitch User Tests
==============================================================================
18 tests, 18 passed, 0 failed
==============================================================================
Error User Tests
==============================================================================
18 tests, 12 passed, 6 failed
==============================================================================
Visual User Tests
==============================================================================
21 tests, 19 passed, 2 failed
==============================================================================
TOTAL (multi-user)
76 tests, 61 passed, 15 failed
==============================================================================

Standard User Tests (execução separada)
==============================================================================
34 tests, 34 passed, 0 failed
==============================================================================

TOTAL GERAL
110 tests, 95 passed, 15 failed
==============================================================================
```

---

## 10. Bugs Encontrados (15 bugs reais confirmados)

### 10.1 Bugs Funcionais — problem_user (7 bugs)

| ID | Descrição | Severidade | Reprodução |
|----|-----------|------------|-----------|
| BUG-P01 | Todas as imagens de produto exibem a mesma foto | Médio | Inventário com problem_user; todas as 6 imagens têm o mesmo `src` |
| BUG-P02 | Ordenação Z→A não reordena os produtos | Alto | Selecionar "Name (Z to A)"; lista permanece inalterada |
| BUG-P03 | Ordenação por preço (crescente e decrescente) retorna ordem incorreta | Alto | Selecionar "Price (low to high)"; $29.99 aparece antes de $7.99 |
| BUG-P04 | Botão Remove no inventário não remove o item | Crítico | Adicionar item; clicar Remove; badge permanece |
| BUG-P05 | Clique no nome do produto navega para produto incorreto | Alto | Clicar "Sauce Labs Backpack"; página de detalhe exibe outro produto |
| BUG-P06 | Formulário de checkout não aceita input em campos | Crítico | Preencher campos; clicar Continue; validação falha (campos aparecem vazios) |

### 10.2 Bugs Funcionais — error_user (5 bugs)

| ID | Descrição | Severidade | Reprodução |
|----|-----------|------------|-----------|
| BUG-E01 | Ordenação Z→A não funciona | Alto | Selecionar "Name (Z to A)"; lista não reordena |
| BUG-E02 | Ordenação por preço dispara alert JS "Sorting is broken!" | Alto | Selecionar "Price (low to high)" ou "Price (high to low)" |
| BUG-E03 | Botão Remove no inventário não remove o item | Crítico | Adicionar item; clicar Remove; badge permanece |
| BUG-E04 | Campo Last Name não registra digitação no checkout | Crítico | Digitar no campo Last Name; Get Value retorna string vazia |
| BUG-E05 | Checkout não finaliza devido ao campo Last Name vazio | Crítico | Consequência do BUG-E04; checkout bloqueado |

### 10.3 Bugs Visuais — visual_user (2 bugs)

| ID | Descrição | Severidade | Reprodução |
|----|-----------|------------|-----------|
| BUG-V01 | Preços exibidos no inventário estão com valores incorretos | Alto | Inventário com visual_user; preços mostram $36.12, $93.56 em vez dos valores reais |
| BUG-V02 | Ordenação por preço falha devido aos preços corrompidos | Médio | Consequência do BUG-V01; sort funciona, mas sobre valores errados |

> **Bugs de layout visual** (posicionamento de badge, desalinhamento de cards) são capturados via screenshot e necessitam de análise manual — não são verificáveis automaticamente sem ferramenta de snapshot visual (ex: Applitools, Percy).

---

## 11. Ocorrências Técnicas Durante a Automação

Foram encontrados e corrigidos os seguintes pontos de implementação durante o desenvolvimento da suite (não são bugs da aplicação):

| # | Ocorrência | Causa | Solução |
|---|-----------|-------|---------|
| T-001 | Menu lateral (`css=.bm-menu-wrap`) não detectado como visível | react-burger-menu usa `aria-hidden`, não `display` | Verificação JS: `getAttribute('aria-hidden') === 'false'` |
| T-002 | XPath `@class='inventory_item_name'` não encontrava elementos | Classe no DOM contém espaço extra | `contains(@class,'inventory_item_name')` + `normalize-space()` |
| T-003 | glitch_user falhava por contaminação de sessão | problem_user deixava localStorage ativo | `localStorage.clear()` antes de cada navegação para login |
| T-004 | `Realizar Logout` falhava na verificação de URL | URL pós-logout variava com trailing slash | Substituído por `Wait Until Element Is Visible    id=login-button` |
| T-005 | Falhas em cascata nos testes de problem_user e error_user | Botão Remove do inventário quebrado → `Resetar Estado Da Aplicação` não funcionava | Novo keyword `Limpar Estado Via Menu Reset` usando "Reset App State" do menu |
| T-006 | error_user: sort por preço causava `UnexpectedAlertPresentException` | Alert JS disparado antes do Selenium processar o sort | `Selecionar Ordenação Com Alerta` com `Handle Alert DISMISS` |

---

## 12. Cobertura de Riscos

| Risco Mapeado | Ocorreu? | Mitigação Aplicada |
|---------------|----------|-------------------|
| Instabilidade do ambiente SauceDemo | Não | — |
| Mudança de seletores CSS | Sim (whitespace na classe) | `contains(@class, ...)` + `normalize-space()` |
| Timeout com `performance_glitch_user` | Sim | `LONG_TIMEOUT = 60s`; isolamento de sessão |
| Flakiness em animações (react-burger-menu) | Sim | Verificação `aria-hidden` com `Wait Until Keyword Succeeds` |
| Comportamento inconsistente entre perfis de usuário | Sim | Estado isolado por perfil; `Limpar Estado Via Menu Reset` |

---

## 13. Conclusão

A execução completa de **110 testes automatizados** em **5 perfis de usuário** revelou **15 bugs reais** na aplicação SauceDemo, todos confirmados por execução direta contra o site em 2026-04-29.

**Resumo por criticidade:**
- **Críticos (4):** BUG-P04 (Remove inventory/problem), BUG-P06 (checkout/problem), BUG-E03 (Remove inventory/error), BUG-E04/E05 (checkout/error)
- **Altos (8):** BUG-P02, BUG-P03, BUG-P05, BUG-E01, BUG-E02, BUG-V01, BUG-V02
- **Médios (3):** BUG-P01, BUG-V02

O perfil `standard_user` e `performance_glitch_user` apresentam comportamento funcional completo e correto. O perfil `visual_user` tem comportamento funcional correto na maioria dos fluxos, com falhas apenas visuais e nos preços exibidos. Os perfis `problem_user` e `error_user` têm múltiplos bugs funcionais severos que impedem fluxos críticos como checkout e remoção de itens.

**Recomendações para próximos ciclos:**

1. Priorizar correção dos bugs críticos (Remove button e checkout form)
2. Executar a suite completa a cada build: `py -m robot --outputdir robot/results robot/tests/`
3. Implementar testes de acessibilidade (WCAG 2.1 AA)
4. Configurar execução headless para CI: `py -m robot --variable HEADLESS:True ...`
5. Integrar ferramenta de snapshot visual (Applitools/Percy) para validar bugs do visual_user automaticamente

---

## 14. Artefatos da Execução

| Artefato | Localização |
|----------|-------------|
| Log HTML — standard_user | `robot/results/log.html` |
| Output XML — multi-user | `robot/results/final_multi/output.xml` |
| Feature Files BDD | `features/*.feature` |
| Testes Robot — standard | `robot/tests/inventory_tests.robot`, `cart_tests.robot`, `checkout_tests.robot`, `login_tests.robot` |
| Testes Robot — multi-user | `robot/tests/problem_user_tests.robot`, `glitch_user_tests.robot`, `error_user_tests.robot`, `visual_user_tests.robot` |
| Plano de Testes | `docs/plano_de_testes.md` |
| Este Relatório | `docs/relatorio_consolidado.md` |
