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

function Draw-Header {
  Write-Host ""
  Write-Host "  ================================================================" -ForegroundColor DarkCyan
  Write-Host "     O M N I G A T E   A I                            v1.0.0    " -ForegroundColor Cyan
  Write-Host "  ================================================================" -ForegroundColor DarkCyan
  Write-Host ""
}

if ([string]::IsNullOrEmpty($Assistant)) {
  [Console]::CursorVisible = $false
  $Sel = 0

  function Draw-Menu([int]$S) {
    for ($i = 0; $i -lt $Opts.Count; $i++) {
      $label = "    $($Opts[$i].N)"
      if ($i -eq $S) {
        Write-Host "  > $($Opts[$i].N)" -ForegroundColor Black -BackgroundColor Cyan
      } else {
        Write-Host $label -ForegroundColor DarkGray
      }
    }
  }

  Clear-Host
  Draw-Header
  Write-Host "  SELECT YOUR AI ASSISTANT" -ForegroundColor White
  Write-Host "  Use arrow keys to navigate, Enter to confirm." -ForegroundColor DarkGray
  Write-Host ""
  $MenuTop = [Console]::CursorTop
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

# --- Deploy ---
Clear-Host
Draw-Header
Write-Host "  TARGET  $TargetDir" -ForegroundColor DarkGray
Write-Host "  ADAPTER $($Assistant.ToUpper())" -ForegroundColor DarkGray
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

$Total = $Files.Count + 1
$Step = 0

function Show-Progress([int]$S, [int]$T, [string]$L) {
  $pct = [int]($S * 100 / $T)
  $w = 40
  $f = [int]($pct * $w / 100)
  $bar = ([char]0x2588).ToString() * $f + ([char]0x2591).ToString() * ($w - $f)
  $msg = "`r  $bar  $pct%  $L"
  Write-Host $msg.PadRight(78) -NoNewline -ForegroundColor Cyan
}

function Get-File([string]$Rel, [string]$Dest = $Rel) {
  $dp = Join-Path $TargetDir $Dest
  $dd = Split-Path -Parent $dp
  if (-not (Test-Path $dd)) { New-Item -ItemType Directory -Path $dd -Force | Out-Null }
  $local = if ($ScriptDir) { Join-Path $ScriptDir $Rel } else { $null }
  if ($local -and (Test-Path $local)) { Copy-Item $local $dp -Force }
  else { Invoke-WebRequest "$Raw/$Rel" -OutFile $dp -UseBasicParsing }
}

foreach ($f in $Files) {
  $Step++
  Show-Progress $Step $Total (Split-Path $f -Leaf)
  Get-File $f
}
$Step++
Show-Progress $Step $Total $Adapter.D
Get-File $Adapter.S $Adapter.D

Write-Host "`r".PadRight(80) -NoNewline
Write-Host ""

# Results
$ok = "OK"
Write-Host "  [$ok] Core Loader        OMNIGATE.md" -ForegroundColor Green
Write-Host "  [$ok] Context Blueprint  .omnigate/PROJECT-CONTEXT.md" -ForegroundColor Green
Write-Host "  [$ok] Governance Engine  12 Task-Gated Rules" -ForegroundColor Green
Write-Host "  [$ok] Reviewer Agents    6 Subagent Reviewers" -ForegroundColor Green
Write-Host "  [$ok] Assistant Adapter  $($Adapter.D)" -ForegroundColor Green

# .gitignore shielding
$gi = Join-Path $TargetDir ".gitignore"
$shield = "`n# OmniGate AI Secret Protection`n.env`n.env.*`n*.pem`n*.key`nsecrets.*`ncredentials.json`n.mcp.json"
if (Test-Path $gi) {
  if (-not ((Get-Content $gi -Raw) -like "*OmniGate AI Secret Protection*")) { Add-Content $gi $shield }
} else { Set-Content $gi $shield.Trim() }
Write-Host "  [$ok] Secret Shielding   .gitignore updated" -ForegroundColor Green

Write-Host ""
Write-Host "  ================================================================" -ForegroundColor DarkCyan
Write-Host "     INSTALLATION COMPLETE                                      " -ForegroundColor Green
Write-Host "  ================================================================" -ForegroundColor DarkCyan
Write-Host ""
Write-Host "  Next:" -ForegroundColor White
Write-Host "    1. Review .omnigate/PROJECT-CONTEXT.md" -ForegroundColor DarkGray
Write-Host "    2. Start coding with your AI assistant" -ForegroundColor DarkGray
Write-Host ""
