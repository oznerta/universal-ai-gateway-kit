param(
  [string]$TargetDir = ".",
  [string]$Assistant = "",
  [string]$ProjectType = ""
)
$ErrorActionPreference = "Stop"
$ProgressPreference = "SilentlyContinue"
$Raw = "https://raw.githubusercontent.com/oznerta/universal-ai-gateway-kit/main"

if (-not (Test-Path $TargetDir)) { New-Item -ItemType Directory -Path $TargetDir -Force | Out-Null }
$TargetDir = (Resolve-Path $TargetDir).Path

$Opts = @(
  @{ N = "Antigravity / Gemini"; K = "antigravity"; D = "Google DeepMind Agentic Pair Programming" },
  @{ N = "Claude Code";          K = "claude";      D = "Anthropic Claude Terminal Assistant" },
  @{ N = "Cursor";               K = "cursor";      D = "AI-Native Code Editor System" },
  @{ N = "Windsurf";             K = "windsurf";    D = "Codeium Cascade AI Environment" },
  @{ N = "GitHub Copilot";       K = "copilot";     D = "Microsoft Copilot Workspace Rules" },
  @{ N = "OpenAI Codex CLI";     K = "codex";       D = "OpenAI Autonomous Codex Engine" },
  @{ N = "Aider";                K = "aider";       D = "Git-Aware Terminal Pair Programmer" },
  @{ N = "Continue.dev";         K = "continue";    D = "Open-Source IDE Extension Protocol" }
)

$TypeOpts = @(
  @{ N = "Existing Codebase (Lean & Fast)"; K = "existing"; D = "Drop-in governance rules & commands for existing projects" },
  @{ N = "Fresh / New Project (Full Blueprint)";  K = "new";      D = "Full gateway + developer handbook & intake guides" }
)

# 100% Safe 7-Bit ASCII & Minimalist Colors
$E = [char]27
$R = "$E`[0m"
$B = "$E`[1m"
$D = "$E`[2m"
$C = "$E`[36m"
$BC = "$E`[96m"
$M = "$E`[35m"
$BM = "$E`[95m"
$G = "$E`[32m"
$BG = "$E`[92m"
$Y = "$E`[93m"
$W = "$E`[97m"
$HC = "$E`[?25l"
$SC = "$E`[?25h"
$Up2 = "$E`[2A"
$Up8 = "$E`[8A"
$ClrD = "$E`[0J"
$Highlight = "$E`[30;46m"

$cH  = [string][char]0x2500
$cPlay = [string][char]0x25B6
$cArrow = [string][char]0x00BB

