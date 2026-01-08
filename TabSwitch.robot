*** Settings ***
Library     SeleniumLibrary



*** Variables ***
${browser}      Firefox
${url}      https://the-internet.herokuapp.com/windows


*** Test Cases ***
Verify download
        [Documentation]     This test case verifies that user is able to click on the radio button
        Open Browser        ${url}      ${browser}
        Maximize Browser Window
        Click Element    xpath://a[normalize-space()='Click Here']
        Sleep       2s
        Switch Window   title:New Window
        Sleep       2s
        Element Should Be Visible    xpath://h3[normalize-space()='New Window']
        Sleep       2s
        Switch Window      title:The Internet
         Sleep       2s
         Element Should Be Visible     xpath://a[normalize-space()='Click Here']
         Close Browser

 