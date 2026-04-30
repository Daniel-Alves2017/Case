*** Settings ***
Documentation       Suite de testes para performance_glitch_user — SauceDemo
...                 Todos os fluxos devem funcionar; timeouts estendidos para compensar lentidão intencional.

Library             SeleniumLibrary
Library             Collections
Resource            ../resources/keywords/common_keywords.robot
Resource            ../resources/pages/LoginPage.robot
Resource            ../resources/pages/InventoryPage.robot
Resource            ../resources/pages/CartPage.robot
Resource            ../resources/pages/CheckoutPage.robot
Resource            ../resources/pages/MultiUserPage.robot

Suite Setup         Setup Multi User Suite    ${GLITCH_USER}    ${LONG_TIMEOUT}
Suite Teardown      Encerrar Sessão De Teste
Test Setup          Limpar Estado Multi User    ${GLITCH_USER}    ${LONG_TIMEOUT}
Test Teardown       Run Keyword If Test Failed    Capture Page Screenshot    EMBED

*** Test Cases ***

# ─── INVENTÁRIO ──────────────────────────────────────────────────────────────

G-001 Inventário Carrega Completamente Com Glitch User
    [Tags]             smoke    regressao    glitch_user    inventario
    Verificar Quantidade de Produtos    6
    Verificar Grade De Produtos Renderizada
    Verificar Imagens São Distintas

G-002 Ordenação A Para Z Com Glitch User
    [Tags]             regressao    glitch_user    inventario    ordenacao
    Selecionar Ordenação    Name (A to Z)
    Verificar Ordenação Alfabética Crescente

G-003 Ordenação Z Para A Com Glitch User
    [Tags]             regressao    glitch_user    inventario    ordenacao
    Selecionar Ordenação    Name (Z to A)
    Verificar Ordenação Alfabética Decrescente

G-004 Ordenação Por Preço Crescente Com Glitch User
    [Tags]             regressao    glitch_user    inventario    ordenacao
    Selecionar Ordenação    Price (low to high)
    Verificar Ordenação Por Preço Crescente

G-005 Ordenação Por Preço Decrescente Com Glitch User
    [Tags]             regressao    glitch_user    inventario    ordenacao
    Selecionar Ordenação    Price (high to low)
    Verificar Ordenação Por Preço Decrescente

G-006 Adicionar Produto Ao Carrinho Com Glitch User
    [Tags]             smoke    regressao    glitch_user    inventario    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Verificar Contador Do Carrinho    1
    Element Should Contain
    ...    xpath=//div[contains(@class,'inventory_item_name') and normalize-space(text())='${PRODUCT_BACKPACK}']/ancestor::div[@class='inventory_item']//button
    ...    Remove

G-007 Remover Produto Do Inventário Com Glitch User
    [Tags]             regressao    glitch_user    inventario    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Remover Produto Do Inventário    ${PRODUCT_BACKPACK}
    Verificar Contador Do Carrinho Ausente

G-008 Adicionar Múltiplos Produtos Com Glitch User
    [Tags]             regressao    glitch_user    inventario    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Adicionar Produto Ao Carrinho    ${PRODUCT_BIKE_LIGHT}
    Adicionar Produto Ao Carrinho    ${PRODUCT_BOLT_TSHIRT}
    Verificar Contador Do Carrinho    3

G-009 Navegar Para Detalhe Pelo Nome Com Glitch User
    [Tags]             regressao    glitch_user    inventario    navegacao
    Clicar No Nome Do Produto    ${PRODUCT_BACKPACK}
    Element Should Contain    css=.inventory_details_name    ${PRODUCT_BACKPACK}
    Go To    ${INVENTORY_URL}
    Wait Until Element Is Visible    css=.inventory_list    timeout=${LONG_TIMEOUT}

G-010 Navegar Para Detalhe Pela Imagem Com Glitch User
    [Tags]             regressao    glitch_user    inventario    navegacao
    Clicar Na Imagem Do Produto    ${PRODUCT_BACKPACK}
    Wait Until Location Contains    inventory-item    timeout=${LONG_TIMEOUT}
    Go To    ${INVENTORY_URL}
    Wait Until Element Is Visible    css=.inventory_list    timeout=${LONG_TIMEOUT}

G-011 Menu Lateral Funciona Com Glitch User
    [Tags]             regressao    glitch_user    inventario    menu
    Abrir Menu Lateral
    Verificar Itens Do Menu
    Fechar Menu Lateral

# ─── CARRINHO ────────────────────────────────────────────────────────────────

G-012 Visualizar Carrinho Com Glitch User
    [Tags]             regressao    glitch_user    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Adicionar Produto Ao Carrinho    ${PRODUCT_BIKE_LIGHT}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Verificar Quantidade De Itens No Carrinho    2
    Verificar Produto No Carrinho    ${PRODUCT_BACKPACK}
    Verificar Produto No Carrinho    ${PRODUCT_BIKE_LIGHT}

G-013 Remover Item Do Carrinho Com Glitch User
    [Tags]             regressao    glitch_user    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Remover Item Do Carrinho    ${PRODUCT_BACKPACK}
    Verificar Carrinho Vazio

G-014 Continuar Comprando A Partir Do Carrinho Com Glitch User
    [Tags]             regressao    glitch_user    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Continuar Comprando
    Verificar Página de Inventário Carregada
    Verificar Contador Do Carrinho    1

# ─── CHECKOUT ────────────────────────────────────────────────────────────────

G-015 Fluxo Completo De Checkout Com Glitch User
    [Tags]             smoke    regressao    glitch_user    checkout
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Executar Checkout Completo    ${FIRST_NAME}    ${LAST_NAME}    ${ZIP_CODE}

G-016 Validação De Campos Obrigatórios No Checkout Com Glitch User
    [Tags]             regressao    glitch_user    checkout    validacao
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Ir Para Checkout
    Clicar Em Continuar
    Verificar Mensagem De Erro No Checkout    is required

G-017 Cancelar Checkout Com Glitch User
    [Tags]             regressao    glitch_user    checkout
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Ir Para Checkout
    Clicar Em Cancelar Checkout
    Verificar Produto No Carrinho    ${PRODUCT_BACKPACK}

G-018 Logout Com Glitch User
    [Tags]             regressao    glitch_user    login
    Fazer Logout Via Menu
