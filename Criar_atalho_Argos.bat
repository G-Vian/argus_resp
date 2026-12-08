@echo off
rem ===========================================================================
rem  Cria na Area de Trabalho um atalho "Argos" com o icone do Argos.
rem  Deixe este arquivo na MESMA pasta do Argos.bat e do argos.ico
rem  e de dois cliques nele. So precisa rodar uma vez.
rem ===========================================================================
setlocal
set "PASTA=%~dp0"
if not exist "%PASTA%Argos.bat" (
  echo Nao encontrei o Argos.bat nesta pasta: %PASTA%
  pause
  exit /b 1
)
if not exist "%PASTA%argos.ico" (
  echo Nao encontrei o argos.ico nesta pasta: %PASTA%
  pause
  exit /b 1
)

rem O icone vai tambem para uma pasta local, para aparecer mesmo com o X: desconectado
set "ICONES=%LOCALAPPDATA%\Argos"
if not exist "%ICONES%" mkdir "%ICONES%"
copy /y "%PASTA%argos.ico" "%ICONES%\argos.ico" >nul

rem O atalho abre o Argos.bat pelo cmd: assim ele tambem pode ser fixado na barra de tarefas
powershell -NoProfile -ExecutionPolicy Bypass -Command "$p='%PASTA%'; $alvo=$p+'Argos.bat'; $ico='%ICONES%\argos.ico'; $d=[Environment]::GetFolderPath('Desktop'); $s=(New-Object -ComObject WScript.Shell).CreateShortcut((Join-Path $d 'Argos.lnk')); $s.TargetPath=$env:ComSpec; $s.Arguments='/c '+[char]34+$alvo+[char]34; $s.WorkingDirectory=$p.TrimEnd('\'); $s.IconLocation=$ico+',0'; $s.Description='Argos - acompanhamento semanal das fichas de meningite'; $s.Save()"

if errorlevel 1 (
  echo.
  echo Nao consegui criar o atalho. Faca a mao: botao direito no Argos.bat ^> Enviar para ^> Area de trabalho;
  echo depois botao direito no atalho ^> Propriedades ^> Alterar icone ^> Procurar ^> argos.ico
) else (
  echo.
  echo Pronto: atalho "Argos" criado na Area de Trabalho.
  echo Para fixar na barra de tarefas: botao direito no atalho ^> Fixar na barra de tarefas.
)
pause
