*** Settings ***
Library    SeleniumLibrary

*** Variables ***
${url}        https://rahulshettyacademy.com/AutomationPractice/
${browser}    chrome

*** Test Cases ***
Verify dropdown button click
    [Documentation]    This test case verifies dropdown selection using value, index, and label

    Open Browser    ${url}    ${browser}
    Maximize Browser Window

    # get currently selected option labels
    @{labels}=    Get Selected List Labels    id=dropdown-class-example
    Log    ${labels}

    # select by value
    Select From List By Value    id=dropdown-class-example    option1
    Sleep    2s

    # select by index
    Select From List By Index    id=dropdown-class-example    1
    Sleep    2s

    # select by label
    Select From List By Label    id=dropdown-class-example    Option2
    Sleep    2s

    Close Browser
