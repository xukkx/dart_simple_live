# Windows Build Script for Simple Live App

Write-Host "Starting Windows Build for Simple Live App..." -ForegroundColor Green

# Check if Flutter is installed
if (Get-Command "flutter" -ErrorAction SilentlyContinue) {
    Write-Host "Flutter found."
} else {
    Write-Error "Flutter is not installed or not in PATH. Please install Flutter first."
    exit 1
}

# Clean and Get dependencies
Write-Host "Updating dependencies..."
Push-Location simple_live_core
flutter pub get
Pop-Location

Push-Location simple_live_app
flutter pub get

# Build
Write-Host "Building Release..."
flutter build windows --release

# Check if build was successful
if ($?) {
    Write-Host "Build successful!" -ForegroundColor Green

    # Locate output directory
    $outputDir = ""
    if (Test-Path "build/windows/x64/runner/Release/simple_live_app.exe") {
        $outputDir = "build/windows/x64/runner/Release"
    } elseif (Test-Path "build/windows/runner/Release/simple_live_app.exe") {
        $outputDir = "build/windows/runner/Release"
    } else {
         Write-Warning "Could not locate built executable in standard paths. Please check simple_live_app/build/windows/"
         exit 0
    }

    Write-Host "Build output located at: simple_live_app/$outputDir"

    # Create a 'Release' folder in root and copy content there
    $dest = "../Release"
    if (Test-Path $dest) {
        Remove-Item $dest -Recurse -Force
    }
    New-Item -ItemType Directory -Force -Path $dest | Out-Null
    Copy-Item -Path "$outputDir/*" -Destination $dest -Recurse

    Write-Host "Files copied to root 'Release' folder." -ForegroundColor Cyan
    Write-Host "You can now run 'simple_live_app.exe' from the Release folder."
} else {
    Write-Error "Build failed."
    exit 1
}

Pop-Location
Write-Host "Done."
