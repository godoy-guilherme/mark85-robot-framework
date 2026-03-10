*** Settings ***
Documentation        Ações e elementos da página de listagem de tarefas

Library        Browser

*** Keywords ***

Task should be registered

    [Arguments]    ${task_name}

    Wait For Elements State    css=.task-todo >> text=${task_name}
    ...    visible    5

Task should be completed

    [Arguments]    ${task_name}

    ${element}    Set Variable     css=.task-done >> text=${task_name}

    Wait For Elements State        ${element}
    ...    visible    5

    # Esse comando utiliza os dados da aba Style do DevTools e verifica se a tarefa está com a linha riscada, ou seja, se a tarefa está marcada como concluída. É uma combinação de HTML e CSS, onde o HTML é utilizado para localizar o elemento da tarefa e o CSS é utilizado para verificar a propriedade de estilo que indica se a tarefa está concluída ou não.
    Get Style    ${element}    text-decoration-line    equals    line-through

Mark task as completed
    [Arguments]    ${task_name}

    ${element}    Set Variable
   # Esse xpath foi montado no intuito de conseguir clicar na radiobutton e marcar a tarefa como concluída. Ele é composto por mais de uma classe. Ele localiza primeiro o elemento <strong> que contém o nome da tarefa, depois sobe um nível na hierarquia do DOM para encontrar o elemento pai e, em seguida, procura o botão com a classe "item-toggle" dentro desse elemento pai. Dessa forma, ele consegue identificar o botão específico associado à tarefa que se deseja marcar como concluída.
    ...        xpath=//strong[text()="${task_name}"]/..//button[@class="item-toggle"]
    
    Wait For Elements State    ${element}    visible    5

    Click    ${element}

Request Removal
    [Arguments]    ${task_name}

    ${element}    Set Variable    
    ...           xpath=//strong[text()="${task_name}"]/..//button[@class="task-remove"]

    Wait For Elements State    ${element}    visible    5

    Click    ${element}

Task should not exist

    [Arguments]    ${task_name}

    Wait For Elements State    css=.task-todo >> text=${task_name}
    ...    detached    5