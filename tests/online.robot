*** Settings ***
Documentation    Online

Resource         ../resources/base.resource

*** Test Cases ***
Web-app deve estar online
    
    Start Session

    Get Title      ==    Mark85 by QAx