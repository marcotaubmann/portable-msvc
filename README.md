# Portable MSVC

A standalone, portable installation of Microsoft Visual C++ (MSVC) compiler toolchain and Windows SDK without requiring Visual Studio installation.

## Features

- 🚀 **No Visual Studio required** - Download only the compiler toolchain
- 📦 **Portable** - Self-contained installation, easily movable
- 🔧 **Multi-shell support** - Works with PowerShell, Bash (Git-Bash), and CMD
- ⚡ **Automated setup** - One-command installation and configuration
- 🔄 **Retry logic** - Robust downloads with automatic retry on network failures
- 🎯 **Minimal footprint** - Only downloads what you need

## Requirements

- Python 3.6+ (for downloading MSVC components)
- Windows 10/11
- ~3-5 GB disk space

## Quick Start

### Automated Setup (Recommended)

Run the setup script to download MSVC and configure your shell environments:

```powershell
.\setup.ps1
```

This will:
1. Download and install MSVC toolchain and Windows SDK
2. Add `Enable-MSVC` function to your PowerShell profile
3. Add `enable-msvc` function to your Bash profile

### Manual Setup

If you prefer manual control:

```powershell
# 1. Download MSVC
python portable-msvc.py

# 2. For PowerShell only
.\setup.ps1 -SkipDownload -SkipBash

# 3. For Bash only
.\setup.ps1 -SkipDownload -SkipPowerShell
```

## Usage

### PowerShell

```powershell
# Enable MSVC environment (after running setup.ps1)
Enable-MSVC

# Or manually
. .\msvc-shell.ps1

# Compile a program
cl hello.c
```

### Git-Bash

```bash
# Enable MSVC environment (after running setup.ps1)
enable-msvc

# Or manually
source ./msvc-shell.sh

# Compile a program
cl hello.c
```

### Command Prompt (CMD)

```batch
cd msvc
setup_x64.bat

rem Compile a program
cl hello.c
```

## Project Structure

```
portable-msvc/
├── portable-msvc.py      # Main download script
├── setup.ps1             # Automated setup script
├── msvc-shell.ps1        # PowerShell environment setup
├── msvc-shell.sh         # Bash environment setup
├── msvc/                 # MSVC installation directory
│   ├── setup_x64.bat     # Batch environment setup
│   ├── VC/               # Visual C++ compiler and tools
│   └── Windows Kits/     # Windows SDK headers and libraries
└── downloads/            # Temporary download cache
```

## Advanced Usage

### Custom MSVC/SDK Versions

```powershell
# Show available versions
python portable-msvc.py --show-versions

# Download specific versions
python portable-msvc.py --msvc-version 14.40 --sdk-version 26100
```

### Different Architectures

```powershell
# Specify host and target architectures
python portable-msvc.py --host x64 --target x64,x86,arm64
```

### Accept License Automatically

```powershell
python portable-msvc.py --accept-license
```

## Troubleshooting

### Network Errors During Download

The script includes automatic retry logic with exponential backoff. If downloads still fail:

```powershell
# Run again - already downloaded files will be skipped
python portable-msvc.py
```

### SSL Certificate Errors

If you encounter SSL certificate verification errors:

```powershell
# Install certifi package
pip install certifi

# Run the script again
python portable-msvc.py
```

### PowerShell Execution Policy

If you can't run `.ps1` scripts:

```powershell
# Check current policy
Get-ExecutionPolicy

# Set policy for current user (recommended)
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### Bash Profile Not Loading

For Git-Bash, ensure your profile is being sourced:

```bash
# Check if .bash_profile exists and has the function
cat ~/.bash_profile

# Manually reload
source ~/.bash_profile
```

## Environment Variables Set

When you enable the MSVC environment, these variables are configured:

- `PATH` - Compiler and SDK tools
- `INCLUDE` - Header file search paths
- `LIB` - Library search paths
- `VCToolsVersion` - MSVC version
- `WindowsSDKVersion` - Windows SDK version

## Examples

### Compile a Simple C Program

```c
// hello.c
#include <stdio.h>
int main() {
    printf("Hello from MSVC!\n");
    return 0;
}
```

**PowerShell:**
```powershell
Enable-MSVC
cl hello.c
.\hello.exe
```

**Bash:**
```bash
enable-msvc
cl hello.c
./hello.exe
```

### Compile with Optimizations

```bash
cl /O2 /W4 program.c
```

### Link Multiple Files

```bash
cl main.c utils.c -o program.exe
```

## Uninstallation

To remove MSVC:

```powershell
# 1. Delete the installation
Remove-Item -Recurse msvc, downloads

# 2. Remove from PowerShell profile
# Edit $PROFILE and remove the Enable-MSVC function

# 3. Remove from Bash profile
# Edit ~/.bash_profile and remove the enable-msvc function
```

## Credits

Based on the [portable-msvc](https://gist.github.com/mmozeiko/7f3162ec2988e81e56d5c4e22cde9977) project by Mārtiņš Možeiko.

Enhanced with:
- Robust retry logic for network failures
- Multi-shell support (PowerShell, Bash, CMD)
- Automated setup and profile configuration
- Improved error handling and user feedback

Developed with assistance from [Claude Code](https://claude.com/claude-code), an AI-powered development tool by Anthropic.

## License

This project respects the [Visual Studio Build Tools License](https://go.microsoft.com/fwlink/?LinkId=2327714). By using this tool, you accept the Microsoft Visual Studio license terms.

---

**Note:** This is a development tool for building Windows applications. The downloaded MSVC toolchain is subject to Microsoft's licensing terms.
