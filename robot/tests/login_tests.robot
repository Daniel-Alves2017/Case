*** Settings ***
Documentation       Suite de testes de autenticação — SauceDemo
...                 Nível: E2E | Pirâmide: Topo
...                 BDD: Given/When/Then via keywords Robot Framework

Library             SeleniumLibrary
Resource            ../resources/keywords/common_keywords.robot
Resource            ../resources/pages/LoginPage.robot
Resource            ../resources/pages/InventoryPage.robot

Suite Setup         Setup Login Apenas
Suite Teardown      Encerrar Sessão De Teste
Test Setup          Abrir Página de Login
Test Teardown       Run Keyword If Test Failed    Tirar Screenshot De Falha

*** Test Cases ***

# CT-001
CT-001 Login Com Credenciais Válidas
    [Documentation]    Verifica acesso com usuário e senha válidos
    [Tags]             smoke    regressao    E2E    login
    Given que o usuário acessa a página de login
    When o usuário informa o username "${STANDARD_USER}"
    And o usuário informa a senha "${VALID_PASSWORD}"
    And o usuário clica no botão de Login
    Then o usuário deve ser redirecionado para o inventário

# CT-002
CT-002 Login Com Senha Incorreta
    [Documentation]    Verifica exibição de erro com senha inválida
    [Tags]             regressao    E2E    login
    Given que o usuário acessa a página de login
    When o usuário informa o username "${STANDARD_USER}"
    And o usuário informa a senha "senha_incorreta"
    And o usuário clica no botão de Login
    Then a mensagem de erro deve conter "Username and password do not match"
    And o usuário permanece na página de login

# CT-003
CT-003 Login Com Usuário Bloqueado
    [Documentation]    Verifica que usuário bloqueado não consegue acessar
    [Tags]             regressao    E2E    login
    Given que o usuário acessa a página de login
    When o usuário informa o username "${LOCKED_USER}"
    And o usuário informa a senha "${VALID_PASSWORD}"
    And o usuário clica no botão de Login
    Then a mensagem de erro deve conter "Sorry, this user has been locked out"
    And o usuário permanece na página de login

# CT-004
CT-004 Login Sem Preencher Username
    [Documentation]    Verifica validação de campo username vazio
    [Tags]             regressao    E2E    login
    Given que o usuário acessa a página de login
    When o usuário clica no botão de Login sem preencher os campos
    Then a mensagem de erro deve conter "Username is required"

# CT-005
CT-005 Login Sem Preencher Senha
    [Documentation]    Verifica validação de campo password vazio
    [Tags]             regressao    E2E    login
    Given que o usuário acessa a página de login
    When o usuário informa o username "${STANDARD_USER}"
    And o usuário clica no botão de Login
    Then a mensagem de erro deve conter "Password is required"

# CT-006
CT-006 Logout Do Sistema
    [Documentation]    Verifica que logout redireciona para página de login
    [Tags]             regressao    E2E    login
    Given o usuário está autenticado como usuário padrão
    When o usuário realiza logout
    Then o usuário deve ser redirecionado para a página de login

# CT-007a
CT-007a Login Com Problem User Concede Acesso
    [Documentation]    Verifica acesso com problem_user
    [Tags]             regressao    E2E    login
    Given que o usuário acessa a página de login
    When o usuário informa o username "${PROBLEM_USER}"
    And o usuário informa a senha "${VALID_PASSWORD}"
    And o usuário clica no botão de Login
    Then o usuário deve ser redirecionado para o inventário

# CT-007b
CT-007b Login Com Performance Glitch User Concede Acesso
    [Documentation]    Verifica acesso com performance_glitch_user (timeout maior)
    [Tags]             regressao    E2E    login
    Given que o usuário acessa a página de login
    When o usuário informa o username "${GLITCH_USER}"
    And o usuário informa a senha "${VALID_PASSWORD}"
    And o usuário clica no botão de Login
    Then o inventário deve carregar mesmo com lentidão

*** Keywords ***
que o usuário acessa a página de login
    Abrir Página de Login

o usuário informa o username "${username}"
    Preencher Username    ${username}

o usuário informa a senha "${senha}"
    Preencher Senha    ${senha}

o usuário clica no botão de Login
    Clicar em Login

o usuário clica no botão de Login sem preencher os campos
    Clicar em Login

o usuário deve ser redirecionado para o inventário
    Wait Until Location Contains    inventory    timeout=${DEFAULT_TIMEOUT}
    Verificar Página de Inventário Carregada

a mensagem de erro deve conter "${msg}"
    Verificar Mensagem de Erro    ${msg}

o usuário permanece na página de login
    Verificar Que Permaneceu na Página de Login

o usuário está autenticado como usuário padrão
    Realizar Login    ${STANDARD_USER}    ${VALID_PASSWORD}
    Verificar Página de Inventário Carregada

o usuário realiza logout
    Realizar Logout

o usuário deve ser redirecionado para a página de login
    Wait Until Location Is    ${BASE_URL}/    timeout=${DEFAULT_TIMEOUT}
    Element Should Be Visible    id=login-button

o inventário deve carregar mesmo com lentidão
    Wait Until Element Is Visible    css=.inventory_list    timeout=${LONG_TIMEOUT}
