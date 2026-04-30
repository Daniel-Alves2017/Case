*** Settings ***
Library     SeleniumLibrary
Library     Collections
Resource    ../variables/variables.robot

*** Variables ***
# Seletores — Página de Inventário
${INVENTORY_CONTAINER}      css=.inventory_list
${INVENTORY_ITEMS}          css=.inventory_item
${SORT_DROPDOWN}            css=[data-test="product-sort-container"]
${CART_ICON}                css=.shopping_cart_link
${CART_BADGE}               css=.shopping_cart_badge
${BTN_MENU}                 id=react-burger-menu-btn
${BTN_CLOSE_MENU}           id=react-burger-cross-btn
${SIDEBAR_MENU}             css=.bm-menu-wrap
${LINK_ALL_ITEMS}           id=inventory_sidebar_link
${LINK_ABOUT}               id=about_sidebar_link
${LINK_LOGOUT}              id=logout_sidebar_link
${LINK_RESET}               id=reset_sidebar_link
${PAGE_TITLE}               css=.title

*** Keywords ***
Verificar Página de Inventário Carregada
    Wait Until Element Is Visible    ${INVENTORY_CONTAINER}    timeout=${DEFAULT_TIMEOUT}
    Title Should Be    Swag Labs
    Element Should Contain    ${PAGE_TITLE}    Products

Obter Quantidade de Produtos
    ${items}=    Get WebElements    ${INVENTORY_ITEMS}
    ${count}=    Get Length    ${items}
    RETURN    ${count}

Verificar Quantidade de Produtos
    [Arguments]    ${quantidade_esperada}
    ${count}=    Obter Quantidade de Produtos
    Should Be Equal As Integers    ${count}    ${quantidade_esperada}

Verificar Atributos dos Produtos
    ${count}=    Get Element Count    css=.inventory_item_name
    Should Be Equal As Integers    ${count}    6
    ${count}=    Get Element Count    css=.inventory_item_desc
    Should Be Equal As Integers    ${count}    6
    ${count}=    Get Element Count    css=.inventory_item_price
    Should Be Equal As Integers    ${count}    6
    ${count}=    Get Element Count    css=.inventory_item_img img
    Should Be Equal As Integers    ${count}    6
    ${count}=    Get Element Count    css=.btn_inventory
    Should Be Equal As Integers    ${count}    6

Selecionar Ordenação
    [Arguments]    ${opcao}
    Select From List By Label    ${SORT_DROPDOWN}    ${opcao}
    Sleep    0.5s

Obter Nomes dos Produtos Em Ordem
    ${elements}=    Get WebElements    css=.inventory_item_name
    ${names}=    Create List
    FOR    ${el}    IN    @{elements}
        ${text}=    Get Text    ${el}
        Append To List    ${names}    ${text}
    END
    RETURN    ${names}

Obter Preços dos Produtos Em Ordem
    ${elements}=    Get WebElements    css=.inventory_item_price
    ${prices}=    Create List
    FOR    ${el}    IN    @{elements}
        ${text}=    Get Text    ${el}
        ${price}=    Evaluate    float('${text}'.replace('$', ''))
        Append To List    ${prices}    ${price}
    END
    RETURN    ${prices}

Verificar Ordenação Alfabética Crescente
    ${names}=    Obter Nomes dos Produtos Em Ordem
    ${sorted}=    Evaluate    sorted(${names})
    Lists Should Be Equal    ${names}    ${sorted}

Verificar Ordenação Alfabética Decrescente
    ${names}=    Obter Nomes dos Produtos Em Ordem
    ${sorted}=    Evaluate    sorted(${names}, reverse=True)
    Lists Should Be Equal    ${names}    ${sorted}

Verificar Ordenação Por Preço Crescente
    ${prices}=    Obter Preços dos Produtos Em Ordem
    ${sorted}=    Evaluate    sorted(${prices})
    Lists Should Be Equal    ${prices}    ${sorted}

