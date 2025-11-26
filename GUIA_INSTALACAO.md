# Guia de Instalação e Execução - Quick Finance

## Pré-requisitos

### Backend
- Java 17 ou superior
- Maven 3.8+
- PostgreSQL 13+ ou MySQL 8+
- IDE (IntelliJ IDEA, Eclipse, VS Code com extensões Java)

### Frontend
- Node.js 18+ 
- npm ou yarn
- Navegador moderno (Chrome, Firefox, Edge, Safari)

---

## 1. Configuração do Banco de Dados

### PostgreSQL
```sql
-- Criar banco de dados
CREATE DATABASE qfin_db;

-- Criar usuário (opcional)
CREATE USER qfin_user WITH PASSWORD 'sua_senha_aqui';
GRANT ALL PRIVILEGES ON DATABASE qfin_db TO qfin_user;
```

### MySQL
```sql
-- Criar banco de dados
CREATE DATABASE qfin_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;

-- Criar usuário (opcional)
CREATE USER 'qfin_user'@'localhost' IDENTIFIED BY 'sua_senha_aqui';
GRANT ALL PRIVILEGES ON qfin_db.* TO 'qfin_user'@'localhost';
FLUSH PRIVILEGES;
```

---

## 2. Configuração do Backend

### Passo 1: Navegar para o diretório do backend
```bash
cd Projeto-Quick-Finnance/qfin-backend/qfin-backend
```

### Passo 2: Configurar application.properties
Edite o arquivo `src/main/resources/application.properties`:

```properties
# Configuração do servidor
server.port=8080

# Configuração do banco de dados (PostgreSQL)
spring.datasource.url=jdbc:postgresql://localhost:5432/qfin_db
spring.datasource.username=qfin_user
spring.datasource.password=sua_senha_aqui
spring.datasource.driver-class-name=org.postgresql.Driver

# OU para MySQL, use:
# spring.datasource.url=jdbc:mysql://localhost:3306/qfin_db
# spring.datasource.username=qfin_user
# spring.datasource.password=sua_senha_aqui
# spring.datasource.driver-class-name=com.mysql.cj.jdbc.Driver

# JPA/Hibernate
spring.jpa.hibernate.ddl-auto=update
spring.jpa.show-sql=true
spring.jpa.properties.hibernate.format_sql=true
spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.PostgreSQLDialect
# Para MySQL: spring.jpa.properties.hibernate.dialect=org.hibernate.dialect.MySQL8Dialect

# JWT Configuration
jwt.secret=sua_chave_secreta_jwt_muito_longa_e_segura_aqui_com_pelo_menos_256_bits
jwt.expiration=86400000

# CORS Configuration
cors.allowed-origins=http://localhost:5173,http://localhost:3000
```

### Passo 3: Instalar dependências e compilar
```bash
mvn clean install
```

### Passo 4: Executar o backend
```bash
mvn spring-boot:run
```

O backend estará disponível em: `http://localhost:8080`

---

## 3. Configuração do Frontend

### Passo 1: Navegar para o diretório do frontend
```bash
cd Projeto-Quick-Finnance/qfin-frontend
```

### Passo 2: Instalar dependências
```bash
npm install
```

### Passo 3: Configurar variáveis de ambiente
Crie um arquivo `.env` na raiz do diretório `qfin-frontend`:

```env
VITE_API_URL=http://localhost:8080/api
```

### Passo 4: Executar o frontend
```bash
npm run dev
```

O frontend estará disponível em: `http://localhost:5173`

---

## 4. Primeiro Acesso

### Criar Usuário
1. Acesse `http://localhost:5173`
2. Clique em "Registrar" ou "Criar Conta"
3. Preencha os dados:
   - Nome completo
   - Email
   - Senha (mínimo 6 caracteres)
4. Clique em "Cadastrar"

### Fazer Login
1. Após o cadastro, você será redirecionado para a página de login
2. Digite seu email e senha
3. Clique em "Entrar"

---

## 5. Estrutura do Projeto

```
Projeto-Quick-Finnance/
├── qfin-backend/
│   └── qfin-backend/
│       ├── src/
│       │   ├── main/
│       │   │   ├── java/com/qfin/qfinbackend/
│       │   │   │   ├── config/          # Configurações (CORS, Security, JWT)
│       │   │   │   ├── controller/      # Controllers REST
│       │   │   │   ├── model/           # Entidades JPA
│       │   │   │   ├── repository/      # Repositórios JPA
│       │   │   │   ├── service/         # Lógica de negócio
│       │   │   │   └── QfinBackendApplication.java
│       │   │   └── resources/
│       │   │       └── application.properties
│       │   └── test/
│       └── pom.xml
│
├── qfin-frontend/
│   ├── src/
│   │   ├── components/       # Componentes React reutilizáveis
│   │   ├── config/           # Configurações da API
│   │   ├── contexts/         # Contextos React (Auth)
│   │   ├── pages/            # Páginas da aplicação
│   │   ├── services/         # Serviços de API
│   │   ├── styles/           # Estilos globais
│   │   ├── types/            # Tipos TypeScript
│   │   ├── App.tsx           # Componente principal
│   │   └── main.tsx          # Ponto de entrada
│   ├── public/
│   ├── index.html
│   ├── package.json
│   ├── tsconfig.json
│   ├── vite.config.ts
│   └── tailwind.config.js
│
├── CORRECOES_E_MELHORIAS.md
└── GUIA_INSTALACAO.md
```

