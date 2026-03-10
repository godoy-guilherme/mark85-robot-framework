*** Settings ***
Documentation        Elementos e ações da página de cadastro

Library            Browser
Resource           ../env.resource

*** Keywords ***
Go to signup page

    Go To          ${BASE_URL}/signup    # Navega para a página de cadastro do aplicativo
    
    ### Checkpoint: Verificar se a página de cadastro foi carregada corretamente
    Wait For Elements State    css=h1    visible    5    # Aguarda até que o título da página de cadastro esteja visível, com um timeout de 5 segundos
    Get Text                   css=h1    equal      Faça seu cadastro    # Verifica se o título da página de cadastro está correto

Submit signup form
    [Arguments]    ${user}

    Fill Text        css=input[name=name]            ${user}[name]
    Fill Text        css=input[name=email]           ${user}[email]
    Fill Text        css=input[name=password]        ${user}[password]

    Click            css=button[type=submit] >> text=Cadastrar