@echo off
echo ============================================
echo Atualizando modelo do Gemini no .env
echo ============================================
echo.

cd /d "%~dp0"

if not exist .env (
    echo Arquivo .env nao encontrado!
    pause
    exit /b 1
)

echo.
echo Atualizando GEMINI_MODEL para gemini-pro...

powershell -Command "(Get-Content .env) -replace 'GEMINI_MODEL=gemini-1.5-flash', 'GEMINI_MODEL=gemini-pro' | Set-Content .env"

echo.
echo ============================================
echo Modelo atualizado com sucesso!
echo ============================================
echo.
echo Reinicie o backend para aplicar as mudancas.
echo.
pause

