# Plano de Testes — SauceDemo Inventory

**Aplicação:** https://www.saucedemo.com/inventory.html  
**Versão do Documento:** 1.0  
**Data:** 2026-04-29  
**Autor:** QA Team  

---

## 1. Objetivo

Garantir a qualidade funcional, visual e de regressão da aplicação SauceDemo, com foco na página de inventário (Inventory), fluxo de carrinho e checkout, cobrindo os principais fluxos de usuário de forma estruturada e rastreável.

---

## 2. Escopo

### 2.1 Em Escopo
- Autenticação (Login / Logout)
- Página de inventário (`/inventory.html`)
- Ordenação de produtos
- Adição e remoção de itens do carrinho
- Fluxo completo de checkout
- Comportamento com diferentes tipos de usuário
- Responsividade básica
- Acessibilidade básica

### 2.2 Fora de Escopo
- Testes de performance/carga
- Testes de segurança avançada (pentest)
- Testes em dispositivos móveis reais
- Integração com sistemas externos de pagamento

---

## 3. Tipos de Usuário da Aplicação

| Usuário | Senha | Comportamento |
|---------|-------|---------------|
| `standard_user` | `secret_sauce` | Fluxo normal |
| `locked_out_user` | `secret_sauce` | Acesso bloqueado |
| `problem_user` | `secret_sauce` | Imagens incorretas, bugs visuais |
| `performance_glitch_user` | `secret_sauce` | Lentidão intencional |
| `error_user` | `secret_sauce` | Erros em algumas ações |
| `visual_user` | `secret_sauce` | Problemas visuais/layout |

---

## 4. Pirâmide de Testes

```
            /\
           /  \
          / E2E \          ← Topo: poucos, lentos, caros
         /--------\
        / Integração\      ← Meio: moderados
       /------------\
      /    Unitários  \    ← Base: muitos, rápidos, baratos
     /-----------------\
```

### 4.1 Classificação dos Casos de Teste na Pirâmide

