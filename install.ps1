<#
.SYNOPSIS
  OmniGate AI — One-Line PowerShell Installer

.DESCRIPTION
  Downloads and installs OmniGate AI governance files into any project directory.

.PARAMETER TargetDir
  Target project directory. Default: current directory (.)

.PARAMETER Assistant
  AI assistant adapter (antigravity, claude, cursor, windsurf, copilot, codex, aider, continue). Default: antigravity.

.EXAMPLE
  npx omnigate-ai --assistant antigravity
  OR
  Invoke-RestMethod -Uri "https://raw.githubusercontent.com/YOUR_USERNAME/universal-ai-gateway-kit/main/install.ps1" -OutFile "$env:TEMP\install.ps1"; & "$env:TEMP\install.ps1" -TargetDir "." -Assistant antigravity
#>
param(
  [string]$TargetDir = ".",
  [string]$Assistant = ""
)

$ErrorActionPreference = "Stop"
$RawBase = "https://raw.githubusercontent.com/oznerta/universal-ai-gateway-kit/main"

if (-not (Test-Path $TargetDir)) {
  New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null
}
$TargetDir = (Resolve-Path $TargetDir).Path

if ([string]::IsNullOrEmpty($Assistant)) {
  Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
  Write-Host "  OmniGate AI — Select your AI Assistant" -ForegroundColor Cyan
  Write-Host "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━" -ForegroundColor Cyan
  Write-Host "  1) Antigravity / Gemini"
  Write-Host "  2) Claude Code"
  Write-Host "  3) Cursor"
  Write-Host "  4) Windsurf"
  Write-Host "  5) GitHub Copilot"
  Write-Host "  6) OpenAI Codex CLI"
  Write-Host "  7) Aider"
  Write-Host "  8) Continue.dev"
  Write-Host ""
  
  $choice = Read-Host "Select assistant (1-8)"
  switch ($choice) {
    "1" { $Assistant = "antigravity" }
    "2" { $Assistant = "claude" }
    "3" { $Assistant = "cursor" }
    "4" { $Assistant = "windsurf" }
    "5" { $Assistant = "copilot" }
    "6" { $Assistant = "codex" }
    "7" { $Assistant = "aider" }
    "8" { $Assistant = "continue" }
    default {
      Write-Host "Invalid choice, defaulting to antigravity." -ForegroundColor Yellow
      $Assistant = "antigravity"
    }
  }
}

Write-Host ""
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "  OmniGate AI -- Installing to: $TargetDir" -ForegroundColor Cyan
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host ""

$ScriptDir = $PSScriptRoot

function Fetch-GatewayFile {
  param([string]$RelPath, [string]$DestRelPath = $RelPath)

  $DestPath = Join-Path $TargetDir $DestRelPath
  $DestDir = Split-Path -Parent $DestPath
  if (-not (Test-Path $DestDir)) { New-Item -ItemType Directory -Path $DestDir -Force | Out-Null }

  $LocalSrc = if ($ScriptDir) { Join-Path $ScriptDir $RelPath } else { $null }

  if ($LocalSrc -and (Test-Path $LocalSrc)) {
    Copy-Item -Path $LocalSrc -Destination $DestPath -Force
  } else {
    $Url = "$RawBase/$RelPath"
    Invoke-WebRequest -Uri $Url -OutFile $DestPath -UseBasicParsing
  }

  Write-Host "  COPY  $DestRelPath" -ForegroundColor Green
}

$Files = @(
  "OMNIGATE.md",
  ".omnigate/PROJECT-CONTEXT.md",
  ".omnigate/rules/hard-stops.md",
  ".omnigate/rules/secret-handling.md",
  ".omnigate/rules/production-readiness.md",
  ".omnigate/rules/database-and-data.md",
  ".omnigate/rules/ui-ux-quality.md",
  ".omnigate/rules/api-and-services.md",
  ".omnigate/rules/git-and-workflow.md",
  ".omnigate/rules/ai-features-governance.md",
  ".omnigate/rules/testing-strategy.md",
  ".omnigate/rules/observability.md",
  ".omnigate/rules/dependency-management.md",
  ".omnigate/rules/performance.md",
  ".omnigate/agents/code-reviewer.md",
  ".omnigate/agents/database-architect.md",
  ".omnigate/agents/release-manager.md",
  ".omnigate/agents/security-reviewer.md",
  ".omnigate/agents/test-engineer.md",
  ".omnigate/agents/devops-engineer.md"
)

foreach ($File in $Files) {
  Fetch-GatewayFile $File
}

# Fetch adapter
switch ($Assistant.ToLower()) {
  "claude"   { Fetch-GatewayFile "adapters/claude/CLAUDE.md" "CLAUDE.md" }
  "cursor"   { Fetch-GatewayFile "adapters/cursor/.cursorrules" ".cursorrules" }
  "windsurf" { Fetch-GatewayFile "adapters/windsurf/.windsurfrules" ".windsurfrules" }
  "copilot"  { Fetch-GatewayFile "adapters/copilot/.github/copilot-instructions.md" ".github/copilot-instructions.md" }
  "codex"    { Fetch-GatewayFile "adapters/codex/CODEX.md" "CODEX.md" }
  "aider"    { Fetch-GatewayFile "adapters/aider/.aider.conf.yml" ".aider.conf.yml" }
  "continue" { Fetch-GatewayFile "adapters/continue/.continuerules" ".continuerules" }
  default    { Fetch-GatewayFile "adapters/antigravity/AGENTS.md" "AGENTS.md" }
}

# Secret Shielding (.gitignore)
$GitignoreFile = Join-Path $TargetDir ".gitignore"
$ShieldBlock = "`n# OmniGate AI Secret Protection`n.env`n.env.*`n*.pem`n*.key`nsecrets.*`ncredentials.json`n.mcp.json"

if (Test-Path $GitignoreFile) {
  $Content = Get-Content $GitignoreFile -Raw
  if (-not ($Content -like "*OmniGate AI Secret Protection*")) {
    Add-Content -Path $GitignoreFile -Value $ShieldBlock
    Write-Host "  SHIELD Appended secret protection rules to .gitignore" -ForegroundColor Green
  }
} else {
  Set-Content -Path $GitignoreFile -Value $ShieldBlock.Trim()
  Write-Host "  SHIELD Created .gitignore with secret protection rules" -ForegroundColor Green
}

Write-Host ""
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host "  OmniGate AI installed successfully!" -ForegroundColor Green
Write-Host "==================================================" -ForegroundColor Cyan
Write-Host ""
