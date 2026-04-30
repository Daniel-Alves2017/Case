*** Settings ***
Documentation       Suite de testes para error_user — SauceDemo
...                 Valida comportamento e documenta erros/bugs específicos deste perfil.

Library             SeleniumLibrary
Library             Collections
Resource            ../resources/keywords/common_keywords.robot
Resource            ../resources/pages/LoginPage.robot
Resource            ../resources/pages/InventoryPage.robot
Resource            ../resources/pages/CartPage.robot
Resource            ../resources/pages/CheckoutPage.robot
Resource            ../resources/pages/MultiUserPage.robot

Suite Setup         Setup Multi User Suite    ${ERROR_USER}
Suite Teardown      Encerrar Sessão De Teste
Test Setup          Limpar Estado Via Menu Reset
Test Teardown       Run Keyword If Test Failed    Capture Page Screenshot    EMBED

*** Test Cases ***

# ─── INVENTÁRIO ──────────────────────────────────────────────────────────────

E-001 Inventário Carrega Com Error User
    [Tags]             smoke    regressao    error_user    inventario
    Verificar Quantidade de Produtos    6
    Verificar Grade De Produtos Renderizada

E-002 Ordenação A Para Z Com Error User
    [Tags]             regressao    error_user    inventario    ordenacao
    Selecionar Ordenação    Name (A to Z)
    Verificar Ordenação Alfabética Crescente

E-003 [BUG] Ordenação Z Para A Com Error User
    [Documentation]    Ordenação Z→A pode não funcionar com error_user.
    ...                Falha documenta o bug se presente.
    [Tags]             regressao    error_user    bug_conhecido    inventario    ordenacao
    Selecionar Ordenação    Name (Z to A)
    Run Keyword And Continue On Failure    Verificar Ordenação Alfabética Decrescente
    Capture Page Screenshot    EMBED

E-004 [BUG] Ordenação Por Preço Crescente Com Error User
    [Documentation]    Sort por preço dispara alert "Sorting is broken!" com error_user.
    ...                Descarta o alert e documenta o bug.
    [Tags]             regressao    error_user    bug_conhecido    inventario    ordenacao
    Selecionar Ordenação Com Alerta    Price (low to high)
    Run Keyword And Continue On Failure    Verificar Ordenação Por Preço Crescente
    Capture Page Screenshot    EMBED

E-005 [BUG] Ordenação Por Preço Decrescente Com Error User
    [Documentation]    Sort por preço dispara alert "Sorting is broken!" com error_user.
    ...                Descarta o alert e documenta o bug.
    [Tags]             regressao    error_user    bug_conhecido    inventario    ordenacao
    Selecionar Ordenação Com Alerta    Price (high to low)
    Run Keyword And Continue On Failure    Verificar Ordenação Por Preço Decrescente
    Capture Page Screenshot    EMBED

E-006 Adicionar Produto Ao Carrinho Com Error User
    [Tags]             smoke    regressao    error_user    inventario    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Verificar Contador Do Carrinho    1

E-007 [BUG] Remover Produto Do Inventário Com Error User
    [Documentation]    O botão Remove pode não funcionar com error_user.
    ...                Falha documenta o bug se presente.
    [Tags]             regressao    error_user    bug_conhecido    inventario    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Run Keyword And Continue On Failure    Remover Produto Do Inventário    ${PRODUCT_BACKPACK}
    Run Keyword And Continue On Failure    Verificar Contador Do Carrinho Ausente
    Capture Page Screenshot    EMBED

E-008 Adicionar Múltiplos Produtos Com Error User
    [Tags]             regressao    error_user    inventario    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Adicionar Produto Ao Carrinho    ${PRODUCT_BIKE_LIGHT}
    Verificar Contador Do Carrinho    2

E-009 Navegar Para Detalhe Pelo Nome Com Error User
    [Tags]             regressao    error_user    inventario    navegacao
    Clicar No Nome Do Produto    ${PRODUCT_BACKPACK}
    Element Should Contain    css=.inventory_details_name    ${PRODUCT_BACKPACK}
    Go To    ${INVENTORY_URL}
    Wait Until Element Is Visible    css=.inventory_list

E-010 Menu Lateral Funciona Com Error User
    [Tags]             regressao    error_user    inventario    menu
    Abrir Menu Lateral
    Verificar Itens Do Menu
    Fechar Menu Lateral

# ─── CARRINHO ────────────────────────────────────────────────────────────────

E-011 Visualizar Carrinho Com Error User
    [Tags]             regressao    error_user    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Verificar Quantidade De Itens No Carrinho    1
    Verificar Produto No Carrinho    ${PRODUCT_BACKPACK}

E-012 Remover Item Do Carrinho Com Error User
    [Tags]             regressao    error_user    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Remover Item Do Carrinho    ${PRODUCT_BACKPACK}
    Verificar Carrinho Vazio

E-013 Continuar Comprando Com Error User
    [Tags]             regressao    error_user    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Continuar Comprando
    Verificar Página de Inventário Carregada

# ─── CHECKOUT ────────────────────────────────────────────────────────────────

E-014 [BUG] Campo Last Name Pode Não Registrar Input No Checkout Com Error User
    [Documentation]    O campo Last Name pode não aceitar o valor digitado com error_user.
    ...                Falha documenta o bug se presente.
    [Tags]             regressao    error_user    bug_conhecido    checkout
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Ir Para Checkout
    Preencher Dados De Checkout    ${FIRST_NAME}    ${LAST_NAME}    ${ZIP_CODE}
    Run Keyword And Continue On Failure
    ...    Verificar Campos De Checkout Preenchidos    ${FIRST_NAME}    ${LAST_NAME}    ${ZIP_CODE}
    Capture Page Screenshot    EMBED

E-015 [BUG] Checkout Falha Por Campo Last Name Não Registrado Com Error User
    [Documentation]    O campo Last Name não registra input (E-014), impedindo a finalização do checkout.
    ...                Comportamento observado: checkout-complete não é alcançado.
    [Tags]             regressao    error_user    bug_conhecido    checkout
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Run Keyword And Continue On Failure    Executar Checkout Completo    ${FIRST_NAME}    ${LAST_NAME}    ${ZIP_CODE}
    Capture Page Screenshot    EMBED

E-016 Validação De Campos Obrigatórios No Checkout Com Error User
    [Tags]             regressao    error_user    checkout    validacao
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Ir Para Checkout
    Clicar Em Continuar
    Verificar Mensagem De Erro No Checkout    is required

E-017 Cancelar Checkout Com Error User
    [Tags]             regressao    error_user    checkout
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Ir Para Checkout
    Clicar Em Cancelar Checkout
    Verificar Produto No Carrinho    ${PRODUCT_BACKPACK}

E-018 Logout Com Error User
    [Tags]             regressao    error_user    login
    Fazer Logout Via Menu
