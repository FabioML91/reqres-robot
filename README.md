# 🚀 Automação de Testes - API [reqres.in](https://reqres.in)


Este projeto realiza testes automatizados na API [reqres.in](https://reqres.in) utilizando:
- [Robot Framework](https://robotframework.org/) para orquestração dos testes
- Bibliotecas `RequestsLibrary` e `OperatingSystem`
- Código Java para validações personalizadas de resposta JSON (classe `JsonResponseValidator.java`)

## 📂 Estrutura do Projeto

meu-projeto/
├── src/
│   ├── main/
│   │   └── java/
│   │       └── JsonResponseValidator.java        # Valida conteúdo da resposta JSON
│   └── tests/
│       ├── 01_NoAuthTests.robot                  # Testes de API sem autenticação
│       └── 02_AuthTests.robot                    # Testes de API com autenticação
├── robot-resources/
│   ├── keywords/
│   │   └── base.resource                         # Keywords reutilizáveis
│   └── variables/
│       └── (variáveis globais .robot ou .py)
├── pom.xml                                       # Dependências Java (Maven)
├── README.md                                     # Instruções do projeto
└── .gitignore                                    # Arquivos ignorados no Git

## 🛠️ Tecnologias utilizadas

- Robot Framework
- RequestsLibrary (para chamadas HTTP)
- Java (para validações customizadas)
- Maven (build Java)
- Python (ambiente Robot)


## 📦 Pré-requisitos

-📦 Requisitos
Python 3.x
Java 11+
Maven
Bibliotecas Python:
Library    RequestsLibrary
Library    Process
Library    OperatingSystem
Library    String


## ▶️ Como executar os testes

Clone o projeto:

```bash
git https://github.com/FabioML91/reqres-robot
cd reqres-robot
```

Execute os testes com Maven:
```bash
mvn clean verify
```

Os relatórios serão gerados na pasta:
```bash
target/robot-results/
```

🧪 Funcionalidades testadas
    Testes de API sem autenticação (erro 401 esperado)
    Testes de API com autenticação válida
    Criação de usuários(POST)
    Consulta de usuário(GET)
    Atualização de dados do usuário(PUT)
    Delete de usuário(DELETE)
    Validações de resposta usando a classe Java JsonResponseValidator

📄 Exemplo de comando manual (caso prefira via Robot direto)

robot -d ./results src/tests/

🧑‍💻 Autor
    Nome: Fabio Moura
    Contato: LinkedIn https://www.linkedin.com/in/fabio-moura-a69373104/