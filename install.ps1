# Install Spec Kit (native Antigravity integration) + the agy QA layer
# into the current project. Windows PowerShell 7+ recommended.
#
# Usage:
#   .\install.ps1              # in an existing project, or an empty directory
#   .\install.ps1 my-project   # create and initialize a new project directory
$ErrorActionPreference = "Stop"

$ExtRepo = "https://github.com/compnew2006/Spec-Kit-Antigravity-Skills"
$ScriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path

if (-not (Get-Command uv -ErrorAction SilentlyContinue)) {
    Write-Error "uv is required. Install it: https://docs.astral.sh/uv/getting-started/installation/"
}
if (-not (Get-Command specify -ErrorAction SilentlyContinue)) {
    Write-Host "Installing Specify CLI..."
    uv tool install specify-cli
}

if (Test-Path (Join-Path $ScriptDir "extension.yml")) {
    $ExtArgs = @("--dev", $ScriptDir)
} else {
    $ExtArgs = @("agy", "--from", "$ExtRepo/archive/refs/heads/main.zip")
}

if ($args.Count -ge 1) {
    specify init $args[0] --integration agy
    Set-Location $args[0]
} elseif (Test-Path ".specify") {
    if (-not (Test-Path ".agents/skills")) {
        specify integration install agy
    }
} else {
    specify init . --here --integration agy
}

Write-Host "Installing the agy QA layer extension..."
specify extension add @ExtArgs --force

$RuleSrc = Join-Path $ScriptDir "antigravity/rules/speckit-sdd.md"
if (Test-Path $RuleSrc) {
    New-Item -ItemType Directory -Force ".agents/rules" | Out-Null
    Copy-Item $RuleSrc ".agents/rules/speckit-sdd.md" -Force
    Write-Host "Installed .agents/rules/speckit-sdd.md"
}

Write-Host ""
Write-Host "Done. Open this folder in Antigravity and try:"
Write-Host "  /speckit-constitution   establish project principles"
Write-Host "  /speckit-specify        create a feature specification"
Write-Host "  /speckit-agy-status     dashboard of all features"
