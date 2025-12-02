@echo off
echo ============================================
echo Atualizando modelo do Groq no .env
echo ============================================
echo.

cd /d "%~dp0"

if not exist .env (
    echo Arquivo .env nao encontrado!
    pause
    exit /b 1
)

echo.
echo Atualizando GROQ_MODEL para llama-3.3-70b-versatile...

powershell -Command "(Get-Content .env) -replace 'GROQ_MODEL=llama-3.1-70b-versatile', 'GROQ_MODEL=llama-3.3-70b-versatile' | Set-Content .env"

echo.
echo ============================================
echo Modelo atualizado com sucesso!
echo ============================================
echo.
echo Modelo atual: llama-3.3-70b-versatile
echo.
echo Reinicie o backend para aplicar as mudancas.
echo.
pause

