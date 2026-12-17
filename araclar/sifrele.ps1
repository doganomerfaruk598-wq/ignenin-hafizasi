# gizli/acik/ klasörünü AES-256 ile şifreli zip yapar: gizli/gizli-arsiv-GGAAYYYY.zip
# Şifreyi 7-Zip kendisi sorar; şifre hiçbir dosyaya ya da komut satırına yazılmaz.
# Kullanım (depo klasöründe):  powershell -ExecutionPolicy Bypass -File araclar\sifrele.ps1

$ErrorActionPreference = 'Stop'
$depo  = Split-Path -Parent $PSScriptRoot
$kaynak = Join-Path $depo 'gizli\acik'
$hedef  = Join-Path $depo ('gizli\gizli-arsiv-' + (Get-Date -Format 'ddMMyyyy') + '.zip')

$yedi = @("$env:ProgramFiles\7-Zip\7z.exe", "${env:ProgramFiles(x86)}\7-Zip\7z.exe") |
    Where-Object { Test-Path $_ } | Select-Object -First 1
if (-not $yedi) { throw '7-Zip bulunamadı. https://www.7-zip.org/ adresinden kurun.' }
if (-not (Test-Path $kaynak) -or -not (Get-ChildItem $kaynak -Recurse -File)) {
    throw "Şifrelenecek dosya yok: $kaynak klasörüne dosyaları koyun."
}

# Dosya adlarında kişi adı olmamalı (zip biçimi adları şifrelemez)
Write-Host 'Arşive girecek dosyalar (adlarda kişi adı OLMAMALI):'
Get-ChildItem $kaynak -Recurse -File | ForEach-Object { '  ' + $_.FullName.Substring($kaynak.Length + 1) }
$cevap = Read-Host 'Dosya adları kod mu (K01_ses.m4a gibi)? Devam için E yazın'
if ($cevap -notin @('E', 'e')) { Write-Host 'İptal edildi.'; exit 1 }

if (Test-Path $hedef) { Remove-Item $hedef }
Write-Host 'Şifreyi 7-Zip soracak (en az 16 karakter, iki kez girilir).'
Push-Location $kaynak
try {
    & $yedi a -tzip -mem=AES256 -p $hedef '*' -r
    if ($LASTEXITCODE -ne 0) { throw "7-Zip hata kodu: $LASTEXITCODE" }
} finally { Pop-Location }

$bilgi = & $yedi l -slt $hedef | Select-String '^Method = '
Write-Host "Oluşturuldu: $hedef"
Write-Host ('Şifreleme: ' + (($bilgi | Select-Object -First 1).Line))
Write-Host 'Kontrol edip gizli/acik/ içeriğini bilgisayarınızda güvenli bir yere taşıyın.'

