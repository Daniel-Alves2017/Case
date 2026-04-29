# language: pt

@checkout
Feature: Fluxo de Checkout
  Como um usuário autenticado no SauceDemo
  Eu quero finalizar minha compra preenchendo os dados necessários
  Para concluir meu pedido com sucesso

  Background:
    Given que o usuário está autenticado como "standard_user" com senha "secret_sauce"
    And o usuário adicionou o produto "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho

  @smoke @regressao @E2E
  Scenario: CT-026 - Fluxo completo de checkout (happy path)
    When o usuário clica em "Checkout"
    And o usuário preenche o campo "First Name" com "João"
    And o usuário preenche o campo "Last Name" com "Silva"
    And o usuário preenche o campo "Zip/Postal Code" com "01310-100"
    And o usuário clica em "Continue"
    Then o usuário deve ser redirecionado para a página de overview
    And o produto "Sauce Labs Backpack" deve estar listado no overview
    And o subtotal deve estar visível
    And o imposto deve estar visível
    And o total deve corresponder à soma de subtotal e imposto
    When o usuário clica em "Finish"
    Then o usuário deve ser redirecionado para a página de confirmação
    And a mensagem "Thank you for your order!" deve ser exibida

  @regressao @E2E
  Scenario: CT-027 - Checkout sem preencher o primeiro nome
    When o usuário clica em "Checkout"
    And deixa o campo "First Name" em branco
    And o usuário preenche o campo "Last Name" com "Silva"
    And o usuário preenche o campo "Zip/Postal Code" com "01310-100"
    And o usuário clica em "Continue"
    Then uma mensagem de erro deve ser exibida
    And a mensagem deve conter "First Name is required"

  @regressao @E2E
  Scenario: CT-028 - Checkout sem preencher o sobrenome
    When o usuário clica em "Checkout"
    And o usuário preenche o campo "First Name" com "João"
    And deixa o campo "Last Name" em branco
    And o usuário preenche o campo "Zip/Postal Code" com "01310-100"
    And o usuário clica em "Continue"
    Then uma mensagem de erro deve ser exibida
    And a mensagem deve conter "Last Name is required"

  @regressao @E2E
  Scenario: CT-029 - Checkout sem preencher o CEP
    When o usuário clica em "Checkout"
    And o usuário preenche o campo "First Name" com "João"
    And o usuário preenche o campo "Last Name" com "Silva"
    And deixa o campo "Zip/Postal Code" em branco
    And o usuário clica em "Continue"
    Then uma mensagem de erro deve ser exibida
    And a mensagem deve conter "Postal Code is required"

  @regressao @E2E
  Scenario: CT-030 - Cancelar checkout e retornar ao carrinho
    When o usuário clica em "Checkout"
    And o usuário clica em "Cancel"
    Then o usuário deve ser redirecionado para a página do carrinho
    And o produto "Sauce Labs Backpack" ainda deve estar no carrinho

  @regressao @E2E
  Scenario: CT-031 - Cancelar overview e retornar ao inventário
    When o usuário clica em "Checkout"
    And o usuário preenche o campo "First Name" com "João"
    And o usuário preenche o campo "Last Name" com "Silva"
    And o usuário preenche o campo "Zip/Postal Code" com "01310-100"
    And o usuário clica em "Continue"
    And o usuário clica em "Cancel" na página de overview
    Then o usuário deve ser redirecionado para a página de inventário

  @regressao @E2E
  Scenario: CT-032 - Validar cálculo do total na página de overview
    Given o usuário também adicionou o produto "Sauce Labs Bike Light" ao carrinho
    When o usuário clica em "Checkout"
    And o usuário preenche o campo "First Name" com "João"
    And o usuário preenche o campo "Last Name" com "Silva"
    And o usuário preenche o campo "Zip/Postal Code" com "01310-100"
    And o usuário clica em "Continue"
    Then o total exibido deve ser a soma dos preços dos itens mais o imposto calculado

  @regressao @E2E
  Scenario: CT-033 - Voltar ao inventário após confirmação de compra
    When o usuário clica em "Checkout"
    And o usuário preenche o campo "First Name" com "João"
    And o usuário preenche o campo "Last Name" com "Silva"
    And o usuário preenche o campo "Zip/Postal Code" com "01310-100"
    And o usuário clica em "Continue"
    And o usuário clica em "Finish"
    And o usuário clica em "Back Home"
    Then o usuário deve ser redirecionado para a página de inventário
    And o contador do carrinho deve estar vazio
