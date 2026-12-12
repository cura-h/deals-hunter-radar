param(
    [ValidateSet("auto", "antigravity", "claude", "cursor", "agents", "all")]
    [string]$Target = "auto",
    [string]$Repo = "cura-h/deals-hunter-radar",
    [string]$Branch = "main"
)

$ErrorActionPreference = "Stop"
$SkillName = "deals-hunter-radar"
$SkillUrl = "https://raw.githubusercontent.com/$Repo/$Branch/SKILL.md"
$LocalSkill = Join-Path $PSScriptRoot "SKILL.md"

$TargetsMap = @{
    "antigravity" = Join-Path $HOME ".gemini\config\skills\$SkillName"
    "claude"      = Join-Path $HOME ".claude\skills\$SkillName"
    "cursor"      = Join-Path $HOME ".cursor\skills\$SkillName"
    "agents"      = Join-Path $HOME ".agents\skills\$SkillName"
}

function Get-SelectedTargets {
    if ($Target -eq "all") { return $TargetsMap.Keys }
    if ($Target -ne "auto") { return @($Target) }

    $found = @()
    if (Test-Path (Join-Path $HOME ".gemini\config")) { $found += "antigravity" }
    if (Test-Path (Join-Path $HOME ".claude"))        { $found += "claude" }
    if (Test-Path (Join-Path $HOME ".cursor"))        { $found += "cursor" }
    if (Test-Path (Join-Path $HOME ".agents"))        { $found += "agents" }

    if ($found.Count -eq 0) {
        Write-Host "No existing agent config directory detected. Defaulting to Antigravity (~/.gemini/config/skills)." -ForegroundColor Yellow
        return @("antigravity")
    }
    return $found
}

$content = $null
if ($PSScriptRoot -and (Test-Path $LocalSkill)) {
    $content = Get-Content -Path $LocalSkill -Raw -Encoding UTF8
} else {
    Write-Host "Downloading SKILL.md from $SkillUrl ..." -ForegroundColor Cyan
    $content = (Invoke-WebRequest -Uri $SkillUrl -UseBasicParsing).Content
}

$selected = Get-SelectedTargets
foreach ($key in $selected) {
    $destDir = $TargetsMap[$key]
    New-Item -ItemType Directory -Path $destDir -Force | Out-Null
    $destFile = Join-Path $destDir "SKILL.md"
    Set-Content -Path $destFile -Value $content -Encoding UTF8
    Write-Host "[OK] Installed $SkillName for $key -> $destFile" -ForegroundColor Green
}

Write-Host "`nDone! Open a new conversation and ask about Steam sales, Epic freebies, or AI API deals to trigger deals-hunter-radar." -ForegroundColor Cyan
