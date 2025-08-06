*** Settings ***

Documentation    Testes com chamadas nao autenticadas

Resource    ../../robot-resources/keywords/base.Resource

Test Setup       Delete All Sessions
Test Teardown    Delete All Sessions

*** Test Cases ***


TC01 - Realizar chamada da API sem autenticação
    Efetuar chamada sem autenticacao