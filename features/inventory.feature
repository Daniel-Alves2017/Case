# language: pt

@inventario
Feature: Página de Inventário de Produtos
  Como um usuário autenticado no SauceDemo
  Eu quero visualizar e interagir com o catálogo de produtos
  Para selecionar os itens que desejo comprar

  Background:
    Given que o usuário está autenticado como "standard_user" com senha "secret_sauce"
    And o usuário está na página de inventário

  @smoke @regressao @E2E
  Scenario: CT-008 - Exibição de todos os produtos no inventário
    Then a página de inventário deve exibir 6 produtos
    And cada produto deve ter nome visível
    And cada produto deve ter descrição visível
    And cada produto deve ter preço visível
    And cada produto deve ter imagem visível
    And cada produto deve ter o botão "Add to cart"

  @regressao @E2E
  Scenario: CT-009 - Ordenação de produtos de A a Z (padrão)
    When o usuário seleciona a ordenação "Name (A to Z)"
    Then os produtos devem estar ordenados alfabeticamente de A a Z

  @regressao @E2E
  Scenario: CT-010 - Ordenação de produtos de Z a A
    When o usuário seleciona a ordenação "Name (Z to A)"
    Then os produtos devem estar ordenados alfabeticamente de Z a A

  @regressao @E2E
  Scenario: CT-011 - Ordenação por preço do menor para o maior
    When o usuário seleciona a ordenação "Price (low to high)"
    Then os produtos devem estar ordenados por preço crescente

  @regressao @E2E
  Scenario: CT-012 - Ordenação por preço do maior para o menor
    When o usuário seleciona a ordenação "Price (high to low)"
    Then os produtos devem estar ordenados por preço decrescente

  @smoke @regressao @E2E
  Scenario: CT-013 - Adicionar um produto ao carrinho
    When o usuário clica em "Add to cart" do produto "Sauce Labs Backpack"
    Then o contador do carrinho deve exibir "1"
    And o botão do produto deve mudar para "Remove"

  @regressao @E2E
  Scenario: CT-014 - Remover um produto diretamente do inventário
    Given o usuário adicionou o produto "Sauce Labs Backpack" ao carrinho
    When o usuário clica em "Remove" do produto "Sauce Labs Backpack"
    Then o contador do carrinho deve desaparecer
    And o botão do produto deve voltar para "Add to cart"

  @regressao @E2E
  Scenario: CT-015 - Adicionar múltiplos produtos ao carrinho
    When o usuário clica em "Add to cart" do produto "Sauce Labs Backpack"
    And o usuário clica em "Add to cart" do produto "Sauce Labs Bike Light"
    And o usuário clica em "Add to cart" do produto "Sauce Labs Bolt T-Shirt"
    Then o contador do carrinho deve exibir "3"

  @regressao @E2E
  Scenario: CT-016 - Navegar para o detalhe do produto clicando no nome
    When o usuário clica no nome do produto "Sauce Labs Backpack"
    Then o usuário deve ser redirecionado para a página de detalhe do produto
    And o nome do produto exibido deve ser "Sauce Labs Backpack"

  @regressao @E2E
  Scenario: CT-017 - Navegar para o detalhe do produto clicando na imagem
    When o usuário clica na imagem do produto "Sauce Labs Backpack"
    Then o usuário deve ser redirecionado para a página de detalhe do produto
    And o nome do produto exibido deve ser "Sauce Labs Backpack"

  @regressao @E2E
  Scenario: CT-018 - Navegar para o carrinho via ícone
    When o usuário clica no ícone do carrinho
    Then o usuário deve ser redirecionado para a página do carrinho

  @regressao @E2E
  Scenario: CT-019 - Abrir e fechar o menu lateral
    When o usuário clica no botão de menu (hamburger)
    Then o menu lateral deve estar visível
    And as opções "All Items", "About", "Logout", "Reset App State" devem estar presentes
    When o usuário clica no botão de fechar o menu
    Then o menu lateral deve estar fechado

  @regressao @E2E
  Scenario: CT-020 - Reset do estado da aplicação via menu
    Given o usuário adicionou o produto "Sauce Labs Backpack" ao carrinho
    When o usuário abre o menu lateral
    And o usuário clica em "Reset App State"
    Then o contador do carrinho deve desaparecer
    And todos os botões devem exibir "Add to cart"
