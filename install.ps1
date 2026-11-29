<#
  OpenCode + Memory + REA installer for Windows
  -----------------------------------------------
  This script installs everything on THIS computer using the official
  public install commands. It does not copy settings from any other PC.

  How to run:
    powershell -ExecutionPolicy Bypass -File .\install.ps1
#>

[CmdletBinding()]
param(
    # Use this switch if you want to skip the large Ghidra download.
    [switch]$SkipGhidra
)

# Keep going if one step has a problem; we report everything at the end.
$ErrorActionPreference = 'Continue'

$failures = [System.Collections.Generic.List[string]]::new()

function Write-Step {
    param([int]$Number, [string]$Title)
    Write-Host ""
    Write-Host "========================================================" -ForegroundColor DarkGray
    Write-Host " STEP $Number : $Title" -ForegroundColor Cyan
    Write-Host "========================================================" -ForegroundColor DarkGray
}

function Write-Ok   { param([string]$m) Write-Host "  [OK]   $m" -ForegroundColor Green }
function Write-Warn { param([string]$m) Write-Host "  [WARN] $m" -ForegroundColor Yellow }
function Write-Fail {
    param([string]$m, [string]$step)
    Write-Host "  [FAIL] $m" -ForegroundColor Red
    $script:failures.Add("$step - $m")
}

function Test-Command {
    param([string]$Name)
    return [bool](Get-Command $Name -ErrorAction SilentlyContinue)
}

function Refresh-Path {
    # Programs installed during this script are not yet visible in this window.
    # Rebuild PATH from the registry so the rest of the script can find them.
    $machine = [Environment]::GetEnvironmentVariable('Path', 'Machine')
    $user    = [Environment]::GetEnvironmentVariable('Path', 'User')
    $env:Path = "$machine;$user"
    foreach ($dir in @('C:\Program Files\nodejs', "$env:APPDATA\npm")) {
        if ((Test-Path $dir) -and ($env:Path -notlike "*$dir*")) {
            $env:Path = "$env:Path;$dir"
        }
    }
}

function Get-NodeVersion {
    if (-not (Test-Command 'node')) { return $null }
    $raw = & node --version 2>$null
    if ([string]::IsNullOrWhiteSpace($raw)) { return $null }
    try { return [version]($raw.Trim().TrimStart('v')) } catch { return $null }
}

function Test-NodeAcceptable {
    param([version]$Version)
    if (-not $Version) { return $false }
    if ($Version.Major -gt 26) { return $true }
    if ($Version.Major -eq 26) { return $Version.Minor -ge 12 }
    if ($Version.Major -eq 24) { return $Version.Minor -ge 22 }
    if ($Version.Major -eq 22) { return $Version.Minor -ge 23 }
    return $false
}

function Find-Opencode {
    # Prefer the .cmd wrapper: it is not affected by PowerShell execution policy.
    $candidate = Join-Path $env:APPDATA 'npm\opencode.cmd'
    if (Test-Path $candidate) { return $candidate }
    if (Test-Command 'opencode.cmd') { return 'opencode.cmd' }
    return 'opencode'
}

function Find-JavaHome {
    if ($env:JAVA_HOME -and (Test-Path (Join-Path $env:JAVA_HOME 'bin\java.exe'))) {
        return $env:JAVA_HOME
    }
    $roots = @(
        'C:\Program Files\Amazon Corretto',
        'C:\Program Files\Eclipse Adoptium',
        'C:\Program Files\Microsoft',
        'C:\Program Files\Java'
    )
    foreach ($root in $roots) {
        if (-not (Test-Path $root)) { continue }
        $candidates = Get-ChildItem -Path $root -Directory -ErrorAction SilentlyContinue |
            Where-Object { Test-Path (Join-Path $_.FullName 'bin\java.exe') } |
            Sort-Object Name -Descending
        if ($candidates) { return $candidates[0].FullName }
    }
    return $null
}

Write-Host ""
Write-Host "OpenCode + Memory + REA installer for Windows" -ForegroundColor Cyan
Write-Host "This computer only. Official download sources only." -ForegroundColor DarkGray
Write-Host "The Ghidra download is about 550 MB and takes a few minutes." -ForegroundColor DarkGray
Write-Host ""

# ---------------------------------------------------------------------------
Write-Step 1 "Check the environment"
if ($env:OS -like '*Windows*') {
    Write-Ok "Windows detected."
} else {
    Write-Warn "This script was written for Windows. It may still work, but check the guide."
}
if (-not (Test-Command 'winget')) {
    Write-Warn "winget is not available. Install Node.js and Java manually (see the guide's Troubleshooting section)."
}

# Low-spec detection: older CPUs and small amounts of RAM get lighter defaults.
$ramGB = 0
$cpuCount = 0
try {
    $ramGB = [math]::Round(((Get-CimInstance Win32_OperatingSystem).TotalVisibleMemorySize) / 1MB, 1)
    $cpuCount = (Get-CimInstance Win32_ComputerSystem).NumberOfLogicalProcessors
} catch { }
$isLowSpec = ($ramGB -gt 0 -and $ramGB -lt 8) -or ($cpuCount -gt 0 -and $cpuCount -le 4)
$nodeWingetId = if ($isLowSpec) { 'OpenJS.NodeJS.22' } else { 'OpenJS.NodeJS.LTS' }

