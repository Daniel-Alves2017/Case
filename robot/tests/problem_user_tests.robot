*** Settings ***
Documentation       Suite de testes para problem_user — SauceDemo
...                 Valida comportamento correto E documenta bugs conhecidos.
...                 Testes marcados com @bug_conhecido devem FALHAR enquanto o bug existir.

Library             SeleniumLibrary
Library             Collections
Resource            ../resources/keywords/common_keywords.robot
Resource            ../resources/pages/LoginPage.robot
Resource            ../resources/pages/InventoryPage.robot
Resource            ../resources/pages/CartPage.robot
Resource            ../resources/pages/CheckoutPage.robot
Resource            ../resources/pages/MultiUserPage.robot

Suite Setup         Setup Multi User Suite    ${PROBLEM_USER}
Suite Teardown      Encerrar Sessão De Teste
Test Setup          Limpar Estado Via Menu Reset
Test Teardown       Tirar Screenshot De Falha Se Falhou

*** Test Cases ***

# ─── INVENTÁRIO ──────────────────────────────────────────────────────────────

P-001 Inventário Exibe 6 Produtos Com Problem User
    [Documentation]    Garante que os 6 produtos são renderizados
    [Tags]             smoke    regressao    problem_user    inventario
    Verificar Quantidade de Produtos    6
    Verificar Grade De Produtos Renderizada

P-002 [BUG] Imagens Dos Produtos São Todas Idênticas
    [Documentation]    Documenta o bug: todas as imagens mostram o mesmo produto.
    ...                Este teste FALHA quando o bug está presente (comportamento esperado correto).
    [Tags]             regressao    problem_user    bug_conhecido    inventario
    Run Keyword And Continue On Failure    Verificar Imagens São Distintas
    Capture Page Screenshot    EMBED

P-003 Ordenação A Para Z Com Problem User
    [Documentation]    Ordenação A→Z deve funcionar normalmente
    [Tags]             regressao    problem_user    inventario    ordenacao
    Selecionar Ordenação    Name (A to Z)
    Verificar Ordenação Alfabética Crescente

P-004 [BUG] Ordenação Z Para A Não Funciona Com Problem User
    [Documentation]    Documenta o bug: Z→A não reordena os produtos.
    ...                Este teste FALHA quando o bug está presente.
    [Tags]             regressao    problem_user    bug_conhecido    inventario    ordenacao
    Selecionar Ordenação    Name (Z to A)
    Run Keyword And Continue On Failure    Verificar Ordenação Alfabética Decrescente
    Capture Page Screenshot    EMBED

P-005 [BUG] Ordenação Por Preço Crescente Com Problem User
    [Documentation]    Documenta o bug: sort por preço crescente retorna ordem incorreta.
    ...                Este teste FALHA quando o bug está presente.
    [Tags]             regressao    problem_user    bug_conhecido    inventario    ordenacao
    Selecionar Ordenação    Price (low to high)
    Run Keyword And Continue On Failure    Verificar Ordenação Por Preço Crescente
    Capture Page Screenshot    EMBED

P-006 [BUG] Ordenação Por Preço Decrescente Com Problem User
    [Documentation]    Documenta o bug: sort por preço decrescente retorna ordem incorreta.
    ...                Este teste FALHA quando o bug está presente.
    [Tags]             regressao    problem_user    bug_conhecido    inventario    ordenacao
    Selecionar Ordenação    Price (high to low)
    Run Keyword And Continue On Failure    Verificar Ordenação Por Preço Decrescente
    Capture Page Screenshot    EMBED

P-007 Adicionar Produto Ao Carrinho Com Problem User
    [Tags]             smoke    regressao    problem_user    inventario    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Verificar Contador Do Carrinho    1
    Element Should Contain
    ...    xpath=//div[contains(@class,'inventory_item_name') and normalize-space(text())='${PRODUCT_BACKPACK}']/ancestor::div[@class='inventory_item']//button
    ...    Remove

P-008 [BUG] Remover Produto Do Inventário Não Funciona Com Problem User
    [Documentation]    Documenta o bug: botão Remove no inventário não remove o item.
    ...                Este teste FALHA quando o bug está presente.
    [Tags]             regressao    problem_user    bug_conhecido    inventario    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Run Keyword And Continue On Failure    Remover Produto Do Inventário    ${PRODUCT_BACKPACK}
    Run Keyword And Continue On Failure    Verificar Contador Do Carrinho Ausente
    Capture Page Screenshot    EMBED

