*** Settings ***
Library     SeleniumLibrary
Library     Collections
Resource    ../variables/variables.robot
Resource    ./LoginPage.robot
Resource    ./InventoryPage.robot
Resource    ./CartPage.robot
Resource    ./CheckoutPage.robot

*** Keywords ***
Autenticar Como Usuário
    [Arguments]    ${usuario}    ${timeout}=${DEFAULT_TIMEOUT}
    Abrir Página de Login
    Preencher Username    ${usuario}
    Preencher Senha       ${VALID_PASSWORD}
    Clicar em Login
    Wait Until Element Is Visible    css=.inventory_list    timeout=${timeout}
    Title Should Be    Swag Labs

Setup Multi User Suite
    [Arguments]    ${usuario}    ${timeout}=${DEFAULT_TIMEOUT}
    Iniciar Sessão De Teste
    Autenticar Como Usuário    ${usuario}    ${timeout}

Limpar Estado Multi User
    [Arguments]    ${usuario}    ${timeout}=${DEFAULT_TIMEOUT}
    Go To    ${INVENTORY_URL}
    Wait Until Element Is Visible    css=.inventory_list    timeout=${timeout}
    Resetar Estado Da Aplicação

Limpar Estado Via Menu Reset
    [Documentation]    Usa Reset App State do menu — necessário quando Remove buttons estão quebrados
    [Arguments]    ${timeout}=${DEFAULT_TIMEOUT}
    Go To    ${INVENTORY_URL}
    Wait Until Element Is Visible    css=.inventory_list    timeout=${timeout}
    Resetar Estado Via Menu

Selecionar Ordenação Com Alerta
    [Documentation]    Seleciona ordenação e descarta qualquer alert disparado (error_user)
    [Arguments]    ${opcao}
    Selecionar Ordenação    ${opcao}
    ${alerta}=    Run Keyword And Return Status    Alert Should Be Present
    Run Keyword If    ${alerta}    Handle Alert    DISMISS

# ─── Verificações de imagem ───────────────────────────────────────────────────

Verificar Imagens São Distintas
    ${imgs}=    Get WebElements    css=.inventory_item_img img
    ${srcs}=    Create List
    FOR    ${img}    IN    @{imgs}
        ${src}=    Get Element Attribute    ${img}    src
        Append To List    ${srcs}    ${src}
    END
    ${unique}=    Evaluate    len(set(${srcs}))
    Should Be Equal As Integers    ${unique}    6
    ...    msg=Esperado 6 imagens distintas mas apenas ${unique} src(s) únicos encontrados

Verificar Imagens São Iguais
    [Documentation]    Confirma que o bug de imagens repetidas está presente (problem_user)
    ${imgs}=    Get WebElements    css=.inventory_item_img img
    ${srcs}=    Create List
    FOR    ${img}    IN    @{imgs}
        ${src}=    Get Element Attribute    ${img}    src
        Append To List    ${srcs}    ${src}
    END
    ${unique}=    Evaluate    len(set(${srcs}))
    Should Be True    ${unique} < 6
    ...    msg=Bug de imagens duplicadas não confirmado — foram encontradas ${unique} imagens distintas

# ─── Verificações de campos de formulário ─────────────────────────────────────

Verificar Campos De Checkout Preenchidos
    [Arguments]    ${primeiro_nome}    ${sobrenome}    ${cep}
    ${fn}=    Get Value    id=first-name
    ${ln}=    Get Value    id=last-name
    ${zp}=    Get Value    id=postal-code
    Should Be Equal    ${fn}    ${primeiro_nome}    msg=First Name não corresponde ao digitado
    Should Be Equal    ${ln}    ${sobrenome}        msg=Last Name não corresponde ao digitado
    Should Be Equal    ${zp}    ${cep}              msg=Postal Code não corresponde ao digitado

# ─── Verificações visuais básicas ─────────────────────────────────────────────

Verificar Grade De Produtos Renderizada
    ${items}=    Get WebElements    css=.inventory_item
    Length Should Be    ${items}    6
    FOR    ${item}    IN    @{items}
        Element Should Be Visible    ${item}
    END

Verificar Badge Visível No Ícone Do Carrinho
    Element Should Be Visible    css=.shopping_cart_badge

# ─── Ações utilitárias ────────────────────────────────────────────────────────

Adicionar Produto
    [Arguments]    ${produto}
    Adicionar Produto Ao Carrinho    ${produto}

Adicionar Dois Produtos
    [Arguments]    ${produto1}    ${produto2}
    Adicionar Produto Ao Carrinho    ${produto1}
    Adicionar Produto Ao Carrinho    ${produto2}

Adicionar Tres Produtos
    [Arguments]    ${produto1}    ${produto2}    ${produto3}
    Adicionar Produto Ao Carrinho    ${produto1}
    Adicionar Produto Ao Carrinho    ${produto2}
    Adicionar Produto Ao Carrinho    ${produto3}

Ir Para Carrinho E Verificar Qtd
    [Arguments]    ${qtd}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Verificar Quantidade De Itens No Carrinho    ${qtd}

Executar Checkout Completo
    [Arguments]    ${primeiro_nome}    ${sobrenome}    ${cep}
    Ir Para Checkout
    Verificar Página Checkout Step 1 Carregada
    Preencher Dados De Checkout    ${primeiro_nome}    ${sobrenome}    ${cep}
    Clicar Em Continuar
    Verificar Página De Overview Carregada
    Finalizar Compra
    Verificar Página De Confirmação Carregada
    Verificar Mensagem De Confirmação    Thank you for your order!

Fazer Logout Via Menu
    Realizar Logout
    Element Should Be Visible    id=login-button
