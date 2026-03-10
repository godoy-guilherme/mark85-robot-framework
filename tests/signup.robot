*** Settings ***
Documentation    Cenários de cadastro do usuário

Resource         ../resources/base.resource

Test Setup       Start Session
Test Teardown    Take Screenshot

*** Test Cases ***
Deve poder cadastrar um novo usuário

    ${user}        Create Dictionary
    ...    name=Guilherme Godoy
    ...    email=guilherme@hotmail.com
    ...    password=123456

    Remove user from database    ${user}[email]    # Remove o usuário do banco para garantir que o teste possa ser executado várias vezes sem falhas devido a um usuário já existente       

    Go to signup page
    Submit signup form      ${user}
    Notice should be        Boas vindas ao Mark85, o seu gerenciador de tarefas.
    
Não deve permitir o cadastro com email duplicado
    [Tags]    dup

    ${user}        Create Dictionary
    ...    name=Guilherme Godoy
    ...    email=guilherme@hotmail.com
    ...    password=123456

    Remove user from database    ${user}[email]    # Remove o usuário do banco de dados para garantir que o teste possa ser executado várias vezes sem falhas devido a um usuário já existente
    Insert user from database    ${user}    # Insere um usuário diretamente no banco de dados para garantir que o teste de email duplicado possa ser
    
    Go to signup page
    Submit signup form      ${user}
    Notice should be        Oops! Já existe uma conta com o e-mail informado. 
     
Campos Obrigatórios
    [Tags]    required

    ${user}        Create Dictionary
    ...    name=${EMPTY}
    ...    email=${EMPTY}
    ...    password=${EMPTY}

    Go to signup page
    Submit signup form      ${user}

    Alert should be        Informe seu nome completo
    Alert should be        Informe seu e-email
    Alert should be        Informe uma senha com pelo menos 6 digitos

Não deve cadastrar com email incorreto
    [Tags]    inv-email

    ${user}        Create Dictionary
    ...            name=Guilherme Godoy
    ...            email=guilhermehotmail.com
    ...            password=123456

    Go to signup page
    Submit signup form      ${user}
    Alert should be        Digite um e-mail válido

Não deve cadastrar com senha muito curta
    [Tags]    Temp

    @{password_list}    Create List    1    12    123    1234    12345

    FOR    ${password}    IN    @{password_list}
        ${user}        Create Dictionary
        ...    name=Guilherme Godoy
        ...    email=guilherme@hotmail.com
        ...    password=${password}

        Go to signup page
        Submit signup form      ${user}

        Alert should be        Informe uma senha com pelo menos 6 digitos      
    END