# PowerShell script to build Flutter web application
Write-Host "Building Flutter Web Application (release)..." -ForegroundColor Cyan
Write-Host ""

# Try to find Flutter
$flutterPath = $null

# Check if Flutter is in PATH
try {
    $null = Get-Command flutter -ErrorAction Stop
    Write-Host "Flutter found in PATH" -ForegroundColor Green
    # Current stable (3.35.x) no longer requires/accepts --web-renderer for default HTML renderer.
    flutter build web --release
    exit $LASTEXITCODE
} catch {
    Write-Host "Flutter not in PATH, searching common locations..." -ForegroundColor Yellow
}

# Check common Flutter installation paths
$commonPaths = @(
    "C:\src\flutter\bin\flutter.bat",
    "$env:LOCALAPPDATA\flutter\bin\flutter.bat",
    "$env:USERPROFILE\flutter\bin\flutter.bat",
    "C:\flutter\bin\flutter.bat"
)

foreach ($path in $commonPaths) {
    if (Test-Path $path) {
        $flutterPath = Split-Path $path
        Write-Host "Found Flutter at: $flutterPath" -ForegroundColor Green
        & "$flutterPath\flutter.bat" build web --release
        exit $LASTEXITCODE
    }
}

# If Flutter not found
Write-Host ""
Write-Host "ERROR: Flutter not found!" -ForegroundColor Red
Write-Host ""
Write-Host "Please do one of the following:" -ForegroundColor Yellow
Write-Host "1. Add Flutter to your PATH environment variable"
Write-Host "2. Run this command manually:"
Write-Host "   flutter build web --release" -ForegroundColor Cyan
Write-Host "3. Or specify your Flutter path:"
Write-Host "   C:\path\to\flutter\bin\flutter.bat build web --web-renderer=html" -ForegroundColor Cyan
Write-Host ""
Read-Host "Press Enter to exit"


