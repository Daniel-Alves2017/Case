*** Settings ***
Documentation       Suite de testes da página de Inventário — SauceDemo
...                 Nível: E2E | Pirâmide: Topo
...                 BDD: Given/When/Then via keywords Robot Framework

Library             SeleniumLibrary
Library             Collections
Resource            ../resources/keywords/common_keywords.robot
Resource            ../resources/pages/LoginPage.robot
Resource            ../resources/pages/InventoryPage.robot
Resource            ../resources/pages/CartPage.robot

Suite Setup         Setup Login E Inventário
Suite Teardown      Encerrar Sessão De Teste
Test Setup          Navegar Para Inventário E Resetar Estado
Test Teardown       Run Keyword If Test Failed    Tirar Screenshot De Falha

*** Test Cases ***

# CT-008
CT-008 Exibição De Todos Os Produtos No Inventário
    [Documentation]    6 produtos devem ser exibidos com todos os atributos
    [Tags]             smoke    regressao    E2E    inventario
    Given o usuário está na página de inventário
    Then a página deve exibir exatamente 6 produtos
    And cada produto deve conter nome, descrição, preço, imagem e botão Add to cart

# CT-009
CT-009 Ordenação De Produtos A Para Z
    [Documentation]    Produtos ordenados alfabeticamente crescente
    [Tags]             regressao    E2E    inventario    ordenacao
    Given o usuário está na página de inventário
    When o usuário seleciona a ordenação "Name (A to Z)"
    Then os produtos devem estar em ordem alfabética crescente

# CT-010
CT-010 Ordenação De Produtos Z Para A
    [Documentation]    Produtos ordenados alfabeticamente decrescente
    [Tags]             regressao    E2E    inventario    ordenacao
    Given o usuário está na página de inventário
    When o usuário seleciona a ordenação "Name (Z to A)"
    Then os produtos devem estar em ordem alfabética decrescente

# CT-011
CT-011 Ordenação Por Preço Crescente
    [Documentation]    Produtos ordenados do menor para o maior preço
    [Tags]             regressao    E2E    inventario    ordenacao
    Given o usuário está na página de inventário
    When o usuário seleciona a ordenação "Price (low to high)"
    Then os produtos devem estar ordenados do menor para o maior preço

# CT-012
CT-012 Ordenação Por Preço Decrescente
    [Documentation]    Produtos ordenados do maior para o menor preço
    [Tags]             regressao    E2E    inventario    ordenacao
    Given o usuário está na página de inventário
    When o usuário seleciona a ordenação "Price (high to low)"
    Then os produtos devem estar ordenados do maior para o menor preço

# CT-013
CT-013 Adicionar Um Produto Ao Carrinho
    [Documentation]    Badge do carrinho deve incrementar e botão mudar para Remove
    [Tags]             smoke    regressao    E2E    inventario    carrinho
    Given o usuário está na página de inventário
    When o usuário adiciona o produto "${PRODUCT_BACKPACK}" ao carrinho
    Then o contador do carrinho deve exibir "1"
    And o botão do produto "${PRODUCT_BACKPACK}" deve exibir "Remove"

# CT-014
CT-014 Remover Produto Diretamente Do Inventário
    [Documentation]    Remoção do carrinho via botão Remove no inventário
    [Tags]             regressao    E2E    inventario    carrinho
    Given o usuário adicionou o produto "${PRODUCT_BACKPACK}" ao carrinho
    When o usuário remove o produto "${PRODUCT_BACKPACK}" pelo inventário
    Then o contador do carrinho não deve estar visível
    And o botão do produto "${PRODUCT_BACKPACK}" deve exibir "Add to cart"

# CT-015
CT-015 Adicionar Múltiplos Produtos Ao Carrinho
    [Documentation]    Contador deve acumular conforme itens são adicionados
    [Tags]             regressao    E2E    inventario    carrinho
    Given o usuário está na página de inventário
    When o usuário adiciona o produto "${PRODUCT_BACKPACK}" ao carrinho
    And o usuário adiciona o produto "${PRODUCT_BIKE_LIGHT}" ao carrinho
    And o usuário adiciona o produto "${PRODUCT_BOLT_TSHIRT}" ao carrinho
    Then o contador do carrinho deve exibir "3"

# CT-016
CT-016 Navegar Para Detalhe Do Produto Pelo Nome
    [Documentation]    Clique no nome do produto deve redirecionar para detalhe
    [Tags]             regressao    E2E    inventario    navegacao
    Given o usuário está na página de inventário
    When o usuário clica no nome do produto "${PRODUCT_BACKPACK}"
    Then o usuário deve estar na página de detalhe do produto "${PRODUCT_BACKPACK}"

