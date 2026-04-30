*** Settings ***
Documentation       Suite de testes para visual_user — SauceDemo
...                 Valida comportamento funcional. Bugs são predominantemente visuais/layout.
...                 Testes marcados com @bug_visual capturam screenshot para análise manual.

Library             SeleniumLibrary
Library             Collections
Resource            ../resources/keywords/common_keywords.robot
Resource            ../resources/pages/LoginPage.robot
Resource            ../resources/pages/InventoryPage.robot
Resource            ../resources/pages/CartPage.robot
Resource            ../resources/pages/CheckoutPage.robot
Resource            ../resources/pages/MultiUserPage.robot

Suite Setup         Setup Multi User Suite    ${VISUAL_USER}
Suite Teardown      Encerrar Sessão De Teste
Test Setup          Limpar Estado Multi User    ${VISUAL_USER}
Test Teardown       Run Keyword If Test Failed    Capture Page Screenshot    EMBED

*** Test Cases ***

# ─── INVENTÁRIO ──────────────────────────────────────────────────────────────

V-001 Inventário Exibe 6 Produtos Com Visual User
    [Tags]             smoke    regressao    visual_user    inventario
    Verificar Quantidade de Produtos    6
    Verificar Grade De Produtos Renderizada

V-002 [BUG VISUAL] Layout Dos Cards De Produto Com Visual User
    [Documentation]    Captura screenshot para análise visual manual.
    ...                Bugs de layout não são verificáveis automaticamente sem ferramenta de snapshot.
    [Tags]             regressao    visual_user    bug_visual    inventario
    Verificar Quantidade de Produtos    6
    Capture Page Screenshot    EMBED

V-003 Ordenação A Para Z Com Visual User
    [Tags]             regressao    visual_user    inventario    ordenacao
    Selecionar Ordenação    Name (A to Z)
    Verificar Ordenação Alfabética Crescente

V-004 Ordenação Z Para A Com Visual User
    [Tags]             regressao    visual_user    inventario    ordenacao
    Selecionar Ordenação    Name (Z to A)
    Verificar Ordenação Alfabética Decrescente

V-005 [BUG VISUAL] Ordenação Por Preço Crescente Com Visual User
    [Documentation]    Documenta o bug: visual_user exibe preços corrompidos (ex: $36.12, $93.56).
    ...                Sort por preço pode retornar ordem incorreta devido a preços alterados.
    [Tags]             regressao    visual_user    bug_visual    inventario    ordenacao
    Selecionar Ordenação    Price (low to high)
    Run Keyword And Continue On Failure    Verificar Ordenação Por Preço Crescente
    Capture Page Screenshot    EMBED

V-006 [BUG VISUAL] Ordenação Por Preço Decrescente Com Visual User
    [Documentation]    Documenta o bug: visual_user exibe preços corrompidos (ex: $36.12, $93.56).
    ...                Sort por preço decrescente também retorna ordem incorreta.
    [Tags]             regressao    visual_user    bug_visual    inventario    ordenacao
    Selecionar Ordenação    Price (high to low)
    Run Keyword And Continue On Failure    Verificar Ordenação Por Preço Decrescente
    Capture Page Screenshot    EMBED

V-007 Adicionar Produto Ao Carrinho Com Visual User
    [Tags]             smoke    regressao    visual_user    inventario    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Verificar Contador Do Carrinho    1
    Element Should Contain
    ...    xpath=//div[contains(@class,'inventory_item_name') and normalize-space(text())='${PRODUCT_BACKPACK}']/ancestor::div[@class='inventory_item']//button
    ...    Remove

V-008 Remover Produto Do Inventário Com Visual User
    [Tags]             regressao    visual_user    inventario    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Remover Produto Do Inventário    ${PRODUCT_BACKPACK}
    Verificar Contador Do Carrinho Ausente

V-009 Adicionar Múltiplos Produtos Com Visual User
    [Tags]             regressao    visual_user    inventario    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Adicionar Produto Ao Carrinho    ${PRODUCT_BIKE_LIGHT}
    Verificar Contador Do Carrinho    2

V-010 Navegar Para Detalhe Pelo Nome Com Visual User
    [Tags]             regressao    visual_user    inventario    navegacao
    Clicar No Nome Do Produto    ${PRODUCT_BACKPACK}
    Element Should Contain    css=.inventory_details_name    ${PRODUCT_BACKPACK}
    Go To    ${INVENTORY_URL}
    Wait Until Element Is Visible    css=.inventory_list

V-011 Navegar Para Detalhe Pela Imagem Com Visual User
    [Tags]             regressao    visual_user    inventario    navegacao
    Clicar Na Imagem Do Produto    ${PRODUCT_BACKPACK}
    Wait Until Location Contains    inventory-item    timeout=${DEFAULT_TIMEOUT}
    Go To    ${INVENTORY_URL}
    Wait Until Element Is Visible    css=.inventory_list

V-012 Menu Lateral Funciona Com Visual User
    [Tags]             regressao    visual_user    inventario    menu
    Abrir Menu Lateral
    Verificar Itens Do Menu
    Fechar Menu Lateral

V-013 [BUG VISUAL] Badge Do Carrinho Posicionado Corretamente Com Visual User
    [Documentation]    Captura screenshot do badge para análise de posicionamento visual.
    [Tags]             regressao    visual_user    bug_visual    inventario    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Verificar Contador Do Carrinho    1
    Capture Page Screenshot    EMBED

# ─── CARRINHO ────────────────────────────────────────────────────────────────

V-014 Visualizar Carrinho Com Visual User
    [Tags]             regressao    visual_user    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Adicionar Produto Ao Carrinho    ${PRODUCT_BIKE_LIGHT}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Verificar Quantidade De Itens No Carrinho    2
    Capture Page Screenshot    EMBED

V-015 Remover Item Do Carrinho Com Visual User
    [Tags]             regressao    visual_user    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Remover Item Do Carrinho    ${PRODUCT_BACKPACK}
    Verificar Carrinho Vazio

V-016 Continuar Comprando Com Visual User
    [Tags]             regressao    visual_user    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Continuar Comprando
    Verificar Página de Inventário Carregada
    Verificar Contador Do Carrinho    1

# ─── CHECKOUT ────────────────────────────────────────────────────────────────

V-017 Fluxo Completo De Checkout Com Visual User
    [Tags]             smoke    regressao    visual_user    checkout
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Executar Checkout Completo    ${FIRST_NAME}    ${LAST_NAME}    ${ZIP_CODE}

V-018 Validação De Campos Obrigatórios No Checkout Com Visual User
    [Tags]             regressao    visual_user    checkout    validacao
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Ir Para Checkout
    Clicar Em Continuar
    Verificar Mensagem De Erro No Checkout    is required

V-019 Cancelar Checkout Com Visual User
    [Tags]             regressao    visual_user    checkout
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Ir Para Checkout
    Clicar Em Cancelar Checkout
    Verificar Produto No Carrinho    ${PRODUCT_BACKPACK}

V-020 Cancelar Overview Com Visual User
    [Tags]             regressao    visual_user    checkout
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Ir Para Checkout
    Preencher Dados De Checkout    ${FIRST_NAME}    ${LAST_NAME}    ${ZIP_CODE}
    Clicar Em Continuar
    Verificar Página De Overview Carregada
    Cancelar Overview E Voltar Ao Inventário
    Verificar Página de Inventário Carregada

V-021 Logout Com Visual User
    [Tags]             regressao    visual_user    login
    Fazer Logout Via Menu
