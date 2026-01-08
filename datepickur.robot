*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${browser}    chrome
${url}        https://jqueryui.com/datepicker/

*** Test Cases ***
Verify date picker
    [Documentation]    Select a date from jQuery UI DatePicker inside iframe

    Open Browser    ${url}    ${browser}
    Maximize Browser Window

    # Switch to iframe
    Select Frame    css=iframe.demo-frame
    Sleep    2s

    # Open date picker
    Click Element    id=datepicker
    Sleep    2s

    # Select date (7th)
    Click Element    xpath=//a[normalize-space()='7']

    # Exit iframe
    Unselect Frame

    Close Browser
