# Chay MOT LAN tren moi may. Chay lai de cap nhat.
#   powershell -ExecutionPolicy Bypass -File .\setup.ps1
#
# State:  on = cai va bat  |  off = cai nhung an di  |  skip = khong cai
# Doi State roi chay lai script la xong. ('skip' khong go plugin da cai.)

$plugins = @(
    # --- Skill trong kit (thu muc plugins/) ---
    @{ Name = 'kit-backend';         State = 'on';   Source = $PSScriptRoot }
    @{ Name = 'kit-frontend';        State = 'skip'; Source = $PSScriptRoot }
    @{ Name = 'kit-game';            State = 'skip'; Source = $PSScriptRoot }

    # --- Code / quy trinh ---
    @{ Name = 'mattpocock-skills';   State = 'on';   Source = 'anthropics/claude-plugins-official' }
    @{ Name = 'ponytail';            State = 'on';   Source = 'DietrichGebert/ponytail' }
    @{ Name = 'gstack';              State = 'skip'; Source = 'garrytan/gstack' }

    # --- Doc hieu / system design ---
    @{ Name = 'diagram-design';      State = 'on';   Source = 'cathrynlavery/diagram-design' }
    @{ Name = 'understand-anything'; State = 'skip'; Source = 'Egonex-AI/Understand-Anything' }

    # --- Frontend / design (unslop va impeccable trung viec, chi bat mot) ---
    @{ Name = 'unslop';              State = 'skip'; Source = 'heydamir/unslop' }
    @{ Name = 'impeccable';          State = 'skip'; Source = 'pbakaus/impeccable' }
    @{ Name = 'logo-design';         State = 'skip'; Source = 'kaankiziltug/logo-design-skill' }

    # --- Game / video ---
    @{ Name = 'pixelfx';             State = 'skip'; Source = 'patch-gg/pixelfx' }
    @{ Name = 'antialgorithm';       State = 'skip'; Source = 'mankidev/antialgorithm' }
    @{ Name = 'hyperframes';         State = 'skip'; Source = 'heygen-com/hyperframes' }
)

# 1. Kiem tra cong cu
$missing = @('claude', 'git', 'node' | Where-Object { -not (Get-Command $_ -ErrorAction SilentlyContinue) })
if ($missing.Count -gt 0) {
    Write-Host "Con thieu: $($missing -join ', '). Cai xong, mo lai terminal roi chay lai." -ForegroundColor Yellow
    exit 1
}

function Get-Installed($name) {
    $all = claude plugin list --json | Out-String | ConvertFrom-Json
    $all | Where-Object { $_.id -like "$name@*" -and $_.scope -eq 'user' } | Select-Object -First 1
}

# 2. Plugin (luu trong ~/.claude/plugins, khong nam trong kit)
$failed = @()
foreach ($p in $plugins) {
    if ($p.State -eq 'skip') { continue }
    Write-Host "`n==> $($p.Name) [$($p.State)]" -ForegroundColor Cyan

    $found = Get-Installed $p.Name
    if ($found) {
        $market = ($found.id -split '@')[-1]
        claude plugin marketplace update $market
        claude plugin update $found.id
    } else {
        claude plugin install $p.Name --marketplace $p.Source
        $found = Get-Installed $p.Name
    }
    if (-not $found) { $failed += $p.Name; continue }

    if ($p.State -eq 'on' -and -not $found.enabled) { claude plugin enable $found.id }
    if ($p.State -eq 'off' -and $found.enabled) { claude plugin disable $found.id }
}

# 3. Rule chung -> ~/.claude/rules/claude-kit (thay ca thu muc, khong dung rule khac)
$rules = Join-Path $HOME '.claude/rules/claude-kit'
if (Test-Path $rules) { Remove-Item $rules -Recurse -Force }
New-Item -ItemType Directory -Force -Path $rules | Out-Null
Copy-Item -Path (Join-Path $PSScriptRoot 'rules/*') -Destination $rules -Recurse
Write-Host "`nDa chep rule chung vao $rules" -ForegroundColor Green

# 4. Ket qua
claude plugin list
if ($failed.Count -gt 0) {
    Write-Host "`nCai loi: $($failed -join ', ')" -ForegroundColor Red
    exit 1
}
Write-Host "`nXong. Mo phien Claude Code moi de nap." -ForegroundColor Green
