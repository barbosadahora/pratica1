# Guia de Configuração e Execução do Projeto Quick Finance

Este guia detalha os passos necessários para configurar e executar o projeto de gestão financeira pessoal **Quick Finance**, que consiste em um backend desenvolvido em **Java/Spring Boot** e um frontend em **React/TypeScript**.

## 1. Pré-requisitos de Ambiente

Para garantir a execução correta do projeto, é essencial que as seguintes dependências de software estejam instaladas em seu sistema:

| Dependência | Versão Mínima | Finalidade |
| :--- | :--- | :--- |
| **Java Development Kit (JDK)** | 17 | Necessário para compilar e executar o backend Spring Boot. |
| **Apache Maven** | 3.6.0 | Ferramenta de automação de construção para o backend Java. |
| **Node.js** | 18.x ou superior | Necessário para executar o frontend React. |
| **npm ou Yarn** | Mais recente | Gerenciador de pacotes para o frontend. |
| **Banco de Dados** | PostgreSQL (Recomendado) | Armazenamento de dados do backend. O projeto está configurado para usar PostgreSQL, mas pode ser adaptado para outros bancos. |

## 2. Configuração do Backend (Java/Spring Boot)

O backend é responsável pela lógica de negócios, persistência de dados e geração dos relatórios em PDF.

### 2.1. Configuração do Banco de Dados

O projeto utiliza o banco de dados PostgreSQL. Você deve criar um banco de dados e configurar as credenciais no arquivo de propriedades.

1.  **Localize o arquivo:**
    ```
    qfin-backend/qfin-backend/src/main/resources/application.properties
    ```

2.  **Edite as credenciais de conexão:**

    ```properties
    # Configuração do Banco de Dados PostgreSQL
    spring.datasource.url=jdbc:postgresql://localhost:5432/quickfinance_db
    spring.datasource.username=seu_usuario_postgres
    spring.datasource.password=sua_senha_postgres
    spring.jpa.hibernate.ddl-auto=update
    spring.jpa.show-sql=true
    ```

    *   Substitua `quickfinance_db`, `seu_usuario_postgres` e `sua_senha_postgres` pelas suas credenciais.
    *   O parâmetro `spring.jpa.hibernate.ddl-auto=update` fará com que o Hibernate crie ou atualize automaticamente as tabelas no banco de dados ao iniciar o aplicativo.

### 2.2. Compilação e Execução

1.  **Navegue até o diretório do backend:**
    ```bash
    cd /caminho/para/Projeto-Quick-Finnance/qfin-backend/qfin-backend
    ```

2.  **Compile o projeto usando Maven:**
    ```bash
    mvn clean install -DskipTests
    ```
    *   O parâmetro `-DskipTests` é usado para pular os testes unitários, que podem falhar se o banco de dados não estiver acessível durante a compilação.

3.  **Execute o aplicativo Spring Boot:**
    ```bash
    mvn spring-boot:run
    ```
    *   O backend será iniciado, por padrão, na porta `8080`.

## 3. Configuração e Execução do Frontend (React/TypeScript)

O frontend é a interface de usuário desenvolvida em React.

### 3.1. Configuração da API

O frontend precisa saber onde o backend está rodando.

1.  **Navegue até o diretório do frontend:**
    ```bash
    cd /caminho/para/Projeto-Quick-Finnance/qfin-frontend
    ```

2.  **Crie um arquivo de variáveis de ambiente** chamado `.env` na raiz do diretório `qfin-frontend`.

3.  **Adicione a URL da API** (assumindo que o backend está na porta padrão `8080`):
    ```
    VITE_API_URL=http://localhost:8080/api
    ```

### 3.2. Instalação de Dependências e Execução

1.  **Instale as dependências do Node.js:**
    ```bash
    npm install
    # ou
    yarn install
    ```

2.  **Execute o aplicativo React:**
    ```bash
    npm run dev
    # ou
    yarn dev
    ```

    *   O frontend será iniciado, por padrão, na porta `5173`.

## 4. Acesso ao Sistema

Após a execução bem-sucedida do backend e do frontend, você pode acessar o sistema através do seu navegador:

**URL de Acesso:** `http://localhost:5173`

Você será direcionado para a página de login/registro para começar a usar o **Quick Finance**.

## 5. Estrutura do Projeto

O projeto está organizado em dois módulos principais:

| Módulo | Tecnologia | Porta Padrão | Descrição |
| :--- | :--- | :--- | :--- |
| `qfin-backend` | Java 17, Spring Boot, Maven | 8080 | Lógica de negócios, API REST, persistência de dados e geração de relatórios em PDF. |
| `qfin-frontend` | React, TypeScript, Vite | 5173 | Interface de usuário, Dashboard, formulários de gestão e visualização de dados. |

---
*Guia elaborado por Manus AI.*
