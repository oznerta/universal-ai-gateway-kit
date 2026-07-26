param([string]$TargetDir = ".", [string]$Assistant = "")
$ErrorActionPreference = "Stop"
$Raw = "https://raw.githubusercontent.com/oznerta/universal-ai-gateway-kit/main"

if (-not (Test-Path $TargetDir)) { New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null }
$TargetDir = (Resolve-Path $TargetDir).Path

$Opts = @(
  @{N="Antigravity / Gemini";K="antigravity"}, @{N="Claude Code";K="claude"},
  @{N="Cursor";K="cursor"}, @{N="Windsurf";K="windsurf"},
  @{N="GitHub Copilot";K="copilot"}, @{N="OpenAI Codex CLI";K="codex"},
  @{N="Aider";K="aider"}, @{N="Continue.dev";K="continue"}
)

$BF = [string][char]0x2588
$BL = [string][char]0x2591
$BE = [string][char]0x2593
$Sp = @("/", "-", "\", "|")

function Safe-CursorVisible([bool]$v) { try { [Console]::CursorVisible = $v } catch {} }
function Safe-Clear { try { Clear-Host } catch {} }
function Safe-GetTop { try { return [Console]::CursorTop } catch { return 0 } }
function Safe-SetPos([int]$x, [int]$y) { try { [Console]::SetCursorPosition($x, $y) } catch {} }

function Draw-Header {
  Write-Host ""
  Write-Host "  ================================================================" -ForegroundColor DarkCyan
  Write-Host "     O M N I G A T E   A I                            v1.0.0    " -ForegroundColor Cyan
  Write-Host "  ================================================================" -ForegroundColor DarkCyan
  Write-Host ""
}

# ── Assistant Selection Menu ──
if ([string]::IsNullOrEmpty($Assistant)) {
  Safe-CursorVisible $false
  $Sel = 0
  Safe-Clear
  Draw-Header
  Write-Host "  SELECT YOUR AI ASSISTANT" -ForegroundColor White
  Write-Host "  Use arrow keys to navigate, Enter to confirm." -ForegroundColor DarkGray
  Write-Host ""
  $MenuTop = Safe-GetTop

  function Draw-Menu([int]$S) {
    for ($i = 0; $i -lt $Opts.Count; $i++) {
      $pad = $Opts[$i].N.PadRight(56)
      if ($i -eq $S) { Write-Host "  > $pad" -ForegroundColor Black -BackgroundColor Cyan }
      else { Write-Host "    $pad" -ForegroundColor DarkGray }
    }
  }

  Draw-Menu $Sel
  while ($true) {
    try {
      $k = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
      if ($k.VirtualKeyCode -eq 38) { $Sel = ($Sel - 1 + $Opts.Count) % $Opts.Count }
      elseif ($k.VirtualKeyCode -eq 40) { $Sel = ($Sel + 1) % $Opts.Count }
      elseif ($k.VirtualKeyCode -eq 13) { break }
      else { continue }
      Safe-SetPos 0 $MenuTop
      Draw-Menu $Sel
    } catch {
      $Sel = 0
      break
    }
  }
  Safe-CursorVisible $true
  $Assistant = $Opts[$Sel].K
}

# ── Deploy phase ──
Write-Host ""
Write-Host ""
Write-Host "  ----------------------------------------------------------------" -ForegroundColor DarkCyan
Write-Host "  DEPLOYING" -ForegroundColor White
Write-Host "  ----------------------------------------------------------------" -ForegroundColor DarkCyan
Write-Host "  Target   $TargetDir" -ForegroundColor DarkGray
Write-Host "  Adapter  $($Assistant.ToUpper())" -ForegroundColor DarkGray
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

$Adapter = switch ($Assistant.ToLower()) {
  "claude"   { @{S="adapters/claude/CLAUDE.md";D="CLAUDE.md"} }
  "cursor"   { @{S="adapters/cursor/.cursorrules";D=".cursorrules"} }
  "windsurf" { @{S="adapters/windsurf/.windsurfrules";D=".windsurfrules"} }
  "copilot"  { @{S="adapters/copilot/.github/copilot-instructions.md";D=".github/copilot-instructions.md"} }
  "codex"    { @{S="adapters/codex/CODEX.md";D="CODEX.md"} }
  "aider"    { @{S="adapters/aider/.aider.conf.yml";D=".aider.conf.yml"} }
  "continue" { @{S="adapters/continue/.continuerules";D=".continuerules"} }
  default    { @{S="adapters/antigravity/AGENTS.md";D="AGENTS.md"} }
}

$TotalSteps = $Files.Count + 1
$CurrentStep = 0

function Show-Bar {
  param(
    [int]$StepNum,
    [int]$MaxSteps,
    [string]$Label
  )
  if ($MaxSteps -le 0) { $MaxSteps = 1 }
  $pct = [int]($StepNum * 100 / $MaxSteps)
  $w = 36
  $filledCount = [int]($pct * $w / 100)
  $edgeChar = ""
  $edgeLen = 0
  if ($filledCount -gt 0 -and $filledCount -lt $w) {
    $edgeChar = $BE
    $edgeLen = 1
  }
  $emptyCount = $w - $filledCount - $edgeLen
  if ($emptyCount -lt 0) { $emptyCount = 0 }

  $bar = ($BF * $filledCount) + $edgeChar + ($BL * $emptyCount)
  $spinnerChar = $Sp[$StepNum % 4]
  $pctStr = $pct.ToString().PadLeft(3)

  $line = "  $spinnerChar  $bar  $pctStr%   $Label"
  try {
    Write-Host ("`r" + $line.PadRight(76)) -NoNewline -ForegroundColor Cyan
  } catch {
    Write-Host "  [$StepNum/$MaxSteps] $Label" -ForegroundColor Cyan
  }
}

function Fetch-File {
  param(
    [string]$RelPath,
    [string]$DestRelPath
  )
  if ([string]::IsNullOrEmpty($DestRelPath)) { $DestRelPath = $RelPath }
  $dp = Join-Path $TargetDir $DestRelPath
  $dd = Split-Path -Parent $dp
  if (-not (Test-Path $dd)) { New-Item -ItemType Directory -Path $dd -Force | Out-Null }
  $src = $null
  if ($ScriptDir) { $src = Join-Path $ScriptDir $RelPath }
  if ($src -and (Test-Path $src)) {
    Copy-Item $src $dp -Force
  } else {
    Invoke-WebRequest "$Raw/$RelPath" -OutFile $dp -UseBasicParsing
  }
}

Safe-CursorVisible $false
foreach ($fItem in $Files) {
  $CurrentStep++
  $leafName = Split-Path $fItem -Leaf
  Show-Bar -StepNum $CurrentStep -MaxSteps $TotalSteps -Label $leafName
  Fetch-File -RelPath $fItem -DestRelPath $fItem
}
$CurrentStep++
Show-Bar -StepNum $CurrentStep -MaxSteps $TotalSteps -Label $Adapter.D
Fetch-File -RelPath $Adapter.S -DestRelPath $Adapter.D

Start-Sleep -Milliseconds 300
try { Write-Host ("`r" + (" " * 78)) -NoNewline } catch {}
try { Write-Host "`r" } catch {}
Safe-CursorVisible $true

# ── Cascade Results ──
function Show-Ok {
  param([string]$Title, [string]$Value)
  Start-Sleep -Milliseconds 60
  Write-Host "  [" -NoNewline -ForegroundColor DarkGray
  Write-Host "OK" -NoNewline -ForegroundColor Green
  Write-Host "] $($Title.PadRight(20)) $Value" -ForegroundColor Gray
}

Show-Ok -Title "Core Loader"       -Value "OMNIGATE.md"
Show-Ok -Title "Context Blueprint"  -Value ".omnigate/PROJECT-CONTEXT.md"
Show-Ok -Title "Governance Engine"  -Value "12 Task-Gated Rules"
Show-Ok -Title "Reviewer Agents"    -Value "6 Subagent Reviewers"
Show-Ok -Title "Assistant Adapter"  -Value $Adapter.D

# .gitignore shielding
$gi = Join-Path $TargetDir ".gitignore"
$shield = "`n# OmniGate AI Secret Protection`n.env`n.env.*`n*.pem`n*.key`nsecrets.*`ncredentials.json`n.mcp.json"
if (Test-Path $gi) {
  $existingContent = Get-Content $gi -Raw
  if ($existingContent -notlike "*OmniGate AI Secret Protection*") {
    Add-Content $gi $shield
  }
} else {
  Set-Content $gi $shield.Trim()
}
Show-Ok -Title "Secret Shielding" -Value ".gitignore updated"

Write-Host ""
Write-Host "  ================================================================" -ForegroundColor DarkCyan
Write-Host "     INSTALLATION COMPLETE" -ForegroundColor Green
Write-Host "  ================================================================" -ForegroundColor DarkCyan
Write-Host ""
Write-Host "  Next:" -ForegroundColor White
Write-Host "    1. Review .omnigate/PROJECT-CONTEXT.md" -ForegroundColor DarkGray
Write-Host "    2. Start coding with your AI assistant" -ForegroundColor DarkGray
Write-Host ""
