<#
  Quick checkup for the OpenCode + Memory + REA installation.
  Run with:
    powershell -ExecutionPolicy Bypass -File .\verify.ps1
#>

$ErrorActionPreference = 'Continue'

$pass = 0
$fail = 0

function Check {
    param([string]$Label, [scriptblock]$Test, [string]$Hint)
    $result = & $Test
    if ($result) {
        Write-Host "  [PASS] $Label" -ForegroundColor Green
        $script:pass++
    } else {
        Write-Host "  [FAIL] $Label" -ForegroundColor Red
        if ($Hint) { Write-Host "         $Hint" -ForegroundColor DarkGray }
        $script:fail++
    }
}

function Refresh-Path {
    $machine = [Environment]::GetEnvironmentVariable('Path', 'Machine')
    $user    = [Environment]::GetEnvironmentVariable('Path', 'User')
    $env:Path = "$machine;$user"
    foreach ($dir in @('C:\Program Files\nodejs', "$env:APPDATA\npm")) {
        if ((Test-Path $dir) -and ($env:Path -notlike "*$dir*")) { $env:Path = "$env:Path;$dir" }
    }
}

function Find-Opencode {
    $candidate = Join-Path $env:APPDATA 'npm\opencode.cmd'
    if (Test-Path $candidate) { return $candidate }
    if (Get-Command 'opencode.cmd' -ErrorAction SilentlyContinue) { return 'opencode.cmd' }
    return 'opencode'
}

Refresh-Path

Write-Host ""
Write-Host "OpenCode installation checkup" -ForegroundColor Cyan
Write-Host ""

Check "Node.js is installed" {
    [bool](Get-Command 'node' -ErrorAction SilentlyContinue)
} "Install Node.js LTS from https://nodejs.org"

if (Get-Command 'node' -ErrorAction SilentlyContinue) {
    $nodeVersion = (& node --version 2>$null).Trim()
    Write-Host "         Node.js version: $nodeVersion" -ForegroundColor DarkGray
}

Check "npm is installed" {
    [bool](Get-Command 'npm.cmd' -ErrorAction SilentlyContinue)
} "Reinstall Node.js; npm comes with it"

$oc = Find-Opencode
Check "OpenCode is installed" {
    [bool](Get-Command $oc -ErrorAction SilentlyContinue)
} "Run: npm install -g @opencode/cli"

if (Get-Command $oc -ErrorAction SilentlyContinue) {
    $ver = & $oc --version 2>$null
    Write-Host "         OpenCode version: $ver" -ForegroundColor DarkGray

    Check "Memory plugin is installed" {
        $list = & $oc plugin list 2>&1 | Out-String
        $list -match 'opencode-mem'
    } "Run: opencode plugin add opencode-mem"

    Check "REA MCP server is registered" {
        $list = & $oc mcp list 2>&1 | Out-String
        $list -match 'rea'
    } "Run: npx --yes rea-agents@latest setup --client opencode --yes"
}

Check "Java is installed" {
    [bool](Get-Command 'java' -ErrorAction SilentlyContinue)
} "Install JDK 25 (see the guide)"

if (Get-Command 'java' -ErrorAction SilentlyContinue) {
    $javaVer = (& java -version 2>&1 | Out-String)
    if ($javaVer -match 'version "([0-9]+)') {
        Write-Host "         Java version: $($Matches[1])" -ForegroundColor DarkGray
    }
}

$ghidraPaths = @(
    'C:\Tools\ghidra_12.2_PUBLIC',
    (Join-Path $env:LOCALAPPDATA 'Tools\ghidra_12.2_PUBLIC')
)
# Also honor a path recorded in OpenCode's configuration by REA setup.
$configFile = Join-Path $env:USERPROFILE '.config\opencode\opencode.jsonc'
if (Test-Path $configFile) {
    $configText = Get-Content $configFile -Raw
    $match = [regex]::Match($configText, 'GHIDRA_INSTALL_DIR["'']?\s*:\s*["'']([^"'']+)')
    if ($match.Success) { $ghidraPaths += $match.Groups[1].Value }
}
Check "Ghidra 12.2 is installed" {
    foreach ($p in $ghidraPaths) {
        if ($p -and (Test-Path (Join-Path $p 'support\launch.bat'))) { return $true }
    }
    return $false
} "Download Ghidra 12.2 and extract it into C:\Tools"

Check "REA skill is installed" {
    Test-Path (Join-Path $env:USERPROFILE '.agents\skills\reverse-engineer-anything\SKILL.md')
} "Re-run the REA setup command"

Check "Accounts are connected (informational)" {
    $auth = & $oc auth list 2>&1 | Out-String
    $auth -notmatch '(?i)no (accounts|credentials)|not logged|empty'
} "Run: opencode auth login"

Write-Host ""
Write-Host "Result: $pass passed, $fail failed" -ForegroundColor $(if ($fail -eq 0) { 'Green' } else { 'Yellow' })
Write-Host ""
