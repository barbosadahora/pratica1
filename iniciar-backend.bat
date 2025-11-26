@echo off
echo ========================================
echo Iniciando Backend Quick Finance
echo ========================================
echo.

cd qfin-backend\qfin-backend


### Opção 2: Comandos Manuais

**Backend:**
```bash
cd qfin-backend/qfin-backend
./mvnw.cmd clean install -DskipTests
./mvnw.cmd spring-boot:run
```

**Frontend:**
```bash
cd qfin-frontend
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass
npm install
npm run dev
```

echo Verificando Java...
java -version
echo.

echo Limpando e compilando o projeto...
call mvnw.cmd clean install -DskipTests
echo.

if %ERRORLEVEL% EQU 0 (
    echo Compilacao concluida com sucesso!
    echo.
    echo Iniciando o servidor Spring Boot...
    echo Backend estara disponivel em: http://localhost:8080
    echo Console H2 disponivel em: http://localhost:8080/h2-console
    echo.
    call mvnw.cmd spring-boot:run
) else (
    echo.
    echo ERRO: Falha na compilacao do projeto!
    echo Verifique se o Java 17+ esta instalado corretamente.
    echo.
    pause
)
