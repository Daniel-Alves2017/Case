# language: pt

@glitch_user
Feature: Cenários com performance_glitch_user — Validação com Lentidão Intencional
  Como QA analisando o perfil performance_glitch_user do SauceDemo
  Eu quero executar todos os fluxos da aplicação com timeouts estendidos
  Para confirmar que a funcionalidade está correta apesar da lentidão artificial

  Background:
    Given que o usuário "performance_glitch_user" está autenticado com senha "secret_sauce"
    And o usuário está na página de inventário (com timeout estendido)

  # ─── INVENTÁRIO ──────────────────────────────────────────────────────────────

  @smoke @regressao @G-001
  Scenario: G-001 - Inventário carrega completamente com glitch_user
    Then a página de inventário deve exibir 6 produtos
    And cada produto deve ter nome, preço e botão Add to cart visíveis
    And as imagens dos produtos devem ser distintas

  @regressao @G-002
  Scenario: G-002 - Ordenação A→Z funciona com glitch_user
    When o usuário seleciona a ordenação "Name (A to Z)"
    Then os produtos devem estar ordenados alfabeticamente de A a Z

  @regressao @G-003
  Scenario: G-003 - Ordenação Z→A funciona com glitch_user
    When o usuário seleciona a ordenação "Name (Z to A)"
    Then os produtos devem estar ordenados alfabeticamente de Z a A

  @regressao @G-004
  Scenario: G-004 - Ordenação por preço crescente funciona com glitch_user
    When o usuário seleciona a ordenação "Price (low to high)"
    Then os produtos devem estar ordenados por preço crescente

  @regressao @G-005
  Scenario: G-005 - Ordenação por preço decrescente funciona com glitch_user
    When o usuário seleciona a ordenação "Price (high to low)"
    Then os produtos devem estar ordenados por preço decrescente

  @smoke @regressao @G-006
  Scenario: G-006 - Adicionar produto ao carrinho com glitch_user
    When o usuário clica em "Add to cart" do produto "Sauce Labs Backpack"
    Then o contador do carrinho deve exibir "1"
    And o botão do produto deve mudar para "Remove"

  @regressao @G-007
  Scenario: G-007 - Remover produto do inventário com glitch_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    When o usuário clica em "Remove" do produto "Sauce Labs Backpack" no inventário
    Then o produto deve ser removido do carrinho
    And o contador do carrinho deve desaparecer

  @regressao @G-008
  Scenario: G-008 - Adicionar múltiplos produtos com glitch_user
    When o usuário adiciona os produtos "Sauce Labs Backpack", "Sauce Labs Bike Light" e "Sauce Labs Bolt T-Shirt"
    Then o contador do carrinho deve exibir "3"

  @regressao @G-009
  Scenario: G-009 - Navegar para detalhe pelo nome com glitch_user
    When o usuário clica no nome do produto "Sauce Labs Backpack"
    Then a página de detalhe deve exibir "Sauce Labs Backpack"

  @regressao @G-010
  Scenario: G-010 - Navegar para detalhe pela imagem com glitch_user
    When o usuário clica na imagem do produto "Sauce Labs Backpack"
    Then o usuário deve ser redirecionado para uma página de detalhe de produto

  @regressao @G-011
  Scenario: G-011 - Menu lateral funciona com glitch_user
    When o usuário abre o menu lateral
    Then as opções do menu devem estar visíveis
    When o usuário fecha o menu lateral
    Then o menu deve estar fechado

  # ─── CARRINHO ────────────────────────────────────────────────────────────────

  @regressao @G-012
  Scenario: G-012 - Visualizar carrinho com glitch_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário adicionou "Sauce Labs Bike Light" ao carrinho
    When o usuário navega para o carrinho
    Then o carrinho deve conter 2 itens
    And cada item deve exibir nome, quantidade e preço

  @regressao @G-013
  Scenario: G-013 - Remover item do carrinho com glitch_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário remove "Sauce Labs Backpack" do carrinho
    Then o carrinho deve estar vazio

  @regressao @G-014
  Scenario: G-014 - Continuar comprando com glitch_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário clica em "Continue Shopping"
    Then o usuário deve retornar à página de inventário
    And o badge do carrinho deve exibir "1"

  # ─── CHECKOUT ────────────────────────────────────────────────────────────────

  @smoke @regressao @G-015
  Scenario: G-015 - Fluxo completo de checkout com glitch_user (happy path)
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário inicia o checkout
    And preenche os dados "João" "Silva" "01310-100"
    And avança para o overview
    Then o produto "Sauce Labs Backpack" deve estar no overview
    And o total deve ser a soma de subtotal e imposto
    When o usuário finaliza a compra
    Then a mensagem "Thank you for your order!" deve ser exibida

  @regressao @G-016
  Scenario: G-016 - Validações de formulário no checkout com glitch_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário inicia o checkout
    And clica em continuar sem preencher nenhum campo
    Then uma mensagem de erro de campo obrigatório deve ser exibida

  @regressao @G-017
  Scenario: G-017 - Logout com glitch_user
    When o usuário abre o menu lateral
    And clica em Logout
    Then o usuário deve ser redirecionado para a página de login
