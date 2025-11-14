@echo off
echo Building Flutter Web Application...
echo.

REM Try to find Flutter in common locations
set FLUTTER_PATH=

REM Check if Flutter is in PATH
where flutter >nul 2>&1
if %ERRORLEVEL% EQU 0 (
    echo Flutter found in PATH
    flutter build web --web-renderer=html
    goto :end
)

REM Check common Flutter installation paths
if exist "C:\src\flutter\bin\flutter.bat" (
    set FLUTTER_PATH=C:\src\flutter\bin
    echo Found Flutter at C:\src\flutter
    "%FLUTTER_PATH%\flutter.bat" build web --web-renderer=html
    goto :end
)

if exist "%LOCALAPPDATA%\flutter\bin\flutter.bat" (
    set FLUTTER_PATH=%LOCALAPPDATA%\flutter\bin
    echo Found Flutter at %LOCALAPPDATA%\flutter
    "%FLUTTER_PATH%\flutter.bat" build web --web-renderer=html
    goto :end
)

if exist "%USERPROFILE%\flutter\bin\flutter.bat" (
    set FLUTTER_PATH=%USERPROFILE%\flutter\bin
    echo Found Flutter at %USERPROFILE%\flutter
    "%FLUTTER_PATH%\flutter.bat" build web --web-renderer=html
    goto :end
)

echo.
echo ERROR: Flutter not found!
echo.
echo Please do one of the following:
echo 1. Add Flutter to your PATH environment variable
echo 2. Run this command manually:
echo    flutter build web --web-renderer=html
echo 3. Or specify your Flutter path:
echo    C:\path\to\flutter\bin\flutter.bat build web --web-renderer=html
echo.
pause

:end
if %ERRORLEVEL% EQU 0 (
    echo.
    echo Build completed successfully!
    echo Web files are in the 'build\web' folder
    echo You can serve them using any web server or deploy to hosting.
) else (
    echo.
    echo Build failed. Please check the error messages above.
)
pause