P-009 [BUG] Clique No Nome Do Produto Redireciona Para Produto Errado
    [Documentation]    Documenta o bug: nome clicável vai para produto incorreto.
    ...                Este teste FALHA quando o bug está presente.
    [Tags]             regressao    problem_user    bug_conhecido    inventario    navegacao
    Clicar No Nome Do Produto    ${PRODUCT_BACKPACK}
    Run Keyword And Continue On Failure
    ...    Element Should Contain    css=.inventory_details_name    ${PRODUCT_BACKPACK}
    Capture Page Screenshot    EMBED
    Go To    ${INVENTORY_URL}
    Wait Until Element Is Visible    css=.inventory_list    timeout=${DEFAULT_TIMEOUT}

P-010 Clicar Na Imagem Redireciona Para Detalhe Com Problem User
    [Tags]             regressao    problem_user    inventario    navegacao
    Clicar Na Imagem Do Produto    ${PRODUCT_BACKPACK}
    Wait Until Location Contains    inventory-item    timeout=${DEFAULT_TIMEOUT}
    Go To    ${INVENTORY_URL}
    Wait Until Element Is Visible    css=.inventory_list

P-011 Navegar Para Carrinho Via Ícone Com Problem User
    [Tags]             regressao    problem_user    inventario    navegacao
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Go To    ${INVENTORY_URL}
    Wait Until Element Is Visible    css=.inventory_list

P-012 Menu Lateral Abre E Fecha Com Problem User
    [Tags]             regressao    problem_user    inventario    menu
    Abrir Menu Lateral
    Verificar Itens Do Menu
    Fechar Menu Lateral

# ─── CARRINHO ────────────────────────────────────────────────────────────────

P-013 Visualizar Itens No Carrinho Com Problem User
    [Tags]             regressao    problem_user    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Adicionar Produto Ao Carrinho    ${PRODUCT_BIKE_LIGHT}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Verificar Quantidade De Itens No Carrinho    2
    Verificar Produto No Carrinho    ${PRODUCT_BACKPACK}
    Verificar Produto No Carrinho    ${PRODUCT_BIKE_LIGHT}

P-014 Remover Item Do Carrinho Com Problem User
    [Tags]             regressao    problem_user    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Remover Item Do Carrinho    ${PRODUCT_BACKPACK}
    Verificar Carrinho Vazio

P-015 Continuar Comprando A Partir Do Carrinho Com Problem User
    [Tags]             regressao    problem_user    carrinho
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Continuar Comprando
    Verificar Página de Inventário Carregada
    Verificar Contador Do Carrinho    1

# ─── CHECKOUT ────────────────────────────────────────────────────────────────

P-016 [BUG] Checkout Falha Em Step 1 Com Problem User
    [Documentation]    Documenta o bug: formulário de checkout não aceita input corretamente.
    ...                Após preencher os campos e clicar Continue, a página não avança para Step 2.
    [Tags]             regressao    problem_user    bug_conhecido    checkout
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Run Keyword And Continue On Failure    Executar Checkout Completo    ${FIRST_NAME}    ${LAST_NAME}    ${ZIP_CODE}
    Capture Page Screenshot    EMBED

P-017 Validação De Campos Obrigatórios No Checkout Com Problem User
    [Tags]             regressao    problem_user    checkout    validacao
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Ir Para Checkout
    Clicar Em Continuar
    Verificar Mensagem De Erro No Checkout    is required

P-018 Cancelar Checkout Step 1 Com Problem User
    [Tags]             regressao    problem_user    checkout
    Adicionar Produto Ao Carrinho    ${PRODUCT_BACKPACK}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada
    Ir Para Checkout
    Clicar Em Cancelar Checkout
    Verificar Produto No Carrinho    ${PRODUCT_BACKPACK}

P-019 Logout Com Problem User
    [Tags]             regressao    problem_user    login
    Fazer Logout Via Menu

*** Keywords ***
Tirar Screenshot De Falha Se Falhou
    Run Keyword If Test Failed    Capture Page Screenshot    EMBED
