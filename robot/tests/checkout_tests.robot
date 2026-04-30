*** Settings ***
Documentation       Suite de testes do Fluxo de Checkout — SauceDemo
...                 Nível: E2E | Pirâmide: Topo
...                 BDD: Given/When/Then via keywords Robot Framework

Library             SeleniumLibrary
Resource            ../resources/keywords/common_keywords.robot
Resource            ../resources/pages/LoginPage.robot
Resource            ../resources/pages/InventoryPage.robot
Resource            ../resources/pages/CartPage.robot
Resource            ../resources/pages/CheckoutPage.robot

Suite Setup         Setup Login E Inventário
Suite Teardown      Encerrar Sessão De Teste
Test Setup          Preparar Ambiente Checkout
Test Teardown       Run Keyword If Test Failed    Tirar Screenshot De Falha

*** Test Cases ***

# CT-026
CT-026 Fluxo Completo De Checkout Happy Path
    [Documentation]    Compra completa do inventário até confirmação
    [Tags]             smoke    regressao    E2E    checkout
    Given o usuário está no carrinho com o produto "${PRODUCT_BACKPACK}"
    When o usuário inicia o checkout
    And o usuário preenche os dados "João" "Silva" "01310-100"
    And o usuário avança para o overview
    Then o produto "${PRODUCT_BACKPACK}" deve estar no overview
    And os valores do overview devem estar corretos
    When o usuário finaliza a compra
    Then a mensagem de confirmação "Thank you for your order!" deve ser exibida

# CT-027
CT-027 Checkout Sem Primeiro Nome
    [Documentation]    Deve exibir erro quando First Name estiver em branco
    [Tags]             regressao    E2E    checkout    validacao
    Given o usuário está no carrinho com o produto "${PRODUCT_BACKPACK}"
    When o usuário inicia o checkout
    And o usuário preenche os dados "" "Silva" "01310-100"
    And o usuário clica em continuar
    Then a mensagem de erro deve ser "First Name is required"

# CT-028
CT-028 Checkout Sem Sobrenome
    [Documentation]    Deve exibir erro quando Last Name estiver em branco
    [Tags]             regressao    E2E    checkout    validacao
    Given o usuário está no carrinho com o produto "${PRODUCT_BACKPACK}"
    When o usuário inicia o checkout
    And o usuário preenche os dados "João" "" "01310-100"
    And o usuário clica em continuar
    Then a mensagem de erro deve ser "Last Name is required"

# CT-029
CT-029 Checkout Sem CEP
    [Documentation]    Deve exibir erro quando Postal Code estiver em branco
    [Tags]             regressao    E2E    checkout    validacao
    Given o usuário está no carrinho com o produto "${PRODUCT_BACKPACK}"
    When o usuário inicia o checkout
    And o usuário preenche os dados "João" "Silva" ""
    And o usuário clica em continuar
    Then a mensagem de erro deve ser "Postal Code is required"

# CT-030
CT-030 Cancelar Checkout E Retornar Ao Carrinho
    [Documentation]    Cancel no step 1 deve retornar ao carrinho mantendo os itens
    [Tags]             regressao    E2E    checkout
    Given o usuário está no carrinho com o produto "${PRODUCT_BACKPACK}"
    When o usuário inicia o checkout
    And o usuário cancela o checkout
    Then o usuário deve estar no carrinho
    And o produto "${PRODUCT_BACKPACK}" ainda deve estar no carrinho

# CT-031
CT-031 Cancelar Overview E Retornar Ao Inventário
    [Documentation]    Cancel no step 2 (overview) deve retornar ao inventário
    [Tags]             regressao    E2E    checkout
    Given o usuário está no carrinho com o produto "${PRODUCT_BACKPACK}"
    When o usuário inicia o checkout
    And o usuário preenche os dados "João" "Silva" "01310-100"
    And o usuário avança para o overview
    And o usuário cancela o overview
    Then o usuário deve estar na página de inventário

# CT-032
CT-032 Validar Cálculo Do Total No Overview
    [Documentation]    Total = subtotal + imposto; verificado com múltiplos itens
    [Tags]             regressao    E2E    checkout    calculo
    Given o usuário está no carrinho com os produtos "${PRODUCT_BACKPACK}" e "${PRODUCT_BIKE_LIGHT}"
    When o usuário inicia o checkout
    And o usuário preenche os dados "João" "Silva" "01310-100"
    And o usuário avança para o overview
    Then o total do overview deve ser a soma do subtotal com o imposto

# CT-033
CT-033 Voltar Ao Inventário Após Confirmação De Compra
    [Documentation]    Back Home após compra deve ir para inventário com carrinho zerado
    [Tags]             regressao    E2E    checkout
    Given o usuário está no carrinho com o produto "${PRODUCT_BACKPACK}"
    When o usuário inicia o checkout
    And o usuário preenche os dados "João" "Silva" "01310-100"
    And o usuário avança para o overview
    And o usuário finaliza a compra
    And o usuário clica em Back Home
    Then o usuário deve estar na página de inventário
    And o badge do carrinho deve estar ausente

*** Keywords ***
Preparar Ambiente Checkout
    Go To    ${INVENTORY_URL}
    Verificar Página de Inventário Carregada
    Resetar Estado Da Aplicação

o usuário está no carrinho com o produto "${produto}"
    Adicionar Produto Ao Carrinho    ${produto}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada

o usuário está no carrinho com os produtos "${produto1}" e "${produto2}"
    Adicionar Produto Ao Carrinho    ${produto1}
    Adicionar Produto Ao Carrinho    ${produto2}
    Clicar No Ícone Do Carrinho
    Verificar Página Do Carrinho Carregada

o usuário inicia o checkout
    Ir Para Checkout
    Verificar Página Checkout Step 1 Carregada

o usuário preenche os dados "${nome}" "${sobrenome}" "${cep}"
    Preencher Dados De Checkout    ${nome}    ${sobrenome}    ${cep}

o usuário avança para o overview
    Clicar Em Continuar
    Verificar Página De Overview Carregada

o usuário clica em continuar
    Clicar Em Continuar

o produto "${produto}" deve estar no overview
    Verificar Produto No Overview    ${produto}

os valores do overview devem estar corretos
    Verificar Cálculo Do Total

o total do overview deve ser a soma do subtotal com o imposto
    Verificar Cálculo Do Total

o usuário finaliza a compra
    Finalizar Compra
    Verificar Página De Confirmação Carregada

a mensagem de confirmação "${mensagem}" deve ser exibida
    Verificar Mensagem De Confirmação    ${mensagem}

a mensagem de erro deve ser "${mensagem}"
    Verificar Mensagem De Erro No Checkout    ${mensagem}

o usuário cancela o checkout
    Clicar Em Cancelar Checkout

o usuário deve estar no carrinho
    Verificar Página Do Carrinho Carregada

o produto "${produto}" ainda deve estar no carrinho
    Verificar Produto No Carrinho    ${produto}

o usuário cancela o overview
    Cancelar Overview E Voltar Ao Inventário

o usuário deve estar na página de inventário
    Wait Until Location Contains    inventory    timeout=${DEFAULT_TIMEOUT}
    Verificar Página de Inventário Carregada

o usuário clica em Back Home
    Voltar Para Inventário Após Compra

o badge do carrinho deve estar ausente
    Element Should Not Be Visible    css=.shopping_cart_badge
