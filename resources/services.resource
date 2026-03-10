*** Settings ***
Documentation            Consumindo a API REST do Sistema Mark85

Library                 RequestsLibrary

*** Keywords ***

POST user session
    [Arguments]        ${user}

    ${payload}        Create Dictionary
    ...                email=${user}[email]
    ...                password=${user}[password]

    #o resp = response - variável para armazenar a resposta da requisição POST
    ${resp}    POST         url=http://localhost:3333/sessions
    ...          json=${payload}
    ...          expected_status=200

    ${token}   Set Variable    ${resp.json()}[token]

    #Essa palavra chave do robot serve para setar a variável de ambiente do token, para que ela possa ser utilizada em outros STEPS (é possível criar uma variavel global e para as suites também)
    Set Test Variable    ${token}

POST a new task
    [Arguments]        ${payload}

    ${headers}       Create Dictionary
    ...              Authorization=${token}
    
    POST         url=http://localhost:3333/tasks
    ...          json=${payload}
    ...          headers=${headers}
    ...          expected_status=201