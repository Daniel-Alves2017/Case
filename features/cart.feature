# language: pt

@carrinho
Feature: Gerenciamento do Carrinho de Compras
  Como um usuário autenticado no SauceDemo
  Eu quero gerenciar os itens do meu carrinho
  Para revisar minha seleção antes de finalizar a compra

  Background:
    Given que o usuário está autenticado como "standard_user" com senha "secret_sauce"
    And o usuário está na página de inventário

  @smoke @regressao @E2E
  Scenario: CT-021 - Visualizar carrinho com itens adicionados
    Given o usuário adicionou os seguintes produtos ao carrinho:
      | Produto               |
      | Sauce Labs Backpack   |
      | Sauce Labs Bike Light |
    When o usuário navega para o carrinho
    Then a página do carrinho deve exibir 2 itens
    And os produtos "Sauce Labs Backpack" e "Sauce Labs Bike Light" devem estar listados
    And cada item deve exibir nome, descrição, quantidade e preço

  @regressao @E2E
  Scenario: CT-022 - Carrinho vazio
    When o usuário navega para o carrinho sem adicionar produtos
    Then a lista do carrinho deve estar vazia
    And o botão "Checkout" deve estar visível

  @regressao @E2E
  Scenario: CT-023 - Remover item do carrinho
    Given o usuário adicionou o produto "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário clica em "Remove" do item "Sauce Labs Backpack" no carrinho
    Then o item "Sauce Labs Backpack" deve ser removido do carrinho
    And o contador do carrinho deve desaparecer

  @regressao @E2E
  Scenario: CT-024 - Continuar comprando a partir do carrinho
    Given o usuário adicionou o produto "Sauce Labs Backpack" ao carrinho
    And o usuário navega para o carrinho
    When o usuário clica em "Continue Shopping"
    Then o usuário deve ser redirecionado para a página de inventário
    And o contador do carrinho deve continuar exibindo "1"

  @regressao @E2E
  Scenario: CT-025 - Itens do carrinho persistem ao navegar entre páginas
    Given o usuário adicionou o produto "Sauce Labs Backpack" ao carrinho
    When o usuário navega para a página de detalhe do produto "Sauce Labs Backpack"
    And o usuário retorna para a página de inventário
    Then o contador do carrinho ainda deve exibir "1"

  @regressao @E2E @limitacao
  Scenario: CT-034 - Quantidade máxima por produto é 1 (sem seletor de quantidade)
    # Documenta a limitação atual: a UI não possui campo para alterar quantidade
    Given o usuário adicionou o produto "Sauce Labs Backpack" ao carrinho
    When o usuário navega para o carrinho
    Then a quantidade exibida para "Sauce Labs Backpack" deve ser "1"
    And não deve existir campo para alterar a quantidade do produto no carrinho
    And não deve existir botão para incrementar a quantidade no inventário

  @melhoria
  Scenario: CT-035 - [MELHORIA] Adicionar mais de 1 unidade do mesmo produto
    # Cenário futuro — funcionalidade não existe na versão atual da aplicação
    # Pré-condição: a aplicação implementar seletor de quantidade
    Given o usuário está na página de inventário
    When o usuário define a quantidade "3" para o produto "Sauce Labs Backpack"
    And o usuário clica em "Add to cart" do produto "Sauce Labs Backpack"
    Then o contador do carrinho deve exibir "3"
    And no carrinho a quantidade do produto "Sauce Labs Backpack" deve ser "3"
    And o subtotal deve refletir o preço unitário multiplicado por 3
