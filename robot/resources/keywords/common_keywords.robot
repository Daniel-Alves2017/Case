*** Settings ***
Library     SeleniumLibrary
Resource    ../variables/variables.robot
Resource    ../pages/LoginPage.robot
Resource    ../pages/InventoryPage.robot
Resource    ../pages/CartPage.robot
Resource    ../pages/CheckoutPage.robot

*** Keywords ***
Iniciar Sessão De Teste
    [Documentation]    Abre o browser e configura o contexto inicial
    Open Browser    ${BASE_URL}    ${BROWSER}
    Maximize Browser Window
    Set Selenium Speed    0.2s
    Set Selenium Timeout    ${DEFAULT_TIMEOUT}

Encerrar Sessão De Teste
    [Documentation]    Fecha o browser ao final do teste
    Close Browser

Autenticar Como Usuário Padrão
    Realizar Login    ${STANDARD_USER}    ${VALID_PASSWORD}
    Verificar Página de Inventário Carregada

Autenticar Como Usuário Com Problema
    Realizar Login    ${PROBLEM_USER}    ${VALID_PASSWORD}
    Verificar Página de Inventário Carregada

Autenticar Como Usuário Com Lentidão
    Realizar Login    ${GLITCH_USER}    ${VALID_PASSWORD}
    Wait Until Element Is Visible    css=.inventory_list    timeout=${LONG_TIMEOUT}

Setup Login E Inventário
    [Documentation]    Suite setup: abre browser, faz login e verifica inventário
    Iniciar Sessão De Teste
    Autenticar Como Usuário Padrão

Setup Login Apenas
    [Documentation]    Suite setup: abre browser e navega para login
    Iniciar Sessão De Teste
    Abrir Página de Login

Adicionar Produto E Ir Para Carrinho
    [Arguments]    ${nome_produto}
    Adicionar Produto Ao Carrinho    ${nome_produto}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada

Fazer Checkout Completo
    [Arguments]    ${primeiro_nome}    ${sobrenome}    ${cep}
    Ir Para Checkout
    Verificar Página Checkout Step 1 Carregada
    Preencher Dados De Checkout    ${primeiro_nome}    ${sobrenome}    ${cep}
    Clicar Em Continuar
    Verificar Página De Overview Carregada

Tirar Screenshot De Falha
    [Documentation]    Captura evidência em caso de falha
    Capture Page Screenshot    EMBED

Verificar URL Atual
    [Arguments]    ${url_esperada}
    ${url_atual}=    Get Location
    Should Contain    ${url_atual}    ${url_esperada}
