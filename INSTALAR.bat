@echo off
chcp 65001 >nul
title Respira Belleza - Instalacion / Actualizacion
cd /d "%~dp0"
echo.
echo  ===============================================
echo    RESPIRA BELLEZA - Instalacion del sistema
echo    (volver a ejecutarlo = actualizar)
echo  ===============================================
REM Configuracion del Maven Wrapper (descarga Maven automaticamente)
if not exist ".mvn\wrapper\maven-wrapper.properties" (
  mkdir ".mvn\wrapper" 2>nul
  > ".mvn\wrapper\maven-wrapper.properties" (
    echo wrapperVersion=3.3.4
    echo distributionType=only-script
    echo distributionUrl=https://repo.maven.apache.org/maven2/org/apache/maven/apache-maven/3.9.11/apache-maven-3.9.11-bin.zip
  )
)
powershell -NoProfile -ExecutionPolicy Bypass -File "%~dp0scripts\instalar.ps1"
if errorlevel 1 (
  echo.
  pause
  exit /b 1
)
call "%~dp0INICIAR.bat"
