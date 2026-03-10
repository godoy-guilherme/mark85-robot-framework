*** Settings ***
Documentation    Keywords utilitárias de suporte aos cenários de testes

Library    ../libs/database.py

*** Keywords ***

Get fixture
    [Arguments]        ${file_name}        ${scenario}
    
    ${data}    Load Json From File
    ...        ${EXECDIR}/resources/fixtures/${file_name}.json
    ...        encoding=UTF-8

    RETURN    ${data}[${scenario}]

Reset user from database
    [Arguments]        ${user}

    Clean user from database        ${user}[email]
    Insert user from database       ${user}

Create a new task from API
    [Arguments]        ${data}

    POST user session                ${data}[user]
    POST a new task                  ${data}[task]

Do login
    [Arguments]        ${user}

    Submit login form                ${user}
    User should be logged in         ${user}[name]