---

## 6. Comandos Úteis

### Backend

```bash
# Compilar o projeto
mvn clean compile

# Executar testes
mvn test

# Gerar JAR executável
mvn clean package

# Executar JAR
java -jar target/qfin-backend-0.0.1-SNAPSHOT.jar

# Limpar build
mvn clean
```

### Frontend

```bash
# Instalar dependências
npm install

# Executar em modo desenvolvimento
npm run dev

# Compilar para produção
npm run build

# Visualizar build de produção
npm run preview

# Verificar tipos TypeScript
npm run type-check

# Limpar cache
rm -rf node_modules package-lock.json
npm install
```

---

## 7. Solução de Problemas Comuns

### Erro de Conexão com Banco de Dados
**Problema:** `Connection refused` ou `Access denied`

**Solução:**
1. Verifique se o PostgreSQL/MySQL está rodando
2. Confirme as credenciais no `application.properties`
3. Teste a conexão manualmente:
   ```bash
   # PostgreSQL
   psql -U qfin_user -d qfin_db -h localhost
   
   # MySQL
   mysql -u qfin_user -p qfin_db
   ```

### Erro de CORS no Frontend
**Problema:** `CORS policy: No 'Access-Control-Allow-Origin' header`

**Solução:**
1. Verifique a configuração CORS no backend (`CorsConfig.java`)
2. Confirme que a URL do frontend está na lista de origens permitidas
3. Reinicie o backend após alterações

### Erro 401 Unauthorized
**Problema:** Requisições retornam erro 401

**Solução:**
1. Verifique se o token JWT está sendo enviado corretamente
2. Confirme que o token não expirou
3. Faça logout e login novamente
4. Limpe o localStorage do navegador

### Erro ao Gerar Relatórios PDF
**Problema:** Erro ao baixar relatórios em PDF

**Solução:**
1. Verifique se as datas estão no formato correto (YYYY-MM-DD)
2. Confirme que existem dados no período selecionado
3. Verifique os logs do backend para erros específicos
4. Confirme que a biblioteca iText está no classpath

### Frontend não carrega após npm install
**Problema:** Erro ao executar `npm run dev`

**Solução:**
```bash
# Limpar cache e reinstalar
rm -rf node_modules package-lock.json
npm cache clean --force
npm install

# Se o problema persistir, tente com yarn
npm install -g yarn
yarn install
yarn dev
```

---

## 8. Portas Padrão

| Serviço | Porta | URL |
|---------|-------|-----|
| Backend (Spring Boot) | 8080 | http://localhost:8080 |
| Frontend (Vite) | 5173 | http://localhost:5173 |
| PostgreSQL | 5432 | localhost:5432 |
| MySQL | 3306 | localhost:3306 |

---

## 9. Variáveis de Ambiente

### Backend (application.properties)
- `server.port` - Porta do servidor
- `spring.datasource.url` - URL do banco de dados
- `spring.datasource.username` - Usuário do banco
- `spring.datasource.password` - Senha do banco
- `jwt.secret` - Chave secreta JWT
- `jwt.expiration` - Tempo de expiração do token (ms)

### Frontend (.env)
- `VITE_API_URL` - URL base da API do backend

---

## 10. Build para Produção

### Backend
```bash
# Gerar JAR
cd qfin-backend/qfin-backend
mvn clean package -DskipTests

# O arquivo JAR estará em:
# target/qfin-backend-0.0.1-SNAPSHOT.jar

# Executar em produção
java -jar target/qfin-backend-0.0.1-SNAPSHOT.jar
```

### Frontend
```bash
# Gerar build de produção
cd qfin-frontend
npm run build

# Os arquivos estarão em:
# dist/

# Para servir os arquivos estáticos, use um servidor web como:
# - Nginx
# - Apache
# - Vercel
# - Netlify
```

---

## 11. Configuração de Produção

### Backend
1. Altere `spring.jpa.hibernate.ddl-auto=validate` em produção
2. Use variáveis de ambiente para credenciais sensíveis
3. Configure SSL/TLS
4. Use um servidor de aplicação (Tomcat, Wildfly)
5. Configure logging adequado

### Frontend
1. Configure a URL da API de produção no `.env.production`
2. Habilite HTTPS
3. Configure CDN para assets estáticos
4. Otimize imagens e recursos
5. Configure cache adequado

---

## 12. Suporte

Para problemas ou dúvidas:
1. Consulte a documentação do projeto
2. Verifique os logs do backend e frontend
3. Revise o arquivo `CORRECOES_E_MELHORIAS.md`
4. Entre em contato com a equipe de desenvolvimento

---

**Última atualização:** 03/11/2025  
**Versão:** 1.1.0
