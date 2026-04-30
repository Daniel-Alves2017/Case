*** Settings ***
Library     SeleniumLibrary
Resource    ../variables/variables.robot

*** Variables ***
# Seletores — Página de Login
${INPUT_USERNAME}       id=user-name
${INPUT_PASSWORD}       id=password
${BTN_LOGIN}            id=login-button
${MSG_ERROR}            css=[data-test="error"]
${ICON_ERROR}           css=.error-button

*** Keywords ***
Abrir Página de Login
    [Documentation]    Abre a URL base da aplicação, garantindo sessão limpa
    Go To    ${BASE_URL}
    Execute Javascript    localStorage.clear()
    Go To    ${BASE_URL}
    Wait Until Element Is Visible    ${INPUT_USERNAME}    timeout=${DEFAULT_TIMEOUT}
    Title Should Be    Swag Labs

Preencher Username
    [Arguments]    ${username}
    Clear Element Text    ${INPUT_USERNAME}
    Input Text    ${INPUT_USERNAME}    ${username}

Preencher Senha
    [Arguments]    ${password}
    Clear Element Text    ${INPUT_PASSWORD}
    Input Text    ${INPUT_PASSWORD}    ${password}

Clicar em Login
    Click Button    ${BTN_LOGIN}

Realizar Login
    [Arguments]    ${username}    ${password}
    Abrir Página de Login
    Preencher Username    ${username}
    Preencher Senha       ${password}
    Clicar em Login

Realizar Login Com Usuário Padrão
    Realizar Login    ${STANDARD_USER}    ${VALID_PASSWORD}

Verificar Mensagem de Erro
    [Arguments]    ${mensagem_esperada}
    Wait Until Element Is Visible    ${MSG_ERROR}    timeout=${DEFAULT_TIMEOUT}
    Element Should Contain    ${MSG_ERROR}    ${mensagem_esperada}

Verificar Que Permaneceu na Página de Login
    Location Should Be    ${BASE_URL}/
    Element Should Be Visible    ${BTN_LOGIN}

Fechar Mensagem de Erro
    Click Element    ${ICON_ERROR}
    Element Should Not Be Visible    ${MSG_ERROR}
