# language: pt

@problem_user
Feature: Cenários com problem_user — Validação de Bugs Conhecidos
  Como QA analisando o perfil problem_user do SauceDemo
  Eu quero executar todos os fluxos da aplicação
  Para documentar e rastrear os bugs conhecidos deste perfil

  Background:
    Given que o usuário "problem_user" está autenticado com senha "secret_sauce"
    And o usuário está na página de inventário

  # ─── INVENTÁRIO ──────────────────────────────────────────────────────────────

  @smoke @regressao @P-001
  Scenario: P-001 - Inventário exibe 6 produtos com problem_user
    Then a página de inventário deve exibir 6 produtos
    And cada produto deve ter nome, preço e botão Add to cart visíveis

  @regressao @bug_conhecido @P-002
  Scenario: P-002 - [BUG] Imagens dos produtos são todas idênticas
    Then todos os produtos devem ter imagens com src distintos
    # COMPORTAMENTO REAL: todos os produtos exibem a mesma imagem do Backpack
    # Este cenário deve FALHAR enquanto o bug estiver presente

  @regressao @P-003
  Scenario: P-003 - Ordenação A→Z funciona com problem_user
    When o usuário seleciona a ordenação "Name (A to Z)"
    Then os produtos devem estar ordenados alfabeticamente de A a Z

  @regressao @bug_conhecido @P-004
  Scenario: P-004 - [BUG] Ordenação Z→A não funciona com problem_user
    When o usuário seleciona a ordenação "Name (Z to A)"
    Then os produtos devem estar ordenados alfabeticamente de Z a A
    # COMPORTAMENTO REAL: lista permanece em ordem A→Z após selecionar Z→A

  @regressao @P-005
  Scenario: P-005 - Ordenação por preço crescente funciona com problem_user
    When o usuário seleciona a ordenação "Price (low to high)"
    Then os produtos devem estar ordenados por preço crescente

  @regressao @P-006
  Scenario: P-006 - Ordenação por preço decrescente funciona com problem_user
    When o usuário seleciona a ordenação "Price (high to low)"
    Then os produtos devem estar ordenados por preço decrescente

  @regressao @P-007
  Scenario: P-007 - Adicionar produto ao carrinho com problem_user
    When o usuário clica em "Add to cart" do produto "Sauce Labs Backpack"
    Then o contador do carrinho deve exibir "1"
    And o botão do produto deve mudar para "Remove"

  @regressao @bug_conhecido @P-008
  Scenario: P-008 - [BUG] Remover produto do inventário não funciona com problem_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    When o usuário clica em "Remove" do produto "Sauce Labs Backpack" no inventário
    Then o produto deve ser removido do carrinho
    And o contador do carrinho deve desaparecer
    # COMPORTAMENTO REAL: o botão não executa a remoção — item permanece no carrinho

  @regressao @bug_conhecido @P-009
  Scenario: P-009 - [BUG] Clique no nome do produto navega para produto errado
    When o usuário clica no nome do produto "Sauce Labs Backpack"
    Then a página de detalhe deve exibir "Sauce Labs Backpack"
    # COMPORTAMENTO REAL: alguns produtos redirecionam para detalhe de produto incorreto

  @regressao @P-010
  Scenario: P-010 - Clicar na imagem do produto redireciona (com problem_user)
    When o usuário clica na imagem do produto "Sauce Labs Backpack"
    Then o usuário deve ser redirecionado para uma página de detalhe de produto

  @regressao @P-011
  Scenario: P-011 - Navegar para carrinho via ícone com problem_user
    When o usuário clica no ícone do carrinho
    Then o usuário deve estar na página do carrinho

  @regressao @P-012
  Scenario: P-012 - Menu lateral abre e fecha com problem_user
    When o usuário abre o menu lateral
    Then as opções do menu devem estar visíveis
    When o usuário fecha o menu lateral
    Then o menu deve estar fechado

  # ─── CARRINHO ────────────────────────────────────────────────────────────────

  @regressao @P-013
  Scenario: P-013 - Visualizar itens no carrinho com problem_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário adicionou "Sauce Labs Bike Light" ao carrinho
    When o usuário navega para o carrinho
    Then o carrinho deve conter 2 itens
    And cada item deve exibir nome, quantidade e preço

  @regressao @P-014
  Scenario: P-014 - Remover item do carrinho com problem_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário remove "Sauce Labs Backpack" do carrinho
    Then o carrinho deve estar vazio

  @regressao @P-015
  Scenario: P-015 - Continuar comprando a partir do carrinho com problem_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário clica em "Continue Shopping"
    Then o usuário deve retornar à página de inventário
    And o badge do carrinho deve exibir "1"

  # ─── CHECKOUT ────────────────────────────────────────────────────────────────

  @smoke @regressao @P-016
  Scenario: P-016 - Fluxo completo de checkout com problem_user (happy path)
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário inicia o checkout
    And preenche os dados "João" "Silva" "01310-100"
    And avança para o overview
    Then o produto "Sauce Labs Backpack" deve estar no overview
    And o total deve ser a soma de subtotal e imposto
    When o usuário finaliza a compra
    Then a mensagem "Thank you for your order!" deve ser exibida

  @regressao @P-017
  Scenario: P-017 - Validação de campos obrigatórios no checkout com problem_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário inicia o checkout
    And clica em continuar sem preencher nenhum campo
    Then uma mensagem de erro de campo obrigatório deve ser exibida

  @regressao @P-018
  Scenario: P-018 - Cancelar checkout step 1 com problem_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário inicia o checkout
    And cancela o checkout
    Then o usuário deve estar no carrinho com os itens preservados

  @regressao @P-019
  Scenario: P-019 - Logout com problem_user
    When o usuário abre o menu lateral
    And clica em Logout
    Then o usuário deve ser redirecionado para a página de login
