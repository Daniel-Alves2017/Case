*** Settings ***
Library     SeleniumLibrary
Library     String
Resource    ../variables/variables.robot

*** Variables ***
# Seletores — Checkout Step 1
${INPUT_FIRST_NAME}     id=first-name
${INPUT_LAST_NAME}      id=last-name
${INPUT_ZIP}            id=postal-code
${BTN_CONTINUE}         id=continue
${BTN_CANCEL}           id=cancel
${MSG_ERROR}            css=[data-test="error"]

# Seletores — Checkout Step 2 (Overview)
${OVERVIEW_ITEMS}           css=.cart_item
${OVERVIEW_SUBTOTAL}        css=.summary_subtotal_label
${OVERVIEW_TAX}             css=.summary_tax_label
${OVERVIEW_TOTAL}           css=.summary_total_label
${BTN_FINISH}               id=finish
${BTN_CANCEL_OVERVIEW}      id=cancel

# Seletores — Checkout Complete
${COMPLETE_HEADER}      css=.complete-header
${COMPLETE_TEXT}        css=.complete-text
${BTN_BACK_HOME}        id=back-to-products

*** Keywords ***
Verificar Página Checkout Step 1 Carregada
    Wait Until Location Contains    checkout-step-one    timeout=${DEFAULT_TIMEOUT}
    Wait Until Element Is Visible    ${INPUT_FIRST_NAME}    timeout=${DEFAULT_TIMEOUT}

Preencher Dados De Checkout
    [Arguments]    ${primeiro_nome}    ${sobrenome}    ${cep}
    Clear Element Text    ${INPUT_FIRST_NAME}
    Input Text    ${INPUT_FIRST_NAME}    ${primeiro_nome}
    Clear Element Text    ${INPUT_LAST_NAME}
    Input Text    ${INPUT_LAST_NAME}    ${sobrenome}
    Clear Element Text    ${INPUT_ZIP}
    Input Text    ${INPUT_ZIP}    ${cep}

Clicar Em Continuar
    Click Element    ${BTN_CONTINUE}

Clicar Em Cancelar Checkout
    Click Element    ${BTN_CANCEL}
    Wait Until Location Contains    cart    timeout=${DEFAULT_TIMEOUT}

Verificar Mensagem De Erro No Checkout
    [Arguments]    ${mensagem_esperada}
    Wait Until Element Is Visible    ${MSG_ERROR}    timeout=${DEFAULT_TIMEOUT}
    Element Should Contain    ${MSG_ERROR}    ${mensagem_esperada}

# Overview
Verificar Página De Overview Carregada
    Wait Until Location Contains    checkout-step-two    timeout=${DEFAULT_TIMEOUT}
    Wait Until Element Is Visible    ${BTN_FINISH}    timeout=${DEFAULT_TIMEOUT}

Verificar Produto No Overview
    [Arguments]    ${nome_produto}
    Element Should Be Visible    xpath=//div[@class='inventory_item_name' and text()='${nome_produto}']

Obter Subtotal Do Overview
    ${texto}=    Get Text    ${OVERVIEW_SUBTOTAL}
    ${valor}=    Evaluate    float('${texto}'.split('$')[-1].strip())
    RETURN    ${valor}

Obter Imposto Do Overview
    ${texto}=    Get Text    ${OVERVIEW_TAX}
    ${valor}=    Evaluate    float('${texto}'.split('$')[-1].strip())
    RETURN    ${valor}

Obter Total Do Overview
    ${texto}=    Get Text    ${OVERVIEW_TOTAL}
    ${valor}=    Evaluate    float('${texto}'.split('$')[-1].strip())
    RETURN    ${valor}

Verificar Cálculo Do Total
    ${subtotal}=    Obter Subtotal Do Overview
    ${imposto}=     Obter Imposto Do Overview
    ${total}=       Obter Total Do Overview
    ${calculado}=   Evaluate    round(${subtotal} + ${imposto}, 2)
    Should Be Equal As Numbers    ${total}    ${calculado}

Finalizar Compra
    Click Element    ${BTN_FINISH}
    Wait Until Location Contains    checkout-complete    timeout=${DEFAULT_TIMEOUT}

Cancelar Overview E Voltar Ao Inventário
    Click Element    ${BTN_CANCEL_OVERVIEW}
    Wait Until Location Contains    inventory    timeout=${DEFAULT_TIMEOUT}

# Complete
Verificar Página De Confirmação Carregada
    Wait Until Location Contains    checkout-complete    timeout=${DEFAULT_TIMEOUT}
    Element Should Be Visible    ${COMPLETE_HEADER}

Verificar Mensagem De Confirmação
    [Arguments]    ${mensagem_esperada}
    Element Should Contain    ${COMPLETE_HEADER}    ${mensagem_esperada}

Voltar Para Inventário Após Compra
    Click Element    ${BTN_BACK_HOME}
    Wait Until Location Contains    inventory    timeout=${DEFAULT_TIMEOUT}
