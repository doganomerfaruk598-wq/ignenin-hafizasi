# Şifreli arşivi gizli/acik/ klasörüne açar. Şifreyi 7-Zip sorar.
# Kullanım:  powershell -ExecutionPolicy Bypass -File araclar\coz.ps1 gizli\gizli-arsiv-22122026.zip

param([Parameter(Mandatory = $true)][string]$Arsiv)
$ErrorActionPreference = 'Stop'
$depo  = Split-Path -Parent $PSScriptRoot
$hedef = Join-Path $depo 'gizli\acik'

$yedi = @("$env:ProgramFiles\7-Zip\7z.exe", "${env:ProgramFiles(x86)}\7-Zip\7z.exe") |
    Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $yedi) { throw '7-Zip bulunamadı. https://www.7-zip.org/ adresinden kurun.' }

New-Item -ItemType Directory -Force $hedef | Out-Null
& $yedi x $Arsiv "-o$hedef" -aou
if ($LASTEXITCODE -ne 0) { throw "Açılamadı (şifre yanlış olabilir). 7-Zip hata kodu: $LASTEXITCODE" }
Write-Host "Açıldı: $hedef  (bu klasör depoya gönderilmez)"

