# Chay khi tao du an, va chay lai sau khi cai/go plugin de cap nhat wiki.
# File da co thi giu nguyen, khong ghi de (tru .claude/WIKI.md).
#   powershell -ExecutionPolicy Bypass -File .\new-project.ps1 -Path D:\projects\ten-du-an
# Them tuy loai du an (dung chung duoc):
#   -Backend   DATABASE.md, API.md, SECURITY.md
#   -Frontend  DESIGN.md
#   -Deploy    DEPLOYMENT.md
#   -Game      ART-BIBLE.md

param([Parameter(Mandatory = $true)][string]$Path, [switch]$Backend, [switch]$Frontend, [switch]$Deploy, [switch]$Game)

if (-not (Test-Path $Path -PathType Container)) {
    Write-Host "Khong tim thay thu muc: $Path" -ForegroundColor Red
    exit 1
}
$project = (Resolve-Path $Path).ProviderPath

foreach ($dir in 'docs', '.claude/rules') {
    New-Item -ItemType Directory -Force -Path (Join-Path $project $dir) | Out-Null
}

$files = @('CLAUDE.md', 'docs/ARCHITECTURE.md', 'docs/SPEC.md')
if ($Backend) { $files += 'docs/DATABASE.md', 'docs/API.md', 'docs/SECURITY.md' }
if ($Frontend) { $files += 'docs/DESIGN.md' }
if ($Deploy) { $files += 'docs/DEPLOYMENT.md' }
if ($Game) { $files += 'docs/ART-BIBLE.md' }

foreach ($file in $files) {
    $target = Join-Path $project $file
    if (Test-Path $target) {
        Write-Host "Giu nguyen (da co): $file" -ForegroundColor Yellow
    } else {
        Copy-Item (Join-Path $PSScriptRoot "templates/$file") $target
        Write-Host "Da tao: $file" -ForegroundColor Green
    }
}

# Wiki la ban chep tu kit nen luon ghi de. Muon sua thi sua WIKI.md trong kit.
# Rieng bang "Dang cai cho du an nay" duoc dien tu danh sach plugin that.
$rows = @()
if (Get-Command claude -ErrorAction SilentlyContinue) {
    Push-Location $project
    try { $list = claude plugin list --json | Out-String | ConvertFrom-Json } finally { Pop-Location }
    foreach ($p in ($list | Sort-Object scope, id)) {
        # Bo qua plugin local/project thuoc du an khac
        if ($p.projectPath -and $p.projectPath.TrimEnd('\', '/') -ne $project.TrimEnd('\', '/')) { continue }
        $state = if ($p.enabled) { 'on' } else { 'off' }
        $rows += "| $($p.id) | $($p.scope) | $state |"
    }
} else {
    Write-Host "Khong tim thay lenh claude, bo qua danh sach plugin." -ForegroundColor Yellow
}
$skills = Join-Path $project '.claude/skills'
if (Test-Path $skills) {
    Get-ChildItem $skills -Directory | Sort-Object Name | ForEach-Object { $rows += "| $($_.Name) | skill | on |" }
}

$utf8 = New-Object System.Text.UTF8Encoding($false)
$wiki = [IO.File]::ReadAllText((Join-Path $PSScriptRoot 'WIKI.md'), $utf8)
if ($rows.Count -gt 0) {
    # Dong mau trong kit la dong duy nhat bat dau bang "| ("
    $wiki = [regex]::Replace($wiki, '(?m)^\| \(.*$', { ($rows -join "`n") })
}
[IO.File]::WriteAllText((Join-Path $project '.claude/WIKI.md'), $wiki, $utf8)
Write-Host "Da ghi: .claude/WIKI.md ($($rows.Count) muc dang cai)" -ForegroundColor Green
