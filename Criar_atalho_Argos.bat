@echo off
rem ===========================================================================
rem  Cria na Area de Trabalho um atalho "Argos" com o icone do Argos.
rem
rem  Pode ficar em QUALQUER pasta (Downloads, Area de Trabalho...), junto
rem  com o argos.ico. De dois cliques nele; so precisa rodar uma vez.
rem
rem  Qual Argos o atalho abre (Argos.bat ou Argus.bat):
rem   1. o desta mesma pasta, se houver;
rem   2. senao, o da pasta oficial (PADRAO, abaixo).
rem ===========================================================================
setlocal
set "PADRAO=X:\CCD\CVE\RESPIRATORIAS\02_MENINGITE\4_base_acompanhamentos\argos\"
set "AQUI=%~dp0"

set "PASTA=%AQUI%"
set "NOME=Argos.bat"
if exist "%PASTA%%NOME%" goto achou
set "NOME=Argus.bat"
if exist "%PASTA%%NOME%" goto achou
set "PASTA=%PADRAO%"
set "NOME=Argos.bat"
if exist "%PASTA%%NOME%" goto achou
set "NOME=Argus.bat"
if exist "%PASTA%%NOME%" goto achou
echo Nao encontrei o Argos.bat nesta pasta nem na pasta oficial:
echo   %PADRAO%
echo Arquivos .bat que existem la:
dir /b "%PADRAO%*.bat" 2>nul
echo Confira se a unidade X: esta conectada. Se o .bat do Argos tiver outro nome,
echo avise para ajustar este script.
pause
exit /b 1

:achou
echo O atalho vai abrir: %PASTA%%NOME%

set "ICONES=%LOCALAPPDATA%\Argos"
if not exist "%ICONES%" mkdir "%ICONES%"
set "ICO=%AQUI%argos.ico"
if not exist "%ICO%" set "ICO=%PASTA%argos.ico"
if exist "%ICO%" copy /y "%ICO%" "%ICONES%\argos.ico" >nul
if not exist "%ICONES%\argos.ico" echo Aviso: nao achei o argos.ico; o atalho fica com o icone padrao do Windows.

powershell -NoProfile -ExecutionPolicy Bypass -Command "$p='%PASTA%'; $alvo=$p+'%NOME%'; $ico='%ICONES%\argos.ico'; $d=[Environment]::GetFolderPath('Desktop'); $s=(New-Object -ComObject WScript.Shell).CreateShortcut((Join-Path $d 'Argos.lnk')); $s.TargetPath=$env:ComSpec; $s.Arguments='/c '+[char]34+$alvo+[char]34; $s.WorkingDirectory=$p.TrimEnd('\'); if (Test-Path $ico) { $s.IconLocation=$ico+',0' }; $s.Description='Argos - acompanhamento semanal das fichas de meningite'; $s.Save()"
if errorlevel 1 goto falhou

echo.
echo Pronto: atalho "Argos" criado na Area de Trabalho.
echo Para fixar na barra de tarefas: botao direito no atalho ^> Fixar na barra de tarefas.
pause
exit /b 0

:falhou
echo.
echo Nao consegui criar o atalho. Faca a mao: botao direito na Area de Trabalho ^> Novo ^> Atalho;
echo no local, cole:  cmd.exe /c "%PASTA%%NOME%"
echo depois: botao direito no atalho ^> Propriedades ^> Alterar icone ^> %ICONES%\argos.ico
pause
exit /b 1