$X = [string][char]0x2588
$BlockDark  = [string][char]0x2593
$BlockLight = [string][char]0x2591
$SpinChars  = @("|", "/", "-", "\")

function Print-Header {
  $line43 = $cH * 43
  Write-Host ""
  Write-Host "   $BC$B O M N I G A T E   A I$R  $D//$R  $Y$B v1.0.0$R"
  Write-Host "   $D Universal Agent Governance System$R"
  Write-Host "   $BC$line43$R"
  Write-Host ""
}

# ── Interactive Assistant Selector ──
if ([string]::IsNullOrEmpty($Assistant)) {
  Write-Host $HC -NoNewline
  $Sel = 0
  try { Clear-Host } catch {}
  Print-Header

  Write-Host "   $W$B STEP 1: SELECT YOUR AI ASSISTANT ADAPTER $R"
  Write-Host "   $D Navigate with Up/Down Arrow keys, press Enter.$R"
  Write-Host ""

  function Redraw-Assistant-Menu([int]$Idx) {
    for ($i = 0; $i -lt $Opts.Count; $i++) {
      $opt = $Opts[$i]
      $namePad = $opt.N.PadRight(22)
      if ($i -eq $Idx) {
        Write-Host "   $BC$cPlay$R $Highlight $namePad $R"
      } else {
        Write-Host "     $D$namePad$R"
      }
    }
  }

  Redraw-Assistant-Menu $Sel
  while ($true) {
    try {
      $key = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
      if ($key.VirtualKeyCode -eq 38) { # Up
        $Sel = ($Sel - 1 + $Opts.Count) % $Opts.Count
      } elseif ($key.VirtualKeyCode -eq 40) { # Down
        $Sel = ($Sel + 1) % $Opts.Count
      } elseif ($key.VirtualKeyCode -eq 13) { # Enter
        break
      } else {
        continue
      }
      Write-Host "$Up8$ClrD" -NoNewline
      Redraw-Assistant-Menu $Sel
    } catch {
      $Sel = 0
      break
    }
  }
  Write-Host $SC -NoNewline
  $Assistant = $Opts[$Sel].K
}

# ── Interactive Project Type Selector ──
if ([string]::IsNullOrEmpty($ProjectType)) {
  Write-Host $HC -NoNewline
  $TypeSel = 0
  try { Clear-Host } catch {}
  Print-Header

  Write-Host "   $W$B STEP 2: SELECT PROJECT TYPE $R"
  Write-Host "   $D Choose deployment scope for your codebase.$R"
  Write-Host ""

  function Redraw-Type-Menu([int]$Idx) {
    for ($i = 0; $i -lt $TypeOpts.Count; $i++) {
      $opt = $TypeOpts[$i]
      $namePad = $opt.N.PadRight(40)
      if ($i -eq $Idx) {
        Write-Host "   $BC$cPlay$R $Highlight $namePad $R"
      } else {
        Write-Host "     $D$namePad$R"
      }
    }
  }

  Redraw-Type-Menu $TypeSel
  while ($true) {
    try {
      $key = $Host.UI.RawUI.ReadKey("NoEcho,IncludeKeyDown")
      if ($key.VirtualKeyCode -eq 38) { # Up
        $TypeSel = ($TypeSel - 1 + $TypeOpts.Count) % $TypeOpts.Count
      } elseif ($key.VirtualKeyCode -eq 40) { # Down
        $TypeSel = ($TypeSel + 1) % $TypeOpts.Count
      } elseif ($key.VirtualKeyCode -eq 13) { # Enter
        break
      } else {
        continue
      }
      Write-Host "$Up2$ClrD" -NoNewline
      Redraw-Type-Menu $TypeSel
    } catch {
      $TypeSel = 0
      break
    }
  }
  Write-Host $SC -NoNewline
  $ProjectType = $TypeOpts[$TypeSel].K
}

# Normalize project type
if ($ProjectType.ToLower() -notmatch "new|fresh") {
  $ProjectType = "existing"
} else {
  $ProjectType = "new"
}

# ── Deployment Sequence ──
$line43 = $cH * 43
Write-Host ""
Write-Host "   $BC$line43$R"
Write-Host "   $BM$B DEPLOYING OMNIGATE AI $R"
Write-Host "   $BC$line43$R"
Write-Host "   $D Target  :$R $W$TargetDir$R"
Write-Host "   $D Adapter :$R $BC$B$($Assistant.ToUpper())$R"
Write-Host "   $D Scope   :$R $Y$B$($ProjectType.ToUpper())$R"
Write-Host ""

$ScriptDir = $PSScriptRoot

# Core Files (Downloaded for all project types)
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
  ".omnigate/agents/devops-engineer.md",
  ".omnigate/commands/fresh-project-start.md",
  ".omnigate/commands/verified-closeout.md",
  ".omnigate/commands/document-code.md",
  ".omnigate/skills/ui-ux-design/SKILL.md",
  ".omnigate/skills/ui-ux-design/assets/README.md",
  ".omnigate/skills/ui-ux-design/reference/design-tokens.md",
  ".omnigate/skills/ui-ux-design/reference/brand-identity.md",
  ".omnigate/skills/ui-ux-design/reference/component-patterns.md"
)

# Additional Handbook & Intake Files (Downloaded for 'new' projects)
if ($ProjectType -eq "new") {
  $Files += @(
    "developer-handbook/README.md",
    "developer-handbook/getting-started/HOW_TO_USE.md",
    "developer-handbook/getting-started/WORKING_WITH_AI.md",
    "developer-handbook/guidelines/APPROVED_PLUGINS.md",
    "developer-handbook/guidelines/DO_AND_DO_NOT.md",
    "developer-handbook/guidelines/MODEL-ROUTING.md",
    "developer-handbook/prompts/DAY_HANDOFF_PROMPT.md",
    "developer-handbook/prompts/DAY_START_PROMPT.md",
    "developer-handbook/prompts/GIT_PROMPTS.md",
    "developer-handbook/prompts/PROJECT_INTAKE_PROMPT.md",
    "developer-handbook/reference/PROJECT-CONTEXT-UNDERSTANDING.md",
    "developer-handbook/reference/CREDIT-OPTIMIZATION.md",
    "developer-handbook/reference/CONTEXT-COST-FIX-MIGRATION-NOTES.md"
  )
}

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

