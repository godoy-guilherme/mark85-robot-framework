# Mark85 - Robot Framework Test Suite

Projeto de automação de testes da aplicação **Mark85**, um gerenciador de tarefas com autenticação de usuários. Os testes cobrem fluxos de login, cadastro e gerenciamento de tasks.

---

## Objetivo do projeto

Demonstrar a implementação de automação de testes E2E utilizando Robot Framework, com arquitetura baseada em Page Objects e separação de responsabilidades, aplicando boas práticas de qualidade de software.

---

## Tecnologias utilizadas

- [Robot Framework](https://robotframework.org/)
- [robotframework-browser](https://robotframework-browser.org/)
- [robotframework-requests](https://github.com/MarketSquare/robotframework-requests)
- [PyMongo](https://pymongo.readthedocs.io/)
- [python-dotenv](https://pypi.org/project/python-dotenv/)

---

## Arquitetura de testes

O projeto segue boas práticas de automação:

- **Page Object Model** para organização e mapeamento das páginas
- **Separação de fixtures** para centralização dos dados de teste
- **Reutilização de keywords** em arquivos resource
- **Integração com MongoDB** para manipulação de dados diretamente no banco

---

## Cenários automatizados

- Cadastro de usuário
- Login com credenciais válidas
- Login com credenciais inválidas
- Criação de tarefa
- Atualização de tarefa
- Remoção de tarefa

---

## 📁 Estrutura do projeto
```
mark85-robot-express/
├── resources/
│   ├── fixtures/       # Dados estáticos (JSON)
│   ├── helpers/        # Utilitários reutilizáveis
│   ├── libs/           # Biblioteca Python (conexão com banco)
│   └── pages/          # Mapeamento de páginas (Page Object Model)
├── tests/
│   └── tasks/          # Casos de teste
├── logs/               # Logs de execução (ignorado pelo git)
├── requirements.txt
└── .env                # Variáveis de ambiente (ignorado pelo git)
```

---

## Pré-requisitos

- Python 3.x
- Node.js
- Conta no [MongoDB Atlas](https://www.mongodb.com/atlas)

---

## Como configurar

### 1. Clone o repositório
```
git clone https://github.com/godoy-guilherme/mark85-robot-express.git
```

### 2. Instale as dependências Python
```
pip install -r requirements.txt
```

### 3. Configure as variáveis de ambiente

Crie um arquivo `.env` na raiz do projeto com:
```
MONGO_URI=sua_string_de_conexao_do_mongodb_atlas
```

### 4. Suba a aplicação Mark85

Acesse a pasta `api` e execute:
```
npm install
npm run dev
```

Acesse a pasta `web` e execute:
```
npm install
npm run dev
```

---

## ▶️ Como executar os testes
```
robot -d ./logs tests/
```

---

## 📊 Relatórios

Após a execução, os relatórios ficam disponíveis na pasta `logs/`:
- `report.html` — relatório geral
- `log.html` — log detalhado
- `output.xml` — saída em XML