*** Variables ***
# Application under test and browser
${URL}                  https://www.saucedemo.com/
${BROWSER}              chrome
${TIMEOUT}              15s
# Credentials (public demo account shown on the SauceDemo login page)
${VALID_USER}           standard_user
${VALID_PASSWORD}       secret_sauce
${INVALID_USER}         invalid_user
${INVALID_PASSWORD}     wrong_password
${LOGIN_ERROR}          Epic sadface: Username and password do not match any user in this service
# Products used by the cart tests
${PRODUCT_1}            Sauce Labs Backpack
${PRODUCT_2}            Sauce Labs Bike Light
${PRODUCT_3}            Sauce Labs Bolt T-Shirt
# Checkout details
${FIRST_NAME}           Srinidhi
${LAST_NAME}            MS
${POSTAL_CODE}          560001
# Locators
${USERNAME_FIELD}       id=user-name
${PASSWORD_FIELD}       id=password
${LOGIN_BUTTON}         id=login-button
${ERROR_BANNER}         css=h3[data-test='error']
${PAGE_TITLE}           css=span.title
${CART_LINK}            css=a.shopping_cart_link
${CART_BADGE}           css=span.shopping_cart_badge
${CART_ITEM_NAMES}      css=div.inventory_item_name
${CHECKOUT_BUTTON}      id=checkout
${FIRST_NAME_FIELD}     id=first-name
${LAST_NAME_FIELD}      id=last-name
${POSTAL_CODE_FIELD}    id=postal-code
${CONTINUE_BUTTON}      id=continue
