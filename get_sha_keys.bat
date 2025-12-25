@echo off
echo ====================================
echo Getting SHA-1 and SHA-256 Keys
echo ====================================
echo.

REM Try to find keytool in common locations
set KEYTOOL_PATH=

REM Check if keytool is in PATH
where keytool >nul 2>&1
if %errorlevel% == 0 (
    set KEYTOOL_PATH=keytool
    goto :run_keytool
)

REM Check Android Studio JBR location
if exist "C:\Program Files\Android\Android Studio\jbr\bin\keytool.exe" (
    set KEYTOOL_PATH="C:\Program Files\Android\Android Studio\jbr\bin\keytool.exe"
    goto :run_keytool
)

REM Check common Java locations
for /d %%i in ("C:\Program Files\Java\jdk*") do (
    if exist "%%i\bin\keytool.exe" (
        set KEYTOOL_PATH="%%i\bin\keytool.exe"
        goto :run_keytool
    )
)

for /d %%i in ("C:\Program Files\Java\jre*") do (
    if exist "%%i\bin\keytool.exe" (
        set KEYTOOL_PATH="%%i\bin\keytool.exe"
        goto :run_keytool
    )
)

echo ERROR: Could not find keytool.exe
echo.
echo Please install Java or add it to your PATH.
echo Common locations:
echo - C:\Program Files\Android\Android Studio\jbr\bin
echo - C:\Program Files\Java\jdk-xx.x.x\bin
echo.
echo Or run this command manually:
echo "C:\Path\To\keytool.exe" -list -v -keystore "%%USERPROFILE%%\.android\debug.keystore" -alias androiddebugkey -storepass android -keypass android
echo.
pause
exit /b 1

:run_keytool
echo Using keytool: %KEYTOOL_PATH%
echo.
echo Getting DEBUG keystore SHA keys...
echo ====================================
echo.

%KEYTOOL_PATH% -list -v -keystore "%USERPROFILE%\.android\debug.keystore" -alias androiddebugkey -storepass android -keypass android

echo.
echo ====================================
echo IMPORTANT: Copy the SHA-1 and SHA-256 values above!
echo You'll need them for Firebase Console.
echo ====================================
echo.
pause
