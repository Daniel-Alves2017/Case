*** Variables ***
# URLs
${BASE_URL}                 https://www.saucedemo.com
${INVENTORY_URL}            ${BASE_URL}/inventory.html
${CART_URL}                 ${BASE_URL}/cart.html
${CHECKOUT_STEP1_URL}       ${BASE_URL}/checkout-step-one.html
${CHECKOUT_STEP2_URL}       ${BASE_URL}/checkout-step-two.html
${CHECKOUT_COMPLETE_URL}    ${BASE_URL}/checkout-complete.html

# Credenciais
${STANDARD_USER}            standard_user
${LOCKED_USER}              locked_out_user
${PROBLEM_USER}             problem_user
${GLITCH_USER}              performance_glitch_user
${ERROR_USER}               error_user
${VISUAL_USER}              visual_user
${VALID_PASSWORD}           secret_sauce

# Timeouts
${DEFAULT_TIMEOUT}          10s
${LONG_TIMEOUT}             60s
${SHORT_TIMEOUT}            5s

# Dados de Checkout
${FIRST_NAME}               João
${LAST_NAME}                Silva
${ZIP_CODE}                 01310-100

# Produtos
${PRODUCT_BACKPACK}         Sauce Labs Backpack
${PRODUCT_BIKE_LIGHT}       Sauce Labs Bike Light
${PRODUCT_BOLT_TSHIRT}      Sauce Labs Bolt T-Shirt
${PRODUCT_FLEECE_JACKET}    Sauce Labs Fleece Jacket
${PRODUCT_ONESIE}           Sauce Labs Onesie
${PRODUCT_RED_TSHIRT}       Test.allTheThings() T-Shirt (Red)

# Browser
${BROWSER}                  chrome
${HEADLESS}                 False