function Render-Progress {
  param([int]$StepNum, [int]$MaxSteps, [string]$Label)
  if ($MaxSteps -le 0) { $MaxSteps = 1 }
  $pct = [int]($StepNum * 100 / $MaxSteps)
  $barWidth = 20
  $filled = [int]($pct * $barWidth / 100)
  $edge = ""
  if ($filled -gt 0 -and $filled -lt $barWidth) {
    $edge = $BlockDark
    $empty = $barWidth - $filled - 1
  } else {
    $empty = $barWidth - $filled
  }
  if ($empty -lt 0) { $empty = 0 }

  $barStr = ($X * $filled) + $edge + ($BlockLight * $empty)
  $spin = $SpinChars[$StepNum % $SpinChars.Count]
  $pctStr = $pct.ToString().PadLeft(3)

  $line = "   $BM$spin$R $BC$barStr$R $Y$pctStr%$R $D$Label$R"
  Write-Host ("`r" + $line.PadRight(65)) -NoNewline
}

function Download-Component {
  param([string]$RelPath, [string]$DestRelPath)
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

Write-Host $HC -NoNewline
foreach ($fItem in $Files) {
  $CurrentStep++
  $leaf = Split-Path $fItem -Leaf
  Render-Progress -StepNum $CurrentStep -MaxSteps $TotalSteps -Label "Compiling $leaf"
  Download-Component -RelPath $fItem -DestRelPath $fItem
  Start-Sleep -Milliseconds 15
}
$CurrentStep++
Render-Progress -StepNum $CurrentStep -MaxSteps $TotalSteps -Label "Binding $($Adapter.D)"
Download-Component -RelPath $Adapter.S -DestRelPath $Adapter.D

Start-Sleep -Milliseconds 250
Write-Host ("`r" + (" " * 65)) -NoNewline
Write-Host "`r"
Write-Host $SC -NoNewline

# ── Secret Shielding (.gitignore) ──
$gi = Join-Path $TargetDir ".gitignore"
$shield = "`n# OmniGate AI Secret Protection`n.env`n.env.*`n*.pem`n*.key`nsecrets.*`ncredentials.json`n.mcp.json"
if (Test-Path $gi) {
  $c = Get-Content $gi -Raw
  if ($c -notlike "*OmniGate AI Secret Protection*") { Add-Content $gi $shield }
} else {
  Set-Content $gi $shield.Trim()
}

# ── Staggered Matrix Cascade Reveal ──
$Components = @(
  @{ Name = "Core Bootstrap";     Val = "OMNIGATE.md (v1.0.0)" },
  @{ Name = "Project Blueprint";  Val = ".omnigate/PROJECT-CONTEXT.md" },
  @{ Name = "UI/UX Design Skill"; Val = ".omnigate/skills/ui-ux-design/" },
  @{ Name = "Governance Engine"; Val = "12 Task-Gated Rules Active" },
  @{ Name = "Reviewer Agents";   Val = "6 Autonomous Subagents" },
  @{ Name = "Command Shortcuts"; Val = "3 Drop-In Commands" }
)

if ($ProjectType -eq "new") {
  $Components += @{ Name = "Dev Handbook"; Val = "developer-handbook/ (13 Guides)" }
}

$Components += @(
  @{ Name = "Assistant Adapter"; Val = $Adapter.D },
  @{ Name = "Secret Shielding";  Val = "Protected via .gitignore" }
)

foreach ($comp in $Components) {
  Start-Sleep -Milliseconds 60
  $namePadded = $comp.Name.PadRight(18)
  $valPadded = $comp.Val
  Write-Host "   $BC`[$BG`+$BC`]$R $W$namePadded$R $D$cArrow$R $BC$valPadded$R"
}

Write-Host ""
Write-Host "   $BG$B OMNIGATE ONLINE -- READY FOR PAIR PROGRAMMING $R"
Write-Host "   $BC$line43$R"
Write-Host ""

if ($ProjectType -eq "existing") {
  Write-Host "   $W$B Next Steps for Existing Project:$R"
  Write-Host "     $BC1.$R $W Open $BC.omnigate/PROJECT-CONTEXT.md$W and fill in your tech stack$R"
  Write-Host "     $BC2.$R $W Prompt: $Y'Read OMNIGATE.md before starting'$R"
} else {
  Write-Host "   $W$B Next Steps for Fresh / New Project:$R"
  Write-Host "     $BC1.$R $W Open $($BC)developer-handbook/prompts/PROJECT_INTAKE_PROMPT.md$W$R"
  Write-Host "     $BC2.$R $W Prompt: $Y'Read developer-handbook/prompts/PROJECT_INTAKE_PROMPT.md and run fresh project intake'$R"
}
Write-Host ""
