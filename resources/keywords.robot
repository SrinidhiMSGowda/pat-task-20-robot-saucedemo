*** Settings ***
Documentation     Reusable keywords for SauceDemo.
Library           SeleniumLibrary
Library           OperatingSystem
Library           Collections
Resource          variables.robot

*** Keywords ***
Open SauceDemo
    [Documentation]    Opens the browser on the login page and waits for the form.
    ${options}=    Evaluate    selenium.webdriver.ChromeOptions()    modules=selenium.webdriver
    ${headless}=    Get Environment Variable    HEADLESS    0
    IF    '${headless}' == '1'
        Call Method    ${options}    add_argument    --headless\=new
    END
    Open Browser    ${URL}    ${BROWSER}    options=${options}
    Set Selenium Timeout    ${TIMEOUT}
    Wait Until Element Is Visible    ${USERNAME_FIELD}

Close SauceDemo
    [Documentation]    Closes every browser opened by the test.
    Close All Browsers

Login As
    [Documentation]    Types the given username and password and clicks Login.
    [Arguments]    ${username}    ${password}
    Input Text        ${USERNAME_FIELD}    ${username}
    Input Password    ${PASSWORD_FIELD}    ${password}
    Click Button      ${LOGIN_BUTTON}

Login With Valid Credentials
    [Documentation]    Logs in as the standard demo user and checks the Products page opened.
    Login As    ${VALID_USER}    ${VALID_PASSWORD}
    Products Page Should Be Open

Products Page Should Be Open
    [Documentation]    The URL is the inventory page and its title reads "Products".
    Wait Until Location Contains    inventory.html
    Element Text Should Be    ${PAGE_TITLE}    Products

Login Error Should Be Shown
    [Documentation]    The red error banner shows the expected message and we stay on the login page.
    [Arguments]    ${expected}
    Wait Until Element Is Visible    ${ERROR_BANNER}
    Element Text Should Be    ${ERROR_BANNER}    ${expected}
    Location Should Be    ${URL}

Add Product To Cart
    [Documentation]    Clicks "Add to cart" on the product with the given name.
    [Arguments]    ${product}
    ${item}=    Set Variable    //div[contains(@class,'inventory_item_name') and normalize-space()='${product}']/ancestor::div[contains(concat(' ',normalize-space(@class),' '),' inventory_item ')]
    Click Button    xpath=${item}//button[starts-with(@id,'add-to-cart')]

Cart Badge Should Show
    [Documentation]    The cart icon badge shows the expected item count.
    [Arguments]    ${count}
    Element Text Should Be    ${CART_BADGE}    ${count}

Open Cart
    [Documentation]    Opens the cart page.
    Click Element    ${CART_LINK}
    Wait Until Location Contains    cart.html

Items Listed Should Be
    [Documentation]    The cart / summary lists exactly the given products, each with quantity 1.
    [Arguments]    @{expected}
    ${elements}=    Get WebElements    ${CART_ITEM_NAMES}
    ${names}=    Create List
    FOR    ${element}    IN    @{elements}
        Append To List    ${names}    ${element.text}
    END
    Lists Should Be Equal    ${names}    ${expected}    ignore_order=True
    FOR    ${product}    IN    @{expected}
        Element Text Should Be    xpath=//div[contains(@class,'inventory_item_name') and normalize-space()='${product}']/ancestor::div[contains(concat(' ',normalize-space(@class),' '),' cart_item ')]//div[contains(@class,'cart_quantity')]    1
    END

Proceed To Checkout Summary
    [Documentation]    From the cart: Checkout, fill in the buyer details, Continue to the overview.
    Click Button    ${CHECKOUT_BUTTON}
    Input Text      ${FIRST_NAME_FIELD}     ${FIRST_NAME}
    Input Text      ${LAST_NAME_FIELD}      ${LAST_NAME}
    Input Text      ${POSTAL_CODE_FIELD}    ${POSTAL_CODE}
    Click Button    ${CONTINUE_BUTTON}
    Wait Until Location Contains    checkout-step-two.html

Login Form Should Be Displayed
    [Documentation]    Username, password and Login button are on screen.
    Element Should Be Visible    ${USERNAME_FIELD}
    Element Should Be Visible    ${PASSWORD_FIELD}
    Element Should Be Visible    ${LOGIN_BUTTON}
