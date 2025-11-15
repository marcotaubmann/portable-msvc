#!/bin/bash
# MSVC Portable Environment Setup for Git-Bash
# Usage: source ./msvc-shell.sh  or  . ./msvc-shell.sh

# Get the directory where this script is located
SCRIPT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"
MSVC_ROOT="$SCRIPT_DIR/msvc"

# Convert to Windows path for tools that need it
MSVC_ROOT_WIN=$(cygpath -w "$MSVC_ROOT" 2>/dev/null || echo "$MSVC_ROOT" | sed 's|^/\([a-z]\)/|\1:/|' | sed 's|/|\\|g')

# Set architecture variables
export VSCMD_ARG_HOST_ARCH=x64
export VSCMD_ARG_TGT_ARCH=x64

# Set version variables
export VCToolsVersion=14.50.35717
export WindowsSDKVersion="10.0.26100.0\\"

# Set install directories (Windows paths for MSVC tools)
export VCToolsInstallDir="$MSVC_ROOT_WIN\\VC\\Tools\\MSVC\\14.50.35717\\"
export WindowsSdkBinPath="$MSVC_ROOT_WIN\\Windows Kits\\10\\bin\\"

# Add MSVC and Windows SDK to PATH (Unix-style paths for git-bash)
export PATH="$MSVC_ROOT/VC/Tools/MSVC/14.50.35717/bin/Hostx64/x64:$MSVC_ROOT/Windows Kits/10/bin/10.0.26100.0/x64:$MSVC_ROOT/Windows Kits/10/bin/10.0.26100.0/x64/ucrt:$PATH"

# Set INCLUDE paths (Windows-style paths with semicolons for cl.exe)
export INCLUDE="$MSVC_ROOT_WIN\\VC\\Tools\\MSVC\\14.50.35717\\include;$MSVC_ROOT_WIN\\Windows Kits\\10\\Include\\10.0.26100.0\\ucrt;$MSVC_ROOT_WIN\\Windows Kits\\10\\Include\\10.0.26100.0\\shared;$MSVC_ROOT_WIN\\Windows Kits\\10\\Include\\10.0.26100.0\\um;$MSVC_ROOT_WIN\\Windows Kits\\10\\Include\\10.0.26100.0\\winrt;$MSVC_ROOT_WIN\\Windows Kits\\10\\Include\\10.0.26100.0\\cppwinrt"

# Set LIB paths (Windows-style paths with semicolons for link.exe)
export LIB="$MSVC_ROOT_WIN\\VC\\Tools\\MSVC\\14.50.35717\\lib\\x64;$MSVC_ROOT_WIN\\Windows Kits\\10\\Lib\\10.0.26100.0\\ucrt\\x64;$MSVC_ROOT_WIN\\Windows Kits\\10\\Lib\\10.0.26100.0\\um\\x64"

echo -e "\033[0;32mMSVC Development Environment Configured\033[0m"
echo -e "\033[0;36mMSVC Version: $VCToolsVersion\033[0m"
echo -e "\033[0;36mWindows SDK:  $WindowsSDKVersion\033[0m"
echo ""
echo -e "\033[0;33mAvailable tools: cl, link, lib, nmake, dumpbin, etc.\033[0m"
