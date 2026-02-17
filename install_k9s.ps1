# 1. Ensure the script runs as Administrator
if (-not ([Security.Principal.WindowsPrincipal][Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)) {
    Write-Error "Please run this script as an Administrator."
    exit
}

# 2. Check if Chocolatey is installed, if not, install it
if (-not (Get-Command choco -ErrorAction SilentlyContinue)) {
    Write-Host "Chocolatey not found. Installing..." -ForegroundColor Cyan
    Set-ExecutionPolicy Bypass -Scope Process -Force
    [System.Net.ServicePointManager]::SecurityProtocol = [System.Net.ServicePointManager]::SecurityProtocol -bor 3072
    Invoke-Expression ((New-Object System.Net.WebClient).DownloadString('https://community.chocolatey.org/install.ps1'))
    
    # Reload environment variables so 'choco' is recognized immediately
    $env:Path = [System.Environment]::GetEnvironmentVariable("Path","Machine") + ";" + [System.Environment]::GetEnvironmentVariable("Path","User")
} else {
    Write-Host "Chocolatey is already installed." -ForegroundColor Green
}

# 3. Install K9s using Chocolatey
Write-Host "Installing K9s..." -ForegroundColor Cyan
choco install k9s -y

# 4. Refresh environment and verify
Write-Host "Refreshing environment..." -ForegroundColor Cyan
if (Get-Command refreshenv -ErrorAction SilentlyContinue) { refreshenv }

if (Get-Command k9s -ErrorAction SilentlyContinue) {
    Write-Host "Successfully installed! Launching K9s..." -ForegroundColor Green
    k9s
} else {
    Write-Warning "K9s installed but not found in PATH. Please restart your terminal and type 'k9s'."
}

