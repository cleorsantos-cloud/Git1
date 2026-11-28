@echo off
REM Mantem o Claude Remote Control rodando neste PC.
REM Coloque este arquivo na pasta onde voce trabalha e de dois cliques.
REM Se a conexao cair e o processo fechar, ele reabre sozinho em 10 segundos.
title Claude Remote Control
cd /d "%~dp0"

echo Atualizando o Claude Code...
call claude update

:loop
echo.
echo [%date% %time%] Iniciando Remote Control na pasta %cd%
call claude remote-control
echo.
echo [%date% %time%] Remote Control encerrou. Reiniciando em 10 segundos...
echo [%date% %time%] queda>> "%~dp0remote-control-quedas.log"
echo Para parar de vez, feche esta janela.
timeout /t 10 /nobreak >nul
goto loop
