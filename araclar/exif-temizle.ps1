# Fotoğraflardaki gizli bilgileri (GPS konumu, telefon modeli, tarih vb.) siler.
# Telefon fotoğrafları çekildiği evin konumunu taşır; atlasa yüklemeden ÖNCE çalıştırın.
# Kullanım:
#   powershell -ExecutionPolicy Bypass -File araclar\exif-temizle.ps1                  (atlas/fotograflar)
#   powershell -ExecutionPolicy Bypass -File araclar\exif-temizle.ps1 C:\baska\klasor
# Sonunda bütün fotoğraflarda konum kalmadığını kontrol eder; kalırsa hata verir.

param([string]$Klasor)
$ErrorActionPreference = 'Stop'
$depo = Split-Path -Parent $PSScriptRoot
if (-not $Klasor) { $Klasor = Join-Path $depo 'atlas\fotograflar' }

$exif = (Get-Command exiftool -ErrorAction SilentlyContinue).Source
if (-not $exif) {
    $exif = @("$env:LOCALAPPDATA\Programs\ExifTool\ExifTool.exe", "$env:ProgramFiles\ExifTool\exiftool.exe") |
        Where-Object { Test-Path $_ } | Select-Object -First 1
}
if (-not $exif) { throw 'ExifTool bulunamadı. Kurun: winget install OliverBetz.ExifTool' }

$uzantilar = '.jpg', '.jpeg', '.png', '.heic', '.tif', '.tiff', '.webp'
$fotolar = Get-ChildItem $Klasor -File -Recurse | Where-Object { $_.Extension.ToLower() -in $uzantilar }
if (-not $fotolar) { Write-Host "Fotoğraf yok: $Klasor"; exit 0 }

Write-Host "$($fotolar.Count) fotoğraf temizleniyor..."
# Görüntü yönü (Orientation) korunur ki fotoğraf yan dönmesin
& $exif -q -overwrite_original -all= -tagsFromFile '@' -Orientation $fotolar.FullName
if ($LASTEXITCODE -ne 0) { throw "Bazı fotoğraflar temizlenemedi (yukarıdaki Error satırlarına bakın). Bunları atlasa yüklemeyin." }

$kalan = & $exif -q -q -if '$GPSLatitude or $GPSLongitude or $GPSPosition' -p '$FileName' $fotolar.FullName
if ($kalan) { throw "Konum bilgisi hâlâ var: $($kalan -join ', ')" }
Write-Host 'Tamam: hiçbir fotoğrafta konum bilgisi kalmadı.'

