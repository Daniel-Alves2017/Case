# language: pt

@login
Feature: Autenticação de Usuário
  Como um usuário da plataforma SauceDemo
  Eu quero conseguir realizar o login
  Para ter acesso ao catálogo de produtos

  Background:
    Given que o usuário acessa a página de login "https://www.saucedemo.com"

  @smoke @regressao @E2E
  Scenario: CT-001 - Login com credenciais válidas
    When o usuário informa o username "standard_user"
    And o usuário informa a senha "secret_sauce"
    And o usuário clica no botão "Login"
    Then o usuário deve ser redirecionado para a página de inventário
    And o título da página deve ser "Swag Labs"
    And o header deve exibir "Swag Labs"

  @regressao @E2E
  Scenario: CT-002 - Login com senha incorreta
    When o usuário informa o username "standard_user"
    And o usuário informa a senha "senha_errada"
    And o usuário clica no botão "Login"
    Then uma mensagem de erro deve ser exibida
    And a mensagem deve conter "Username and password do not match"
    And o usuário deve permanecer na página de login

  @regressao @E2E
  Scenario: CT-003 - Login com usuário bloqueado
    When o usuário informa o username "locked_out_user"
    And o usuário informa a senha "secret_sauce"
    And o usuário clica no botão "Login"
    Then uma mensagem de erro deve ser exibida
    And a mensagem deve conter "Sorry, this user has been locked out"
    And o usuário deve permanecer na página de login

  @regressao @E2E
  Scenario: CT-004 - Login com campos em branco
    When o usuário clica no botão "Login" sem preencher os campos
    Then uma mensagem de erro deve ser exibida
    And a mensagem deve conter "Username is required"

  @regressao @E2E
  Scenario: CT-005 - Login com senha em branco
    When o usuário informa o username "standard_user"
    And deixa a senha em branco
    And o usuário clica no botão "Login"
    Then uma mensagem de erro deve ser exibida
    And a mensagem deve conter "Password is required"

  @regressao @E2E
  Scenario: CT-006 - Logout do sistema
    Given que o usuário está autenticado como "standard_user" com senha "secret_sauce"
    When o usuário abre o menu lateral
    And o usuário clica em "Logout"
    Then o usuário deve ser redirecionado para a página de login

  @regressao @E2E
  Scenario Outline: CT-007 - Login com diferentes perfis de usuário
    When o usuário informa o username "<usuario>"
    And o usuário informa a senha "secret_sauce"
    And o usuário clica no botão "Login"
    Then o resultado deve ser "<resultado>"

    Examples:
      | usuario                  | resultado                    |
      | standard_user            | acesso concedido             |
      | locked_out_user          | acesso negado                |
      | problem_user             | acesso concedido             |
      | performance_glitch_user  | acesso concedido             |
