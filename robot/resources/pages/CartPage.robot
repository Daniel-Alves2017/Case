*** Settings ***
Library     SeleniumLibrary
Resource    ../variables/variables.robot

*** Variables ***
# Seletores — Página do Carrinho
${CART_LIST}            css=.cart_list
${CART_ITEMS}           css=.cart_item
${BTN_CHECKOUT}         id=checkout
${BTN_CONTINUE_SHOP}    id=continue-shopping
${CART_TITLE}           css=.title
${CART_BADGE}           css=.shopping_cart_badge

*** Keywords ***
Verificar Página Do Carrinho Carregada
    Wait Until Location Contains    cart    timeout=${DEFAULT_TIMEOUT}
    Wait Until Element Is Visible    ${CART_LIST}    timeout=${DEFAULT_TIMEOUT}
    Element Should Contain    ${CART_TITLE}    Your Cart

Obter Quantidade De Itens No Carrinho
    ${items}=    Get WebElements    ${CART_ITEMS}
    ${count}=    Get Length    ${items}
    RETURN    ${count}

Verificar Quantidade De Itens No Carrinho
    [Arguments]    ${quantidade_esperada}
    ${count}=    Obter Quantidade De Itens No Carrinho
    Should Be Equal As Integers    ${count}    ${quantidade_esperada}

Verificar Carrinho Vazio
    ${items}=    Get WebElements    ${CART_ITEMS}
    ${count}=    Get Length    ${items}
    Should Be Equal As Integers    ${count}    0

Verificar Produto No Carrinho
    [Arguments]    ${nome_produto}
    Element Should Be Visible    xpath=//div[@class='inventory_item_name' and text()='${nome_produto}']

Remover Item Do Carrinho
    [Arguments]    ${nome_produto}
    Click Element    xpath=//div[text()='${nome_produto}']/ancestor::div[@class='cart_item']//button[contains(text(),'Remove')]
    Wait Until Element Is Not Visible    xpath=//div[@class='inventory_item_name' and text()='${nome_produto}']    timeout=${DEFAULT_TIMEOUT}

Verificar Detalhes Do Item No Carrinho
    [Arguments]    ${nome_produto}
    ${item_xpath}=    Set Variable    xpath=//div[text()='${nome_produto}']/ancestor::div[@class='cart_item']
    Element Should Be Visible    ${item_xpath}//div[@class='inventory_item_name']
    Element Should Be Visible    ${item_xpath}//div[@class='inventory_item_desc']
    Element Should Be Visible    ${item_xpath}//div[@class='inventory_item_price']
    Element Should Be Visible    ${item_xpath}//div[@class='cart_quantity']

Ir Para Checkout
    Click Element    ${BTN_CHECKOUT}
    Wait Until Location Contains    checkout-step-one    timeout=${DEFAULT_TIMEOUT}

Continuar Comprando
    Click Element    ${BTN_CONTINUE_SHOP}
    Wait Until Location Contains    inventory    timeout=${DEFAULT_TIMEOUT}

Verificar Badge Do Carrinho
    [Arguments]    ${valor}
    Wait Until Element Is Visible    ${CART_BADGE}    timeout=${DEFAULT_TIMEOUT}
    Element Should Contain    ${CART_BADGE}    ${valor}

Verificar Badge Do Carrinho Ausente
    Element Should Not Be Visible    ${CART_BADGE}
