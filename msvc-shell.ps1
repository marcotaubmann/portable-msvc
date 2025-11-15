# MSVC Portable Environment Setup for PowerShell
# Usage: . .\msvc-shell.ps1  (note the dot-source operator)

$scriptRoot = $PSScriptRoot
$msvcRoot = Join-Path $scriptRoot "msvc"

# Set architecture variables
$env:VSCMD_ARG_HOST_ARCH = "x64"
$env:VSCMD_ARG_TGT_ARCH = "x64"

# Set version variables
$env:VCToolsVersion = "14.50.35717"
$env:WindowsSDKVersion = "10.0.26100.0\"

# Set install directories
$env:VCToolsInstallDir = "$msvcRoot\VC\Tools\MSVC\14.50.35717\"
$env:WindowsSdkBinPath = "$msvcRoot\Windows Kits\10\bin\"

# Add MSVC and Windows SDK to PATH
$msvcPath = "$msvcRoot\VC\Tools\MSVC\14.50.35717\bin\Hostx64\x64"
$sdkBinPath = "$msvcRoot\Windows Kits\10\bin\10.0.26100.0\x64"
$sdkUcrtPath = "$msvcRoot\Windows Kits\10\bin\10.0.26100.0\x64\ucrt"

$env:PATH = "$msvcPath;$sdkBinPath;$sdkUcrtPath;$env:PATH"

# Set INCLUDE paths
$env:INCLUDE = @(
    "$msvcRoot\VC\Tools\MSVC\14.50.35717\include"
    "$msvcRoot\Windows Kits\10\Include\10.0.26100.0\ucrt"
    "$msvcRoot\Windows Kits\10\Include\10.0.26100.0\shared"
    "$msvcRoot\Windows Kits\10\Include\10.0.26100.0\um"
    "$msvcRoot\Windows Kits\10\Include\10.0.26100.0\winrt"
    "$msvcRoot\Windows Kits\10\Include\10.0.26100.0\cppwinrt"
) -join ";"

# Set LIB paths
$env:LIB = @(
    "$msvcRoot\VC\Tools\MSVC\14.50.35717\lib\x64"
    "$msvcRoot\Windows Kits\10\Lib\10.0.26100.0\ucrt\x64"
    "$msvcRoot\Windows Kits\10\Lib\10.0.26100.0\um\x64"
) -join ";"

Write-Host "MSVC Development Environment Configured" -ForegroundColor Green
Write-Host "MSVC Version: $env:VCToolsVersion" -ForegroundColor Cyan
Write-Host "Windows SDK:  $env:WindowsSDKVersion" -ForegroundColor Cyan
Write-Host ""
Write-Host "Available tools: cl, link, lib, nmake, dumpbin, etc." -ForegroundColor Yellow
