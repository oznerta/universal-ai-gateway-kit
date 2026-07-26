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
  Write-Host ""
  Write-Host "============================================================" -ForegroundColor Cyan
  Write-Host "  OMNIGATE AI -- Universal AI Governance Engine (v1.0.0)" -ForegroundColor Cyan
  Write-Host "============================================================" -ForegroundColor Cyan
  Write-Host ""
  Write-Host "  Select your AI Assistant adapter:" -ForegroundColor Yellow
  Write-Host "    [1] Antigravity / Gemini" -ForegroundColor White
  Write-Host "    [2] Claude Code" -ForegroundColor White
  Write-Host "    [3] Cursor" -ForegroundColor White
  Write-Host "    [4] Windsurf" -ForegroundColor White
  Write-Host "    [5] GitHub Copilot" -ForegroundColor White
  Write-Host "    [6] OpenAI Codex CLI" -ForegroundColor White
  Write-Host "    [7] Aider" -ForegroundColor White
  Write-Host "    [8] Continue.dev" -ForegroundColor White
  Write-Host ""
  
  $choice = Read-Host "  Choose option [1-8] (default: 1)"
  switch ($choice) {
    "1" { $Assistant = "antigravity" }
    "2" { $Assistant = "claude" }
    "3" { $Assistant = "cursor" }
    "4" { $Assistant = "windsurf" }
    "5" { $Assistant = "copilot" }
    "6" { $Assistant = "codex" }
    "7" { $Assistant = "aider" }
    "8" { $Assistant = "continue" }
    default { $Assistant = "antigravity" }
  }
}

Write-Host ""
Write-Host "------------------------------------------------------------" -ForegroundColor DarkGray
Write-Host " [>] Deploying OmniGate AI to: $TargetDir" -ForegroundColor Cyan
Write-Host "------------------------------------------------------------" -ForegroundColor DarkGray
Write-Host ""

$ScriptDir = $PSScriptRoot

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

# Determine adapter file
$AdapterSrc = switch ($Assistant.ToLower()) {
  "claude"   { @{ Rel="adapters/claude/CLAUDE.md"; Dest="CLAUDE.md" } }
  "cursor"   { @{ Rel="adapters/cursor/.cursorrules"; Dest=".cursorrules" } }
  "windsurf" { @{ Rel="adapters/windsurf/.windsurfrules"; Dest=".windsurfrules" } }
  "copilot"  { @{ Rel="adapters/copilot/.github/copilot-instructions.md"; Dest=".github/copilot-instructions.md" } }
  "codex"    { @{ Rel="adapters/codex/CODEX.md"; Dest="CODEX.md" } }
  "aider"    { @{ Rel="adapters/aider/.aider.conf.yml"; Dest=".aider.conf.yml" } }
  "continue" { @{ Rel="adapters/continue/.continuerules"; Dest=".continuerules" } }
  default    { @{ Rel="adapters/antigravity/AGENTS.md"; Dest="AGENTS.md" } }
}

$TotalSteps = $Files.Count + 1
$CurrentStep = 0

function Update-ProgressBar {
  param([int]$Step, [int]$Total, [string]$Label)
  $Percent = [int](($Step / $Total) * 100)
  $Width = 30
  $Filled = [int](($Percent / 100) * $Width)
  $Empty = $Width - $Filled
  $Bar = ("=" * $Filled) + ("-" * $Empty)
  
  $Msg = "`r  Progress: [$Bar] $Percent% ($Label)".PadRight(75)
  Write-Host $Msg -NoNewline -ForegroundColor Cyan
}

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
}

foreach ($File in $Files) {
  $CurrentStep++
  Update-ProgressBar $CurrentStep $TotalSteps (Split-Path $File -Leaf)
  Fetch-GatewayFile $File
}

# Fetch adapter
$CurrentStep++
Update-ProgressBar $CurrentStep $TotalSteps $AdapterSrc.Dest
Fetch-GatewayFile $AdapterSrc.Rel $AdapterSrc.Dest

# Clear progress bar line
Write-Host "`r".PadRight(80) -NoNewline

# Display Clean Component Badges
Write-Host "  [OK] Core Loader        : OMNIGATE.md (v1.0.0)" -ForegroundColor Green
Write-Host "  [OK] Context Blueprint  : .omnigate/PROJECT-CONTEXT.md" -ForegroundColor Green
Write-Host "  [OK] Governance Engine  : 12 Task-Gated Rules Installed" -ForegroundColor Green
Write-Host "  [OK] Reviewer Personas  : 6 Subagent Reviewers Installed" -ForegroundColor Green
Write-Host "  [OK] Assistant Adapter  : $($AdapterSrc.Dest)" -ForegroundColor Green

# Secret Shielding (.gitignore)
$GitignoreFile = Join-Path $TargetDir ".gitignore"
$ShieldBlock = "`n# OmniGate AI Secret Protection`n.env`n.env.*`n*.pem`n*.key`nsecrets.*`ncredentials.json`n.mcp.json"

if (Test-Path $GitignoreFile) {
  $Content = Get-Content $GitignoreFile -Raw
  if (-not ($Content -like "*OmniGate AI Secret Protection*")) {
    Add-Content -Path $GitignoreFile -Value $ShieldBlock
  }
} else {
  Set-Content -Path $GitignoreFile -Value $ShieldBlock.Trim()
}
Write-Host "  [OK] Secret Shielding   : Protection rules added to .gitignore" -ForegroundColor Green

Write-Host ""
Write-Host "------------------------------------------------------------" -ForegroundColor DarkGray
Write-Host " [SUCCESS] OmniGate AI installed successfully and ready!" -ForegroundColor Green
Write-Host "------------------------------------------------------------" -ForegroundColor DarkGray
Write-Host " Next Steps:" -ForegroundColor Yellow
Write-Host "   1. Open .omnigate/PROJECT-CONTEXT.md to verify your tech stack." -ForegroundColor Gray
Write-Host "   2. Start pair programming with your AI assistant!" -ForegroundColor Gray
Write-Host ""
