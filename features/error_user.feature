# language: pt

@error_user
Feature: Cenários com error_user — Validação de Comportamentos com Erro
  Como QA analisando o perfil error_user do SauceDemo
  Eu quero executar todos os fluxos da aplicação
  Para identificar quais ações causam erros ou comportamentos inesperados

  Background:
    Given que o usuário "error_user" está autenticado com senha "secret_sauce"
    And o usuário está na página de inventário

  # ─── INVENTÁRIO ──────────────────────────────────────────────────────────────

  @smoke @regressao @E-001
  Scenario: E-001 - Inventário carrega com error_user
    Then a página de inventário deve exibir 6 produtos
    And cada produto deve ter nome, preço e botão Add to cart visíveis

  @regressao @E-002
  Scenario: E-002 - Ordenação A→Z com error_user
    When o usuário seleciona a ordenação "Name (A to Z)"
    Then os produtos devem estar ordenados alfabeticamente de A a Z

  @regressao @bug_conhecido @E-003
  Scenario: E-003 - [BUG] Ordenação Z→A com error_user
    When o usuário seleciona a ordenação "Name (Z to A)"
    Then os produtos devem estar ordenados alfabeticamente de Z a A
    # COMPORTAMENTO REAL: a ordenação pode não funcionar corretamente com error_user

  @regressao @E-004
  Scenario: E-004 - Ordenação por preço crescente com error_user
    When o usuário seleciona a ordenação "Price (low to high)"
    Then os produtos devem estar ordenados por preço crescente

  @regressao @E-005
  Scenario: E-005 - Ordenação por preço decrescente com error_user
    When o usuário seleciona a ordenação "Price (high to low)"
    Then os produtos devem estar ordenados por preço decrescente

  @smoke @regressao @E-006
  Scenario: E-006 - Adicionar produto ao carrinho com error_user
    When o usuário clica em "Add to cart" do produto "Sauce Labs Backpack"
    Then o contador do carrinho deve exibir "1"

  @regressao @bug_conhecido @E-007
  Scenario: E-007 - [BUG] Remover produto do inventário com error_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    When o usuário clica em "Remove" do produto "Sauce Labs Backpack" no inventário
    Then o produto deve ser removido do carrinho
    # COMPORTAMENTO REAL: o botão Remove pode não funcionar com error_user

  @regressao @E-008
  Scenario: E-008 - Adicionar múltiplos produtos com error_user
    When o usuário adiciona os produtos "Sauce Labs Backpack" e "Sauce Labs Bike Light"
    Then o contador do carrinho deve exibir "2"

  @regressao @E-009
  Scenario: E-009 - Navegar para detalhe pelo nome com error_user
    When o usuário clica no nome do produto "Sauce Labs Backpack"
    Then a página de detalhe deve exibir "Sauce Labs Backpack"

  @regressao @E-010
  Scenario: E-010 - Menu lateral funciona com error_user
    When o usuário abre o menu lateral
    Then as opções do menu devem estar visíveis
    When o usuário fecha o menu lateral
    Then o menu deve estar fechado

  # ─── CARRINHO ────────────────────────────────────────────────────────────────

  @regressao @E-011
  Scenario: E-011 - Visualizar carrinho com error_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    When o usuário navega para o carrinho
    Then o carrinho deve conter 1 item
    And o item deve exibir nome, quantidade e preço

  @regressao @E-012
  Scenario: E-012 - Remover item do carrinho com error_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário remove "Sauce Labs Backpack" do carrinho
    Then o carrinho deve estar vazio

  @regressao @E-013
  Scenario: E-013 - Continuar comprando com error_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário clica em "Continue Shopping"
    Then o usuário deve retornar à página de inventário

  # ─── CHECKOUT ────────────────────────────────────────────────────────────────

  @regressao @bug_conhecido @E-014
  Scenario: E-014 - [BUG] Campo Last Name pode não aceitar input no checkout com error_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário inicia o checkout
    And preenche os dados "João" "Silva" "01310-100"
    Then os campos devem conter os valores inseridos
    # COMPORTAMENTO REAL: o campo Last Name pode não registrar o valor digitado

  @smoke @regressao @E-015
  Scenario: E-015 - Fluxo completo de checkout com error_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário inicia o checkout
    And preenche os dados "João" "Silva" "01310-100"
    And avança para o overview
    Then o produto "Sauce Labs Backpack" deve estar no overview
    When o usuário finaliza a compra
    Then a mensagem "Thank you for your order!" deve ser exibida

  @regressao @E-016
  Scenario: E-016 - Validações de formulário no checkout com error_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário inicia o checkout
    And clica em continuar sem preencher nenhum campo
    Then uma mensagem de erro de campo obrigatório deve ser exibida

  @regressao @E-017
  Scenario: E-017 - Cancelar checkout com error_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário inicia o checkout
    And cancela o checkout
    Then o usuário deve estar no carrinho com os itens preservados

  @regressao @E-018
  Scenario: E-018 - Logout com error_user
    When o usuário abre o menu lateral
    And clica em Logout
    Then o usuário deve ser redirecionado para a página de login
