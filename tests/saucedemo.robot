*** Settings ***
Documentation     SauceDemo test suite (keyword-driven).
Resource          ../resources/keywords.robot
Test Setup        Open SauceDemo
Test Teardown     Close SauceDemo

*** Test Cases ***
TC0 Login Page Is Displayed
    [Documentation]    The login form is shown when the site opens.
    [Tags]    smoke
    Login Form Should Be Displayed

TC1 Valid Login Lands On Products Page
    [Documentation]    standard_user / secret_sauce opens the Products page.
    [Tags]    login
    Login With Valid Credentials

TC2 Invalid Login Shows Error
    [Documentation]    Wrong credentials show the error banner and stay on the login page.
    [Tags]    login
    Login As    ${INVALID_USER}    ${INVALID_PASSWORD}
    Login Error Should Be Shown    ${LOGIN_ERROR}

TC3 Add Product To Cart
    [Documentation]    A product added after login is listed in the cart.
    [Tags]    login
    Login With Valid Credentials
    Add Product To Cart    ${PRODUCT_1}
    Cart Badge Should Show    1
    Open Cart
    Items Listed Should Be    ${PRODUCT_1}

TC4 Checkout Summary Lists Items
    [Documentation]    Several products reach the checkout overview with the right items and quantities.
    [Tags]    login
    Login With Valid Credentials
    Add Product To Cart    ${PRODUCT_1}
    Add Product To Cart    ${PRODUCT_2}
    Add Product To Cart    ${PRODUCT_3}
    Cart Badge Should Show    3
    Open Cart
    Proceed To Checkout Summary
    Items Listed Should Be    ${PRODUCT_1}    ${PRODUCT_2}    ${PRODUCT_3}