if ($ramGB -gt 0) { Write-Ok "Detected RAM: $ramGB GB, logical CPUs: $cpuCount" }
if ($isLowSpec) {
    Write-Warn "Low-spec tuning enabled: Node.js 22 and a smaller Ghidra memory cap will be used."
}

# ---------------------------------------------------------------------------
Write-Step 2 "Install Node.js (the engine used by the installers)"
$nodeVersion = Get-NodeVersion
if (Test-NodeAcceptable $nodeVersion) {
    Write-Ok "Node.js $nodeVersion is already installed and usable."
} else {
    if ($nodeVersion) { Write-Warn "Node.js $nodeVersion is too old; installing a current version." }
    if (Test-Command 'winget') {
        Write-Host "  ... installing $nodeWingetId with winget" -ForegroundColor DarkGray
        & winget install --id $nodeWingetId --exact --accept-source-agreements --accept-package-agreements
        Refresh-Path
        $nodeVersion = Get-NodeVersion
        if ($nodeVersion) { Write-Ok "Node.js $nodeVersion installed." }
        else { Write-Fail "Node.js was not found after installation." "Step 2" }
    } else {
        Write-Fail "Install Node.js from https://nodejs.org (LTS, or version 22 on older PCs), then run this script again." "Step 2"
    }
}

# ---------------------------------------------------------------------------
Write-Step 3 "Install OpenCode"
if (-not (Test-Command 'npm.cmd')) {
    Write-Fail "npm is missing. Node.js may not have installed correctly." "Step 3"
} else {
    Write-Host "  ... downloading OpenCode with npm" -ForegroundColor DarkGray
    & npm.cmd install -g @opencode/cli
    Refresh-Path
    $oc = Find-Opencode
    $ver = & $oc --version 2>$null
    if ($LASTEXITCODE -eq 0 -and $ver) { Write-Ok "OpenCode installed: $ver" }
    else { Write-Fail "OpenCode was installed but could not be started." "Step 3" }
}

# ---------------------------------------------------------------------------
Write-Step 4 "Install the memory plugin"
if (Test-Command 'npm.cmd') {
    Write-Host "  ... adding opencode-mem" -ForegroundColor DarkGray
    $oc = Find-Opencode
    if (Test-Command $oc) {
        & $oc plugin add opencode-mem
        $pluginList = & $oc plugin list 2>&1 | Out-String
        if ($pluginList -match 'opencode-mem') { Write-Ok "Memory plugin installed." }
        else { Write-Warn "Plugin command ran, but 'opencode-mem' was not found in the list." }
    } else {
        Write-Fail "OpenCode is not available, so the plugin could not be added." "Step 4"
    }
} else {
    Write-Fail "npm is missing." "Step 4"
}

# ---------------------------------------------------------------------------
Write-Step 5 "Install Java 25 (needed by Ghidra)"
$javaHome = Find-JavaHome
if ($javaHome) {
    Write-Ok "Java found at: $javaHome"
} else {
    if (Test-Command 'winget') {
        Write-Host "  ... installing Java 25 with winget" -ForegroundColor DarkGray
        & winget install --id Amazon.Corretto.25.JDK --exact --accept-source-agreements --accept-package-agreements
        $javaHome = Find-JavaHome
        if ($javaHome) { Write-Ok "Java installed at: $javaHome" }
        else { Write-Fail "Java was not found after installation." "Step 5" }
    } else {
        Write-Fail "Install JDK 25 from https://aws.amazon.com/corretto/, then run this script again." "Step 5"
    }
}
if ($javaHome) {
    $javaExe = Join-Path $javaHome 'bin\java.exe'
    $javaVer = & $javaExe -version 2>&1 | Out-String
    if ($javaVer -match 'version "25') { Write-Ok "Java reports version 25." }
    else { Write-Warn "Java was found but did not report version 25. Ghidra 12.2 needs Java 25 or newer." }
}

