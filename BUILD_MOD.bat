@echo off
setlocal EnableExtensions EnableDelayedExpansion
title Bilal Katana Builder

echo ==========================================
echo        BILAL KATANA - MOD BUILDER
echo ==========================================
echo.

cd /d "%~dp0"

set "GRADLE_VERSION=8.10"
set "GRADLE_ZIP=gradle-%GRADLE_VERSION%-bin.zip"
set "GRADLE_DIR=gradle-%GRADLE_VERSION%"
set "GRADLE_URL=https://services.gradle.org/distributions/gradle-%GRADLE_VERSION%-bin.zip"

echo [1/5] Checking Java...
where java >nul 2>&1
if errorlevel 1 (
    echo.
    echo ERROR: Java was not found.
    echo Install Java JDK 21, then run this file again.
    echo.
    pause
    exit /b 1
)

for /f "tokens=2 delims=\"" %%A in ('java -version 2^>^&1 ^| findstr /i "version"') do set "JAVA_VER=%%A"
echo Found Java: %JAVA_VER%
echo.

if not exist "%GRADLE_DIR%\bin\gradle.bat" (
    echo [2/5] Downloading Gradle %GRADLE_VERSION%...
    powershell -NoProfile -ExecutionPolicy Bypass -Command ^
      "$ProgressPreference='SilentlyContinue'; Invoke-WebRequest -Uri '%GRADLE_URL%' -OutFile '%GRADLE_ZIP%'"
    if errorlevel 1 (
        echo.
        echo ERROR: Gradle download failed.
        echo Check your internet connection and try again.
        echo.
        pause
        exit /b 1
    )

    echo [3/5] Extracting Gradle...
    powershell -NoProfile -ExecutionPolicy Bypass -Command ^
      "Expand-Archive -Path '%GRADLE_ZIP%' -DestinationPath '.' -Force"
    if errorlevel 1 (
        echo.
        echo ERROR: Could not extract Gradle.
        echo.
        pause
        exit /b 1
    )
) else (
    echo [2/5] Gradle already downloaded.
    echo [3/5] Gradle already extracted.
)

echo.
echo [4/5] Building the mod...
call "%GRADLE_DIR%\bin\gradle.bat" --no-daemon clean build
if errorlevel 1 (
    echo.
    echo ==========================================
    echo BUILD FAILED
    echo ==========================================
    echo Send me a screenshot of the red error text.
    echo.
    pause
    exit /b 1
)

echo.
echo [5/5] Copying the ready JAR to Desktop...

set "DESKTOP=%USERPROFILE%\Desktop"
if not exist "%DESKTOP%" (
    for /f "usebackq delims=" %%D in (`powershell -NoProfile -Command "[Environment]::GetFolderPath('Desktop')"`) do set "DESKTOP=%%D"
)

set "FOUND_JAR="
for %%F in ("build\libs\*.jar") do (
    echo %%~nxF | findstr /i /c:"sources" >nul
    if errorlevel 1 (
        set "FOUND_JAR=%%~fF"
    )
)

if not defined FOUND_JAR (
    echo.
    echo ERROR: Build succeeded, but the game JAR was not found.
    echo Check build\libs manually.
    echo.
    pause
    exit /b 1
)

copy /Y "!FOUND_JAR!" "%DESKTOP%\bilal-katana-1.21.1.jar" >nul

echo.
echo ==========================================
echo SUCCESS!
echo ==========================================
echo Ready file:
echo %DESKTOP%\bilal-katana-1.21.1.jar
echo.
echo Put it into:
echo %%appdata%%\.minecraft\mods
echo.
echo You also need Fabric Loader 1.21.1 and Fabric API.
echo.
pause
