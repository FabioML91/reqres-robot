*** Settings ***

Documentation     Aquivo principal do projeto

Library    RequestsLibrary
Library    Process
Library    OperatingSystem
Library    String


*** Variables ***
${host}    https://reqres.in/api


# Rotas
${get_users}   users


*** Keywords ***
  

# Limpar Cache
#     Delete All Sessions
#     Remove File    response.json
#     Remove File    temp.json
#     # Adicione outros arquivos temporários aqui
#     Run Keyword And Ignore Error    Remove Environment Variable    AUTH_TOKEN

Efetuar chamada sem autenticacao
    Delete All Sessions
    Create Session    reqres    ${HOST}

    ${timestamp}=    Evaluate    int(time.time() * 1000)    modules=time

    ${c_headers}=    Create Dictionary
    ...    Content-Type=application/json
    ...    cache-control=no-cache

    # --- Aqui a ordem importa: <alias> então <path> ---
    ${path}=    Catenate    SEPARATOR=    /${GET_USERS}?nc=    ${timestamp}
    ${response}=    GET On Session
    ...    reqres
    ...    ${path}
    ...    headers=${c_headers}
    ...    expected_status=401

    Should Be Equal As Integers    ${response.status_code}    401
    Delete All Sessions




Efetuar chamada com autenticacao
    ${headers}=    Create Dictionary    x-api-key=reqres-free-v1
    ${response}=   GET  url=${host}/${get_users}    headers=${headers}    expected_status=ANY
    Should Be Equal As Integers    ${response.status_code}    200
    

Criar novo usuario
    ${headers}=    Create Dictionary    x-api-key=reqres-free-v1
    ${body}=       Create Dictionary    name=Fabio    job=QA
    ${response}=   Post  url=${host}/${get_users}    headers=${headers}    json=${body}    expected_status=ANY
    Should Be Equal As Integers    ${response.status_code}    201

    Create File    response.json    ${response.text}
    ${result}=    Run Process
    ...    java
    ...    -cp
    ...    target/classes;target/dependency/*
    ...    JsonResponseValidator
    ...    response.json
    ...    ${body['name']}
    ...    ${body['job']}
    ...    stdout=PIPE
    ...    stderr=PIPE

    Log    ${result.stdout}

Atualizar dados usuario
    ${headers}=    Create Dictionary    x-api-key=reqres-free-v1
    ${body}=       Create Dictionary    name=NomeAtualizado    job=QA
    ${response}=   PUT  url=${host}/${get_users}/763    headers=${headers}    json=${body}    expected_status=ANY
Consultar usuario
    ${headers}=    Create Dictionary    x-api-key=reqres-free-v1
    ${response}=   GET  url=${host}/${get_users}/2    headers=${headers}    expected_status=ANY
    Should Be Equal As Integers    ${response.status_code}    200
Deletar usuario
    ${headers}=    Create Dictionary    x-api-key=reqres-free-v1
    ${response}=   DELETE  url=${host}/${get_users}/2    headers=${headers}    expected_status=ANY
    Should Be Equal As Integers    ${response.status_code}    204
