# language: pt

@visual_user
Feature: Cenários com visual_user — Validação Funcional com Bugs Visuais
  Como QA analisando o perfil visual_user do SauceDemo
  Eu quero executar todos os fluxos da aplicação
  Para separar o que é funcionalmente correto do que é visualmente quebrado

  Background:
    Given que o usuário "visual_user" está autenticado com senha "secret_sauce"
    And o usuário está na página de inventário

  # ─── INVENTÁRIO ──────────────────────────────────────────────────────────────

  @smoke @regressao @V-001
  Scenario: V-001 - Inventário exibe 6 produtos com visual_user
    Then a página de inventário deve exibir 6 produtos
    And cada produto deve ter nome, preço e botão Add to cart visíveis

  @regressao @bug_visual @V-002
  Scenario: V-002 - [BUG VISUAL] Verificar layout dos cards de produto
    Then todos os produtos devem estar alinhados na grade corretamente
    And os preços devem estar posicionados abaixo das descrições
    # COMPORTAMENTO REAL: alguns elementos podem estar desposicionados visualmente

  @regressao @V-003
  Scenario: V-003 - Ordenação A→Z com visual_user
    When o usuário seleciona a ordenação "Name (A to Z)"
    Then os produtos devem estar ordenados alfabeticamente de A a Z

  @regressao @V-004
  Scenario: V-004 - Ordenação Z→A com visual_user
    When o usuário seleciona a ordenação "Name (Z to A)"
    Then os produtos devem estar ordenados alfabeticamente de Z a A

  @regressao @V-005
  Scenario: V-005 - Ordenação por preço crescente com visual_user
    When o usuário seleciona a ordenação "Price (low to high)"
    Then os produtos devem estar ordenados por preço crescente

  @regressao @V-006
  Scenario: V-006 - Ordenação por preço decrescente com visual_user
    When o usuário seleciona a ordenação "Price (high to low)"
    Then os produtos devem estar ordenados por preço decrescente

  @smoke @regressao @V-007
  Scenario: V-007 - Adicionar produto ao carrinho com visual_user
    When o usuário clica em "Add to cart" do produto "Sauce Labs Backpack"
    Then o contador do carrinho deve exibir "1"
    And o botão do produto deve mudar para "Remove"

  @regressao @V-008
  Scenario: V-008 - Remover produto do inventário com visual_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    When o usuário clica em "Remove" do produto "Sauce Labs Backpack" no inventário
    Then o produto deve ser removido do carrinho
    And o contador do carrinho deve desaparecer

  @regressao @V-009
  Scenario: V-009 - Adicionar múltiplos produtos com visual_user
    When o usuário adiciona os produtos "Sauce Labs Backpack" e "Sauce Labs Bike Light"
    Then o contador do carrinho deve exibir "2"

  @regressao @V-010
  Scenario: V-010 - Navegar para detalhe pelo nome com visual_user
    When o usuário clica no nome do produto "Sauce Labs Backpack"
    Then a página de detalhe deve exibir "Sauce Labs Backpack"

  @regressao @V-011
  Scenario: V-011 - Navegar para detalhe pela imagem com visual_user
    When o usuário clica na imagem do produto "Sauce Labs Backpack"
    Then o usuário deve ser redirecionado para uma página de detalhe de produto

  @regressao @V-012
  Scenario: V-012 - Menu lateral funciona com visual_user
    When o usuário abre o menu lateral
    Then as opções do menu devem estar visíveis
    When o usuário fecha o menu lateral
    Then o menu deve estar fechado

  @regressao @bug_visual @V-013
  Scenario: V-013 - [BUG VISUAL] Badge do carrinho está posicionado corretamente
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    Then o badge do carrinho deve estar visível no ícone do carrinho
    # COMPORTAMENTO REAL: o badge pode estar visualmente desposicionado

  # ─── CARRINHO ────────────────────────────────────────────────────────────────

  @regressao @V-014
  Scenario: V-014 - Visualizar carrinho com visual_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário adicionou "Sauce Labs Bike Light" ao carrinho
    When o usuário navega para o carrinho
    Then o carrinho deve conter 2 itens
    And cada item deve exibir nome, quantidade e preço

  @regressao @V-015
  Scenario: V-015 - Remover item do carrinho com visual_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário remove "Sauce Labs Backpack" do carrinho
    Then o carrinho deve estar vazio

  @regressao @V-016
  Scenario: V-016 - Continuar comprando com visual_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário clica em "Continue Shopping"
    Then o usuário deve retornar à página de inventário
    And o badge do carrinho deve exibir "1"

  # ─── CHECKOUT ────────────────────────────────────────────────────────────────

  @smoke @regressao @V-017
  Scenario: V-017 - Fluxo completo de checkout com visual_user (happy path)
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário inicia o checkout
    And preenche os dados "João" "Silva" "01310-100"
    And avança para o overview
    Then o produto "Sauce Labs Backpack" deve estar no overview
    And o total deve ser a soma de subtotal e imposto
    When o usuário finaliza a compra
    Then a mensagem "Thank you for your order!" deve ser exibida

  @regressao @V-018
  Scenario: V-018 - Validações de formulário no checkout com visual_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário inicia o checkout
    And clica em continuar sem preencher nenhum campo
    Then uma mensagem de erro de campo obrigatório deve ser exibida

  @regressao @V-019
  Scenario: V-019 - Cancelar checkout com visual_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário inicia o checkout
    And cancela o checkout
    Then o usuário deve estar no carrinho com os itens preservados

  @regressao @V-020
  Scenario: V-020 - Cancelar overview com visual_user
    Given o usuário adicionou "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário inicia o checkout
    And preenche os dados "João" "Silva" "01310-100"
    And avança para o overview
    And cancela o overview
    Then o usuário deve estar na página de inventário

  @regressao @V-021
  Scenario: V-021 - Logout com visual_user
    When o usuário abre o menu lateral
    And clica em Logout
    Then o usuário deve ser redirecionado para a página de login
