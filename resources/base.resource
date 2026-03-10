*** Settings ***

Library        libs/database.py
Library        Browser
Library        JSONLibrary

Resource        env.resource

Resource        pages/components/Header.resource
Resource        pages/components/Notice.resource
Resource        pages/components/Alert.resource


Resource        pages/SignupPage.resource
Resource        pages/LoginPage.resource
Resource        pages/TaskCreatePage.resource
Resource        pages/TasksPage.resource

Resource        services.resource
Resource        helpers/utils.resource

*** Keywords ***
Start Session

    New Browser    browser=${BROWSER}    headless=False  #Inicia o navegador Chromium em modo não headless (visível)
    New Page       ${BASE_URL}        #Abre a página de cadastro do aplicativo