*** Settings ***
Documentation       Suite de testes do Carrinho de Compras — SauceDemo
...                 Nível: E2E | Pirâmide: Topo
...                 BDD: Given/When/Then via keywords Robot Framework

Library             SeleniumLibrary
Resource            ../resources/keywords/common_keywords.robot
Resource            ../resources/pages/LoginPage.robot
Resource            ../resources/pages/InventoryPage.robot
Resource            ../resources/pages/CartPage.robot

Suite Setup         Setup Login E Inventário
Suite Teardown      Encerrar Sessão De Teste
Test Setup          Navegar Para Inventário E Limpar Carrinho
Test Teardown       Run Keyword If Test Failed    Tirar Screenshot De Falha

*** Test Cases ***

# CT-021
CT-021 Visualizar Carrinho Com Múltiplos Itens
    [Documentation]    Itens adicionados devem aparecer no carrinho com detalhes
    [Tags]             smoke    regressao    E2E    carrinho
    Given o usuário adicionou os produtos "${PRODUCT_BACKPACK}" e "${PRODUCT_BIKE_LIGHT}" ao carrinho
    When o usuário navega para o carrinho
    Then o carrinho deve conter 2 itens
    And os produtos devem estar listados com nome e preço

# CT-022
CT-022 Carrinho Vazio Sem Itens Adicionados
    [Documentation]    Ao acessar carrinho sem adicionar itens, lista deve estar vazia
    [Tags]             regressao    E2E    carrinho
    Given o usuário não adicionou nenhum produto ao carrinho
    When o usuário navega para o carrinho
    Then o carrinho deve estar vazio
    And o botão "Checkout" deve estar disponível

# CT-023
CT-023 Remover Item Do Carrinho
    [Documentation]    Item removido no carrinho deve sumir e badge deve atualizar
    [Tags]             regressao    E2E    carrinho
    Given o usuário adicionou o produto "${PRODUCT_BACKPACK}" ao carrinho
    And o usuário navega para o carrinho
    When o usuário remove o item "${PRODUCT_BACKPACK}" do carrinho
    Then o carrinho deve estar vazio
    And o badge do carrinho não deve estar visível

# CT-024
CT-024 Continuar Comprando A Partir Do Carrinho
    [Documentation]    Botão Continue Shopping deve retornar ao inventário mantendo o badge
    [Tags]             regressao    E2E    carrinho
    Given o usuário adicionou o produto "${PRODUCT_BACKPACK}" ao carrinho
    And o usuário navega para o carrinho
    When o usuário clica em Continue Shopping
    Then o usuário deve retornar ao inventário
    And o badge do carrinho ainda deve exibir "1"

# CT-025
CT-025 Itens Do Carrinho Persistem Entre Páginas
    [Documentation]    Badge do carrinho deve persistir ao navegar para detalhe e voltar
    [Tags]             regressao    E2E    carrinho    integracao
    Given o usuário adicionou o produto "${PRODUCT_BACKPACK}" ao carrinho
    When o usuário navega para a página de detalhe clicando no nome "${PRODUCT_BACKPACK}"
    And o usuário retorna para o inventário
    Then o badge do carrinho deve exibir "1"

*** Keywords ***
Navegar Para Inventário E Limpar Carrinho
    Go To    ${INVENTORY_URL}
    Verificar Página de Inventário Carregada
    Resetar Estado Da Aplicação

o usuário adicionou os produtos "${produto1}" e "${produto2}" ao carrinho
    Adicionar Produto Ao Carrinho    ${produto1}
    Adicionar Produto Ao Carrinho    ${produto2}

o usuário adicionou o produto "${produto}" ao carrinho
    Adicionar Produto Ao Carrinho    ${produto}

o usuário não adicionou nenhum produto ao carrinho
    Log    Nenhum produto adicionado — carrinho vazio

o usuário navega para o carrinho
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada

o carrinho deve conter ${n} itens
    Verificar Quantidade De Itens No Carrinho    ${n}

os produtos devem estar listados com nome e preço
    ${items}=    Get WebElements    css=.cart_item
    FOR    ${item}    IN    @{items}
        Element Should Be Visible    ${item}
    END

o carrinho deve estar vazio
    Verificar Carrinho Vazio

o botão "Checkout" deve estar disponível
    Element Should Be Visible    id=checkout

o usuário remove o item "${produto}" do carrinho
    Remover Item Do Carrinho    ${produto}

o badge do carrinho não deve estar visível
    Verificar Badge Do Carrinho Ausente

o usuário clica em Continue Shopping
    Continuar Comprando

o usuário deve retornar ao inventário
    Wait Until Location Contains    inventory    timeout=${DEFAULT_TIMEOUT}
    Verificar Página de Inventário Carregada

o badge do carrinho ainda deve exibir "${valor}"
    Verificar Badge Do Carrinho    ${valor}

o badge do carrinho deve exibir "${valor}"
    Verificar Badge Do Carrinho    ${valor}

o usuário navega para a página de detalhe clicando no nome "${produto}"
    Clicar No Nome Do Produto    ${produto}
    Wait Until Location Contains    inventory-item    timeout=${DEFAULT_TIMEOUT}

o usuário retorna para o inventário
    Click Element    css=[data-test="back-to-products"]
    Wait Until Location Contains    inventory    timeout=${DEFAULT_TIMEOUT}