| ID | Caso de Teste | Nível | Justificativa |
|----|---------------|-------|---------------|
| CT-001 | Login com credenciais válidas | E2E | Requer browser e sessão HTTP |
| CT-002 | Login com credenciais inválidas | E2E | Valida UI e mensagem de erro |
| CT-003 | Login com usuário bloqueado | E2E | Valida comportamento de bloqueio |
| CT-004 | Logout do sistema | E2E | Fluxo de sessão |
| CT-005 | Exibição de 6 produtos no inventário | E2E | Renderização DOM |
| CT-006 | Ordenação A→Z | E2E | Interação DOM + lógica de sort |
| CT-007 | Ordenação Z→A | E2E | Interação DOM + lógica de sort |
| CT-008 | Ordenação por Preço (menor→maior) | E2E | Interação DOM + lógica de sort |
| CT-009 | Ordenação por Preço (maior→menor) | E2E | Interação DOM + lógica de sort |
| CT-010 | Adicionar item ao carrinho | E2E | Interação DOM, estado de sessão |
| CT-011 | Remover item da página de inventário | E2E | Interação DOM, estado de sessão |
| CT-012 | Contador do carrinho atualiza ao adicionar | E2E | Estado visual do componente |
| CT-013 | Contador do carrinho atualiza ao remover | E2E | Estado visual do componente |
| CT-014 | Adicionar múltiplos itens ao carrinho | E2E | Estado acumulado |
| CT-015 | Navegar para detalhe do produto (clique no nome) | E2E | Roteamento de página |
| CT-016 | Navegar para detalhe do produto (clique na imagem) | E2E | Roteamento de página |
| CT-017 | Navegar para o carrinho via ícone | E2E | Roteamento de página |
| CT-018 | Abrir menu lateral (hamburger) | E2E | Interação DOM |
| CT-019 | Fluxo completo de checkout — happy path | E2E | Integração de múltiplas páginas |
| CT-020 | Checkout sem itens no carrinho | E2E | Validação de regra de negócio |
| CT-021 | Checkout sem preencher nome | E2E | Validação de formulário |
| CT-022 | Checkout sem preencher sobrenome | E2E | Validação de formulário |
| CT-023 | Checkout sem preencher CEP | E2E | Validação de formulário |
| CT-024 | Validar total da compra na página de overview | E2E | Cálculo de soma + tax |
| CT-025 | Cancelar checkout e voltar ao inventário | E2E | Roteamento / cancelamento |
| CT-026 | Lógica de ordenação de strings (A→Z) | Unitário | Função JS isolada |
| CT-027 | Lógica de ordenação numérica (preço) | Unitário | Função JS isolada |
| CT-028 | Cálculo de total + imposto | Unitário | Função JS isolada |
| CT-029 | Validação de campos vazios no formulário | Unitário | Lógica de validação |
| CT-030 | API de login retorna token/sessão válida | Integração | Chamada HTTP isolada |
| CT-031 | Estado do carrinho persiste entre páginas | Integração | localStorage / sessionStorage |
| CT-034 | Quantidade máxima por produto é 1 (sem seletor) | E2E | Documenta limitação atual da UI |
| CT-035 | [MELHORIA] Adicionar mais de 1 unidade do mesmo produto | E2E | Cenário futuro — funcionalidade inexistente |
| P-001 | Inventário exibe 6 produtos — problem_user | E2E | Renderização com perfil bugado |
| P-002 | [BUG] Imagens idênticas — problem_user | E2E | Documenta bug visual conhecido |
| P-003 | Ordenação A→Z — problem_user | E2E | Sort parcialmente funcional |
| P-004 | [BUG] Ordenação Z→A não funciona — problem_user | E2E | Bug de sort documentado |
| P-005 | Ordenação preço crescente — problem_user | E2E | Sort numérico |
| P-006 | Ordenação preço decrescente — problem_user | E2E | Sort numérico |
| P-007 | Add to cart — problem_user | E2E | Estado de sessão com perfil bugado |
| P-008 | [BUG] Remove no inventário não funciona — problem_user | E2E | Bug de interação documentado |
| P-009 | [BUG] Nome do produto redireciona errado — problem_user | E2E | Bug de roteamento |
| P-010 | Clique na imagem redireciona — problem_user | E2E | Navegação alternativa |
| P-011 | Navegar ao carrinho via ícone — problem_user | E2E | Navegação |
| P-012 | Menu lateral — problem_user | E2E | Interação DOM |
| P-013 | Visualizar carrinho — problem_user | E2E | Estado do carrinho |
| P-014 | Remover do carrinho — problem_user | E2E | Remove na página do carrinho funciona |
| P-015 | Continuar comprando — problem_user | E2E | Navegação de retorno |
| P-016 | Checkout happy path — problem_user | E2E | Fluxo completo |
| P-017 | Validação de formulário — problem_user | E2E | Campos obrigatórios |
| P-018 | Cancelar checkout — problem_user | E2E | Cancelamento |
| P-019 | Logout — problem_user | E2E | Encerramento de sessão |
| G-001 | Inventário carrega — glitch_user | E2E | Carga com delay intencional |
| G-002..G-005 | Ordenações — glitch_user | E2E | Sorts com timeout estendido |
| G-006 | Add to cart — glitch_user | E2E | Interação com delay |
| G-007 | Remove no inventário — glitch_user | E2E | Remoção com delay |
| G-008 | Múltiplos produtos — glitch_user | E2E | Acúmulo de estado |
| G-009..G-010 | Navegação para detalhe — glitch_user | E2E | Roteamento com delay |
| G-011 | Menu lateral — glitch_user | E2E | Interação com delay |
| G-012..G-014 | Carrinho — glitch_user | E2E | CRUD de carrinho com delay |
| G-015 | Checkout happy path — glitch_user | E2E | Fluxo completo com delay |
| G-016..G-018 | Validação, cancelar, logout — glitch_user | E2E | Fluxos auxiliares |
| E-001..E-010 | Inventário e navegação — error_user | E2E | Comportamentos com erros |
| E-011..E-013 | Carrinho — error_user | E2E | CRUD com perfil de erro |
| E-014 | [BUG] Campo Last Name no checkout — error_user | E2E | Input não registrado |
| E-015..E-018 | Checkout e logout — error_user | E2E | Fluxos com perfil de erro |
| V-001..V-013 | Inventário — visual_user | E2E | Funcional OK; bugs apenas visuais |
| V-014..V-016 | Carrinho — visual_user | E2E | Funcional OK |
| V-017..V-021 | Checkout e logout — visual_user | E2E | Fluxos completos |

