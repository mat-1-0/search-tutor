# Installs the search-tutor skill for Codex (user level). Add -Claude for Claude Code and/or -Gemini for Gemini (Antigravity).
param([switch]$Claude, [switch]$Gemini)
$ErrorActionPreference = "Stop"
foreach ($s in @("search-tutor")) {
    $src = Join-Path $PSScriptRoot $s
    $targets = @(Join-Path $env:USERPROFILE ".agents\skills\$s")
    if ($Claude) { $targets += Join-Path $env:USERPROFILE ".claude\skills\$s" }
    if ($Gemini) {
        $targets += Join-Path $env:USERPROFILE ".gemini\config\skills\$s"
        $targets += Join-Path $env:USERPROFILE ".gemini\antigravity-cli\skills\$s"
    }
    foreach ($t in $targets) {
        if (Test-Path $t) { Remove-Item -Recurse -Force $t }
        New-Item -ItemType Directory -Force -Path (Split-Path $t -Parent) | Out-Null
        Copy-Item -Recurse $src $t
        Write-Host "$s -> $t"
    }
}
Write-Host "Done. Restart Codex (or Antigravity), then try `$search-tutor."
