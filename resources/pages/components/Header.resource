*** Settings ***
Documentation       Ações e elementos do cabeçalho do mark85

Library             String
Library             Browser

*** Keywords ***

User should be logged in
    [Arguments]    ${name}

    @{split_name}     Split String    ${name}
    ${first_name}     Set Variable    ${split_name}[0]

    Log               ${split_name}

    ${element}        Set Variable    css=header .right small
    
    Wait For Elements State    ${element}
    ...            visible     5

    Get Text       ${element}    equal    Olá, ${first_name}

Go to task form

    Click           css=.button-add