*** Settings ***
Library    SeleniumLibrary
*** Variables ***
${url}    https://www.saucedemo.com/
${browser}    firefox
*** Test Cases ***
Entire order placing
        Open Browser    ${url}    ${browser}
        Input Text    xpath://input[@id='user-name']    standard_user
        Input Password    xpath://input[@id='password']    secret_sauce
        Sleep    2s
        Click Element    xpath://input[@id='login-button']
        
        Wait Until Element Is Visible    xpath://div[normalize-space()='Sauce Labs Backpack']
        Sleep     3s
        
        Click Element    xpath://button[@id='add-to-cart-sauce-labs-bike-light']
        Sleep    2s
        Click Element    xpath://a[@class='shopping_cart_link']
        Sleep    2s
        Click Element    xpath://button[@id='checkout']
        Sleep    2s
        Input Text    xpath://input[@id='first-name']    Malaya
        Input Text    xpath://input[@id='last-name']    Sahoo
        Input Text    xpath://input[@id='postal-code']    754028
        Sleep     2s
        Click Element    xpath://input[@id='continue']
        Sleep    2s
        Click Element    xpath://button[@id='finish']
        Sleep    2s
        Wait Until Element Is Visible    xpath://div[normalize-space()='Sauce Labs Backpack']
        Click Element    xpath://button[@id='back-to-products']
        Sleep    2s



        Close Browser

    

