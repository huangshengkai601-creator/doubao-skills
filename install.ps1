# 豆包技能包 · 一键安装
# 用法（在仓库根目录执行）：
#   powershell -ExecutionPolicy Bypass -File .\install.ps1
# 指定技能库目录：
#   powershell -ExecutionPolicy Bypass -File .\install.ps1 -Target "D:\path\to\.user_skills"

param(
    [string]$Target
)

$ErrorActionPreference = 'Stop'
$root = if ($PSScriptRoot) { $PSScriptRoot } else { Split-Path -Parent $MyInvocation.MyCommand.Path }

$skillDirs = Get-ChildItem -Path $root -Directory -ErrorAction SilentlyContinue |
    Where-Object { Test-Path (Join-Path $_.FullName 'SKILL.md') }

if (-not $skillDirs) {
    Write-Host '没有找到带 SKILL.md 的技能文件夹，请在仓库根目录运行。' -ForegroundColor Red
    exit 1
}

function Find-UserSkills {
    $candidates = @(
        (Join-Path $env:LOCALAPPDATA 'Doubao\User Data\Default\.doubao\agent_mode\workspace\.user_skills'),
        (Join-Path $env:APPDATA 'Doubao\User Data\Default\.doubao\agent_mode\workspace\.user_skills')
    )
    foreach ($c in $candidates) {
        if ($c -and (Test-Path $c)) { return $c }
    }
    $roots = @($env:LOCALAPPDATA, $env:APPDATA, $env:USERPROFILE) | Where-Object { $_ -and (Test-Path $_) }
    foreach ($r in $roots) {
        $hit = Get-ChildItem -Path $r -Directory -Recurse -Depth 7 -Filter '.user_skills' -ErrorAction SilentlyContinue |
            Select-Object -First 1
        if ($hit) { return $hit.FullName }
    }
    return $null
}

if (-not $Target) { $Target = Find-UserSkills }

if (-not $Target -or -not (Test-Path $Target)) {
    Write-Host '没找到豆包技能库目录。请先打开一次豆包工作模式，或用 -Target 手动指定 .user_skills 的路径。' -ForegroundColor Red
    exit 1
}

Write-Host "技能库：$Target"
foreach ($d in $skillDirs) {
    $dest = Join-Path $Target $d.Name
    if (Test-Path $dest) { Remove-Item $dest -Recurse -Force }
    Copy-Item $d.FullName -Destination $dest -Recurse
    Write-Host "  已安装  $($d.Name)"
}

Write-Host ''
Write-Host '装好了。回到豆包工作模式，直接说：' -ForegroundColor Green
Write-Host '  做个错题本          （拖错题照片进来）' -ForegroundColor Green
Write-Host '  把这几张画做成绘本  （拖孩子的画进来）' -ForegroundColor Green