# CT-017
CT-017 Navegar Para Detalhe Do Produto Pela Imagem
    [Documentation]    Clique na imagem do produto deve redirecionar para detalhe
    [Tags]             regressao    E2E    inventario    navegacao
    Given o usuário está na página de inventário
    When o usuário clica na imagem do produto "${PRODUCT_BACKPACK}"
    Then o usuário deve estar na página de detalhe do produto "${PRODUCT_BACKPACK}"

# CT-018
CT-018 Navegar Para Carrinho Via Ícone
    [Documentation]    Clique no ícone do carrinho deve redirecionar
    [Tags]             regressao    E2E    inventario    navegacao
    Given o usuário está na página de inventário
    When o usuário clica no ícone do carrinho
    Then o usuário deve estar na página do carrinho

# CT-019
CT-019 Abrir E Fechar Menu Lateral
    [Documentation]    Menu hamburger deve abrir com todas as opções e fechar
    [Tags]             regressao    E2E    inventario    menu
    Given o usuário está na página de inventário
    When o usuário abre o menu lateral
    Then as opções do menu devem estar visíveis
    When o usuário fecha o menu lateral
    Then o menu deve estar fechado

# CT-020
CT-020 Resetar Estado Da Aplicação
    [Documentation]    Reset App State deve limpar o carrinho
    [Tags]             regressao    E2E    inventario    menu
    Given o usuário adicionou o produto "${PRODUCT_BACKPACK}" ao carrinho
    When o usuário reseta o estado da aplicação pelo menu
    Then o contador do carrinho não deve estar visível
    And o botão do produto "${PRODUCT_BACKPACK}" deve exibir "Add to cart"

*** Keywords ***
Navegar Para Inventário E Resetar Estado
    Go To    ${INVENTORY_URL}
    Verificar Página de Inventário Carregada
    Resetar Estado Da Aplicação

o usuário está na página de inventário
    Verificar Página de Inventário Carregada

a página deve exibir exatamente ${n} produtos
    Verificar Quantidade de Produtos    ${n}

cada produto deve conter nome, descrição, preço, imagem e botão Add to cart
    ${items}=    Get WebElements    css=.inventory_item
    FOR    ${item}    IN    @{items}
        Element Should Be Visible    ${item}
    END
    ${names}=       Get WebElements    css=.inventory_item_name
    ${descs}=       Get WebElements    css=.inventory_item_desc
    ${prices}=      Get WebElements    css=.inventory_item_price
    ${images}=      Get WebElements    css=.inventory_item_img img
    ${buttons}=     Get WebElements    css=.btn_inventory
    Length Should Be    ${names}      6
    Length Should Be    ${descs}      6
    Length Should Be    ${prices}     6
    Length Should Be    ${images}     6
    Length Should Be    ${buttons}    6

o usuário seleciona a ordenação "${opcao}"
    Selecionar Ordenação    ${opcao}

os produtos devem estar em ordem alfabética crescente
    Verificar Ordenação Alfabética Crescente

os produtos devem estar em ordem alfabética decrescente
    Verificar Ordenação Alfabética Decrescente

os produtos devem estar ordenados do menor para o maior preço
    Verificar Ordenação Por Preço Crescente

os produtos devem estar ordenados do maior para o menor preço
    Verificar Ordenação Por Preço Decrescente

o usuário adiciona o produto "${produto}" ao carrinho
    Adicionar Produto Ao Carrinho    ${produto}

o usuário adicionou o produto "${produto}" ao carrinho
    Adicionar Produto Ao Carrinho    ${produto}

o usuário remove o produto "${produto}" pelo inventário
    Remover Produto Do Inventário    ${produto}

o contador do carrinho deve exibir "${valor}"
    Verificar Contador Do Carrinho    ${valor}

o contador do carrinho não deve estar visível
    Verificar Contador Do Carrinho Ausente

o botão do produto "${produto}" deve exibir "${texto}"
    Element Should Contain
    ...    xpath=//div[text()='${produto}']/ancestor::div[@class='inventory_item']//button
    ...    ${texto}

o usuário clica no nome do produto "${produto}"
    Clicar No Nome Do Produto    ${produto}

o usuário clica na imagem do produto "${produto}"
    Clicar Na Imagem Do Produto    ${produto}

o usuário deve estar na página de detalhe do produto "${produto}"
    Wait Until Location Contains    inventory-item    timeout=${DEFAULT_TIMEOUT}
    Element Should Contain    css=.inventory_details_name    ${produto}

o usuário clica no ícone do carrinho
    Clicar No Ícone Do Carrinho

o usuário deve estar na página do carrinho
    Verificar Página Do Carrinho Carregada

o usuário abre o menu lateral
    Abrir Menu Lateral

as opções do menu devem estar visíveis
    Verificar Itens Do Menu

o usuário fecha o menu lateral
    Fechar Menu Lateral

o menu deve estar fechado
    Element Should Not Be Visible    id=logout_sidebar_link

o usuário reseta o estado da aplicação pelo menu
    Resetar Estado Via Menu