# ---------------------------------------------------------------------------
Write-Step 6 "Install Ghidra 12.2"
$ghidraDir = $null
$defaultDir = 'C:\Tools\ghidra_12.2_PUBLIC'
if (Test-Path (Join-Path $defaultDir 'support\launch.bat')) {
    $ghidraDir = $defaultDir
    Write-Ok "Ghidra is already installed at: $ghidraDir"
} elseif ($SkipGhidra) {
    Write-Warn "Skipped by request (-SkipGhidra)."
} else {
    try {
        Write-Host "  ... looking up the official Ghidra 12.2 download" -ForegroundColor DarkGray
        $release = Invoke-RestMethod -Uri 'https://api.github.com/repos/NationalSecurityAgency/ghidra/releases/tags/Ghidra_12.2_build' -TimeoutSec 30
        $asset = $release.assets | Where-Object { $_.name -like 'ghidra_12.2_PUBLIC*.zip' } | Select-Object -First 1
        if (-not $asset) { throw "No Ghidra 12.2 zip was found in the release assets." }

        $toolsDir = 'C:\Tools'
        if (-not (Test-Path $toolsDir)) { New-Item -ItemType Directory -Path $toolsDir -Force | Out-Null }
        $zipPath = Join-Path $env:TEMP 'ghidra_12.2_PUBLIC.zip'
        Write-Host "  ... downloading $([math]::Round($asset.size / 1MB)) MB from $($asset.browser_download_url)" -ForegroundColor DarkGray
        Invoke-WebRequest -Uri $asset.browser_download_url -OutFile $zipPath -UseBasicParsing -TimeoutSec 0

        Write-Host "  ... extracting (this can take a few minutes)" -ForegroundColor DarkGray
        Expand-Archive -Path $zipPath -DestinationPath $toolsDir -Force
        Remove-Item $zipPath -Force -ErrorAction SilentlyContinue

        $extracted = Get-ChildItem -Path $toolsDir -Directory -Filter 'ghidra_12.2*' | Select-Object -First 1
        if ($extracted -and (Test-Path (Join-Path $extracted.FullName 'support\launch.bat'))) {
            $ghidraDir = $extracted.FullName
            Write-Ok "Ghidra installed at: $ghidraDir"
        } else {
            throw "Extraction finished but Ghidra was not found in $toolsDir."
        }
    } catch {
        Write-Fail "Could not install Ghidra automatically: $($_.Exception.Message)" "Step 6"
        Write-Warn "Download it manually from https://github.com/NationalSecurityAgency/ghidra/releases/tag/Ghidra_12.2_build and extract into C:\Tools"
    }
}

# Cap Ghidra's Java heap on smaller machines so it does not exhaust RAM.
if ($ghidraDir -and $ramGB -gt 0 -and $ramGB -lt 10) {
    $cap = if ($ramGB -lt 6) { '1G' } else { '2G' }
    $existingCap = [Environment]::GetEnvironmentVariable('GHIDRA_MAXMEM', 'User')
    if ($existingCap) {
        Write-Ok "Keeping existing GHIDRA_MAXMEM setting: $existingCap"
    } else {
        [Environment]::SetEnvironmentVariable('GHIDRA_MAXMEM', $cap, 'User')
        $env:GHIDRA_MAXMEM = $cap
        Write-Ok "Capped Ghidra memory at $cap for this PC (restart OpenCode to apply)."
    }
}

# ---------------------------------------------------------------------------
Write-Step 7 "Connect REA to OpenCode (MCP server + skill)"
if (-not (Test-Command 'npx.cmd')) {
    Write-Fail "npx is missing. Node.js may not have installed correctly." "Step 7"
} else {
    if ($ghidraDir) {
        $env:GHIDRA_INSTALL_DIR = $ghidraDir
        Write-Ok "Set GHIDRA_INSTALL_DIR = $ghidraDir"
    } else {
        Write-Warn "Ghidra path unknown; static JavaScript/web analysis will still work."
    }
    if ($javaHome) {
        $env:JAVA_HOME = $javaHome
        Write-Ok "Set JAVA_HOME = $javaHome"
    }

    Write-Host "  ... running the official REA setup for OpenCode" -ForegroundColor DarkGray
    & npx.cmd --yes rea-agents@latest setup --client opencode --yes
    if ($LASTEXITCODE -ne 0) {
        Write-Warn "REA setup exited with code $LASTEXITCODE. Check the messages above."
        Write-Warn "You can retry with: npx --yes rea-agents@latest setup --client opencode --yes"
    } else {
        $oc = Find-Opencode
        $mcpList = & $oc mcp list 2>&1 | Out-String
        if ($mcpList -match 'rea') { Write-Ok "REA is registered with OpenCode." }
        else { Write-Warn "Setup finished, but 'rea' was not visible in 'opencode mcp list'." }
    }
}

# ---------------------------------------------------------------------------
Write-Step 8 "Final check"
Refresh-Path
$oc = Find-Opencode
if (Test-Command $oc) {
    Write-Ok "OpenCode command: $oc"
    & $oc --version
} else {
    Write-Fail "OpenCode command not found. Open a new terminal and try again." "Step 8"
}

$skill = Join-Path $env:USERPROFILE '.agents\skills\reverse-engineer-anything\SKILL.md'
if (Test-Path $skill) { Write-Ok "REA skill installed." }
else { Write-Warn "REA skill not found at the expected location." }

Write-Host ""
if ($failures.Count -eq 0) {
    Write-Host "All steps completed." -ForegroundColor Green
} else {
    Write-Host "Some steps need attention:" -ForegroundColor Yellow
    foreach ($f in $failures) { Write-Host "  - $f" -ForegroundColor Yellow }
}

Write-Host ""
Write-Host "NEXT:" -ForegroundColor Cyan
Write-Host "  1. Open a NEW terminal window."
Write-Host "  2. Run:  opencode auth login"
Write-Host "     (sign in with your own account; free models are also available)"
Write-Host "  3. Run:  opencode"
Write-Host "  4. For a full checkup, run:  powershell -ExecutionPolicy Bypass -File .\verify.ps1"
Write-Host ""
