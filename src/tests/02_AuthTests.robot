*** Settings ***

Documentation    Testes com chamadas autenticadas

Resource    ../../robot-resources/keywords/base.Resource

Test Setup       Delete All Sessions
Test Teardown    Delete All Sessions

*** Test Cases ***

TC02 - Realizar chamada da API com autenticação API key
    Efetuar chamada com autenticacao
TC03 - Criar novo usuário usando metodo POST
    Criar novo usuario
TC04 - Atualizar nome do usuario
    Atualizar dados usuario
TC05 - Consultar usuario unico
    Consultar usuario
TC06 - Deletar usuario
    Deletar usuario