---

## 5. Critérios de Aceitação

- **Entrada**: Build disponível, ambiente acessível, dados de teste preparados
- **Saída**: 100% dos testes de regressão executados, ≥95% de aprovação, bugs críticos zerados
- **Bloqueadores**: Falha no login ou página de inventário inacessível suspende a execução

---

## 6. Estratégia de Automação

| Camada | Ferramenta | Cobertura Alvo |
|--------|-----------|----------------|
| E2E / UI | Robot Framework + SeleniumLibrary | Fluxos críticos de regressão |
| Integração | Robot Framework + RequestsLibrary | APIs de sessão |
| Unitário | JavaScript (Jest) | Lógica de negócio isolada |

**Padrão:** Page Object Model (POM) — cada página é um recurso Robot independente.

---

## 7. Ambiente de Teste

| Item | Valor |
|------|-------|
| URL Base | https://www.saucedemo.com |
| Browser | Chrome (headless para CI) |
| SO | Windows 10 / Linux (CI) |
| Python | 3.10+ |
| Robot Framework | 6.x |
| SeleniumLibrary | 6.x |
| ChromeDriver | compatível com Chrome instalado |

---

## 8. Riscos e Mitigações

| Risco | Probabilidade | Impacto | Mitigação |
|-------|--------------|---------|-----------|
| Instabilidade do ambiente SauceDemo | Baixa | Alto | Retry automático + evidências |
| Mudança de seletores CSS | Média | Alto | Usar seletores robustos (data-test) |
| Timeout em `performance_glitch_user` | Alta | Médio | Aumentar timeouts explicitamente |
| Flakiness em animações | Média | Baixo | Waits explícitos por elemento |

---

## 9. Melhorias Sugeridas para a Aplicação

As seguintes funcionalidades estão ausentes na versão atual do SauceDemo e representam gaps de produto que, se implementados, exigiriam novos casos de teste:

| # | Melhoria | Impacto | Casos de Teste Associados |
|---|----------|---------|--------------------------|
| M-001 | **Seletor de quantidade por produto** — atualmente só é possível adicionar 1 unidade de cada item; não existe campo para alterar a quantidade no inventário nem no carrinho | Alto | CT-035: adicionar N unidades do mesmo item, validar subtotal proporcional, validar badge correto |
| M-002 | **Filtro por categoria/tag de produto** — sem possibilidade de filtrar por tipo de item | Médio | Filtrar por categoria, combinar filtro + ordenação |
| M-003 | **Campo de busca por nome** — sem barra de pesquisa no inventário | Médio | Busca exata, busca parcial, busca sem resultado |
| M-004 | **Persistência de sessão** — ao recarregar a página o carrinho é mantido, mas o usuário é deslogado | Baixo | Validar comportamento após F5 com sessão ativa |
| M-005 | **Aplicação de cupom de desconto no checkout** — formulário não possui campo de cupom | Médio | Cupom válido, inválido, expirado |

> **Nota:** O CT-034 documenta a limitação atual (quantidade máxima = 1). O CT-035 é o cenário de aceitação para quando a melhoria M-001 for implementada.

---

## 10. Métricas de Qualidade

| Métrica | Meta |
|---------|------|
| Taxa de aprovação (regressão) | ≥ 95% |
| Cobertura de fluxos críticos | 100% |
| Tempo médio de execução (suite completa) | < 10 min |
| Bugs críticos abertos | 0 |
| Bugs de alta prioridade abertos | ≤ 2 |
