@echo off
setlocal enabledelayedexpansion

echo ================================================
echo   Maven Automatic Installation Script
echo ================================================
echo.

REM Check if running as Administrator
net session >nul 2>&1
if %errorLevel% neq 0 (
    echo ERROR: This script requires Administrator privileges!
    echo.
    echo Please right-click and select "Run as Administrator"
    echo.
    pause
    exit /b 1
)

echo [1/6] Checking Java installation...
java -version >nul 2>&1
if %errorLevel% neq 0 (
    echo ERROR: Java is not installed!
    echo Please install Java 17+ first from: https://adoptium.net/
    pause
    exit /b 1
)
echo ✓ Java is installed
echo.

REM Set Maven version
set MAVEN_VERSION=3.9.6
set MAVEN_FOLDER=apache-maven-%MAVEN_VERSION%
set INSTALL_DIR=C:\Program Files\Apache
set MAVEN_HOME=%INSTALL_DIR%\%MAVEN_FOLDER%

echo [2/6] Creating installation directory...
if not exist "%INSTALL_DIR%" (
    mkdir "%INSTALL_DIR%"
)
echo ✓ Directory created: %INSTALL_DIR%
echo.

echo [3/6] Downloading Maven %MAVEN_VERSION%...
echo This may take a few minutes...
set DOWNLOAD_URL=https://dlcdn.apache.org/maven/maven-3/%MAVEN_VERSION%/binaries/%MAVEN_FOLDER%-bin.zip
set DOWNLOAD_FILE=%TEMP%\maven.zip

powershell -Command "& {[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12; Invoke-WebRequest -Uri '%DOWNLOAD_URL%' -OutFile '%DOWNLOAD_FILE%'}"

if not exist "%DOWNLOAD_FILE%" (
    echo ERROR: Download failed!
    echo Please check your internet connection and try again.
    pause
    exit /b 1
)
echo ✓ Maven downloaded successfully
echo.

echo [4/6] Extracting Maven...
powershell -Command "Expand-Archive -Path '%DOWNLOAD_FILE%' -DestinationPath '%INSTALL_DIR%' -Force"
if %errorLevel% neq 0 (
    echo ERROR: Extraction failed!
    pause
    exit /b 1
)
echo ✓ Maven extracted to: %MAVEN_HOME%
echo.

echo [5/6] Setting environment variables...
REM Set MAVEN_HOME
setx MAVEN_HOME "%MAVEN_HOME%" /M >nul 2>&1
echo ✓ MAVEN_HOME set to: %MAVEN_HOME%

REM Add to PATH
for /f "tokens=2*" %%a in ('reg query "HKLM\SYSTEM\CurrentControlSet\Control\Session Manager\Environment" /v Path') do set CURRENT_PATH=%%b
echo !CURRENT_PATH! | findstr /C:"%MAVEN_HOME%\bin" >nul
if errorlevel 1 (
    setx PATH "!CURRENT_PATH!;%MAVEN_HOME%\bin" /M >nul 2>&1
    echo ✓ Maven added to PATH
) else (
    echo ✓ Maven already in PATH
)
echo.

echo [6/6] Cleaning up temporary files...
del "%DOWNLOAD_FILE%" >nul 2>&1
echo ✓ Cleanup complete
echo.

echo ================================================
echo   Maven Installation Complete!
echo ================================================
echo.
echo IMPORTANT: Close this window and open a NEW Command Prompt
echo Then verify installation with: mvn -version
echo.
echo Installation Details:
echo   Maven Version: %MAVEN_VERSION%
echo   Install Location: %MAVEN_HOME%
echo   Maven Bin: %MAVEN_HOME%\bin
echo.
pause