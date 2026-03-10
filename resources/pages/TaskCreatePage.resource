*** Settings ***
Documentation        Ações e elementos da página de cadastro de tarefas

Library         Browser

*** Keywords ***

Submit task form
    [Arguments]    ${task}

    Fill Text     css=input[placeholder$=tarefa]        ${task}[name]

    ${tags_elements}        Set Variable        css=input[name=tags]

    FOR    ${tag}        IN    @{task}[tags]
        Fill Text        ${tags_elements}              ${tag}
        Sleep            1
        Press Keys       ${tags_elements}              Enter
        
    END

    Sleep         5

    Click         css=button >> text=Cadastrar

    