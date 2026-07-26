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

$B = [string][char]0x2588  # Full block
$L = [string][char]0x2591  # Light shade
$E = [string][char]0x2593  # Dark shade (edge shimmer)
$Spin = @('|','/','-','\')
$SpinIdx = 0

function Draw-Header {
  Write-Host ""
  Write-Host "  ================================================================" -ForegroundColor DarkCyan
  Write-Host "     O M N I G A T E   A I                            v1.0.0    " -ForegroundColor Cyan
  Write-Host "  ================================================================" -ForegroundColor DarkCyan
  Write-Host ""
}

# ── Menu ──
if ([string]::IsNullOrEmpty($Assistant)) {
  [Console]::CursorVisible = $false
  $Sel = 0
  Clear-Host
  Draw-Header
  Write-Host "  SELECT YOUR AI ASSISTANT" -ForegroundColor White
  Write-Host "  Use arrow keys to navigate, Enter to confirm." -ForegroundColor DarkGray
  Write-Host ""
  $MenuTop = [Console]::CursorTop

  function Draw-Menu([int]$S) {
    for ($i = 0; $i -lt $Opts.Count; $i++) {
      $pad = $Opts[$i].N.PadRight(56)
      if ($i -eq $S) { Write-Host "  > $pad" -ForegroundColor Black -BackgroundColor Cyan }
      else { Write-Host "    $pad" -ForegroundColor DarkGray }
    }
  }

  Draw-Menu $Sel
  while ($true) {
    $k = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
    if ($k.VirtualKeyCode -eq 38) { $Sel = ($Sel - 1 + $Opts.Count) % $Opts.Count }
    elseif ($k.VirtualKeyCode -eq 40) { $Sel = ($Sel + 1) % $Opts.Count }
    elseif ($k.VirtualKeyCode -eq 13) { break }
    else { continue }
    [Console]::SetCursorPosition(0, $MenuTop)
    Draw-Menu $Sel
  }
  [Console]::CursorVisible = $true
  $Assistant = $Opts[$Sel].K
}

# ── Deploy phase (NO Clear-Host — avoids flash) ──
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

$Total = $Files.Count + 1; $Step = 0

function Show-Bar([int]$S, [int]$T, [string]$Label) {
  $pct = [int]($S * 100 / $T)
  $w = 40; $f = [int]($pct * $w / 100)
  $edge = if ($f -gt 0 -and $f -lt $w) { $E } else { "" }
  $empty = [Math]::Max(0, $w - $f - $edge.Length)
  $bar = ($B * $f) + $edge + ($L * $empty)
  $s = $Spin[$Script:SpinIdx % 4]; $Script:SpinIdx++
  $line = "  $s  $bar  $($pct.ToString().PadLeft(3))%   $Label"
  Write-Host "`r$($line.PadRight(78))" -NoNewline -ForegroundColor Cyan
}

function Fetch([string]$Rel, [string]$Dest = $Rel) {
  $dp = Join-Path $TargetDir $Dest
  $dd = Split-Path -Parent $dp
  if (-not (Test-Path $dd)) { New-Item -ItemType Directory -Path $dd -Force | Out-Null }
  $src = if ($ScriptDir) { Join-Path $ScriptDir $Rel } else { $null }
  if ($src -and (Test-Path $src)) { Copy-Item $src $dp -Force }
  else { Invoke-WebRequest "$Raw/$Rel" -OutFile $dp -UseBasicParsing }
}

[Console]::CursorVisible = $false
foreach ($f in $Files) {
  $Step++
  Show-Bar $Step $Total (Split-Path $f -Leaf)
  Fetch $f
}
$Step++
Show-Bar $Step $Total $Adapter.D
Fetch $Adapter.S $Adapter.D

# Hold 100% briefly so the user sees completion
Start-Sleep -Milliseconds 300
Write-Host "`r$(' ' * 80)" -NoNewline
Write-Host "`r"
[Console]::CursorVisible = $true

# ── Results cascade ──
$results = @(
  @{T="Core Loader";V="OMNIGATE.md"},
  @{T="Context Blueprint";V=".omnigate/PROJECT-CONTEXT.md"},
  @{T="Governance Engine";V="12 Task-Gated Rules"},
  @{T="Reviewer Agents";V="6 Subagent Reviewers"},
  @{T="Assistant Adapter";V=$Adapter.D}
)

foreach ($r in $results) {
  Start-Sleep -Milliseconds 60
  Write-Host "  [" -NoNewline -ForegroundColor DarkGray
  Write-Host "OK" -NoNewline -ForegroundColor Green
  Write-Host "] $($r.T.PadRight(20)) $($r.V)" -ForegroundColor Gray
}

# .gitignore shielding
$gi = Join-Path $TargetDir ".gitignore"
$shield = "`n# OmniGate AI Secret Protection`n.env`n.env.*`n*.pem`n*.key`nsecrets.*`ncredentials.json`n.mcp.json"
if (Test-Path $gi) {
  if (-not ((Get-Content $gi -Raw) -like "*OmniGate AI Secret Protection*")) { Add-Content $gi $shield }
} else { Set-Content $gi $shield.Trim() }
Start-Sleep -Milliseconds 60
Write-Host "  [" -NoNewline -ForegroundColor DarkGray
Write-Host "OK" -NoNewline -ForegroundColor Green
Write-Host "] Secret Shielding      .gitignore updated" -ForegroundColor Gray

Write-Host ""
Write-Host "  ================================================================" -ForegroundColor DarkCyan
Write-Host "     INSTALLATION COMPLETE" -ForegroundColor Green
Write-Host "  ================================================================" -ForegroundColor DarkCyan
Write-Host ""
Write-Host "  Next:" -ForegroundColor White
Write-Host "    1. Review .omnigate/PROJECT-CONTEXT.md" -ForegroundColor DarkGray
Write-Host "    2. Start coding with your AI assistant" -ForegroundColor DarkGray
Write-Host ""