Verificar Ordenação Por Preço Decrescente
    ${prices}=    Obter Preços dos Produtos Em Ordem
    ${sorted}=    Evaluate    sorted(${prices}, reverse=True)
    Lists Should Be Equal    ${prices}    ${sorted}

Adicionar Produto Ao Carrinho
    [Arguments]    ${nome_produto}
    ${btn_selector}=    Set Variable    xpath=//div[text()='${nome_produto}']/ancestor::div[@class='inventory_item']//button
    Click Element    ${btn_selector}
    Wait Until Element Contains    ${btn_selector}    Remove    timeout=${DEFAULT_TIMEOUT}

Remover Produto Do Inventário
    [Arguments]    ${nome_produto}
    ${btn_selector}=    Set Variable    xpath=//div[text()='${nome_produto}']/ancestor::div[@class='inventory_item']//button
    Click Element    ${btn_selector}
    Wait Until Element Contains    ${btn_selector}    Add to cart    timeout=${DEFAULT_TIMEOUT}

Verificar Contador Do Carrinho
    [Arguments]    ${valor_esperado}
    Wait Until Element Is Visible    ${CART_BADGE}    timeout=${DEFAULT_TIMEOUT}
    Element Should Contain    ${CART_BADGE}    ${valor_esperado}

Verificar Contador Do Carrinho Ausente
    Element Should Not Be Visible    ${CART_BADGE}

Clicar No Ícone Do Carrinho
    Click Element    ${CART_ICON}
    Wait Until Location Contains    cart    timeout=${DEFAULT_TIMEOUT}

Clicar No Nome Do Produto
    [Arguments]    ${nome_produto}
    Click Element    xpath=//div[contains(@class,'inventory_item_name') and normalize-space(text())='${nome_produto}']
    Wait Until Location Contains    inventory-item    timeout=${DEFAULT_TIMEOUT}

Clicar Na Imagem Do Produto
    [Arguments]    ${nome_produto}
    Click Element    xpath=//div[text()='${nome_produto}']/ancestor::div[@class='inventory_item']//img
    Wait Until Location Contains    inventory-item    timeout=${DEFAULT_TIMEOUT}

Abrir Menu Lateral
    Execute Javascript    document.getElementById('react-burger-menu-btn').click()
    Wait Until Keyword Succeeds    ${DEFAULT_TIMEOUT}    0.3s    Menu Deve Estar Aberto

Fechar Menu Lateral
    Click Element    ${BTN_CLOSE_MENU}
    Wait Until Keyword Succeeds    ${DEFAULT_TIMEOUT}    0.3s    Menu Deve Estar Fechado

Menu Deve Estar Aberto
    ${aria}=    Execute Javascript    return document.querySelector('.bm-menu-wrap').getAttribute('aria-hidden')
    Should Be Equal    ${aria}    false

Menu Deve Estar Fechado
    ${aria}=    Execute Javascript    return document.querySelector('.bm-menu-wrap').getAttribute('aria-hidden')
    Should Be Equal    ${aria}    true

Verificar Itens Do Menu
    Element Should Be Visible    ${LINK_ALL_ITEMS}
    Element Should Be Visible    ${LINK_ABOUT}
    Element Should Be Visible    ${LINK_LOGOUT}
    Element Should Be Visible    ${LINK_RESET}

Realizar Logout
    Abrir Menu Lateral
    Click Element    ${LINK_LOGOUT}
    Wait Until Element Is Visible    id=login-button    timeout=${DEFAULT_TIMEOUT}

Resetar Estado Da Aplicação
    # Remove todos os itens do carrinho clicando nos botões "Remove" visíveis
    ${btns}=    Get WebElements    xpath=//button[text()='Remove']
    FOR    ${btn}    IN    @{btns}
        Click Element    ${btn}
    END

Resetar Estado Via Menu
    # Usa o menu UI — mais lento; prefira Resetar Estado Da Aplicação em setups
    Abrir Menu Lateral
    Click Element    ${LINK_RESET}
    Fechar Menu Lateral
    Reload Page
    Verificar Página de Inventário Carregada
