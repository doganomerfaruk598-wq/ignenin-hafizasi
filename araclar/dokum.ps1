# Görüşme ses kayıtlarını BİLGİSAYARDA (internete göndermeden) Türkçe metne döker.
# Girdi: gizli/acik/ içindeki ses dosyaları (m4a, mp3, wav, ogg, aac, amr, 3gp, mp4)
# Çıktı: aynı klasörde K03_ses.txt (düz metin) ve K03_ses.srt (zaman damgalı)
# Kullanım:
#   powershell -ExecutionPolicy Bypass -File araclar\dokum.ps1                 (gizli/acik içindeki tüm kayıtlar)
#   powershell -ExecutionPolicy Bypass -File araclar\dokum.ps1 gizli\acik\K03_ses.m4a
# Gerekenler: FFmpeg ve whisper.cpp (bkz. ARACLAR.md). Çıkan metni elle düzeltin:
# özellikle oya adlarını ve ağız özelliklerini, duyulduğu gibi.

param([string[]]$Dosyalar)
$ErrorActionPreference = 'Stop'
$depo = Split-Path -Parent $PSScriptRoot
$whisperKlasor = if ($env:WHISPER_DIR) { $env:WHISPER_DIR } else { Join-Path $env:USERPROFILE 'araclar\whisper' }
$cli   = Join-Path $whisperKlasor 'Release\whisper-cli.exe'
$model = Get-ChildItem $whisperKlasor -Filter 'ggml-*.bin' -ErrorAction SilentlyContinue | Select-Object -First 1
$ffmpeg = (Get-Command ffmpeg -ErrorAction SilentlyContinue).Source

if (-not (Test-Path $cli)) { throw "whisper-cli bulunamadı: $cli  (ARACLAR.md'ye bakın)" }
if (-not $model)           { throw "Model dosyası (ggml-*.bin) bulunamadı: $whisperKlasor" }
if (-not $ffmpeg)          { throw 'FFmpeg bulunamadı. Kurun: winget install Gyan.FFmpeg' }

if (-not $Dosyalar) {
    $acik = Join-Path $depo 'gizli\acik'
    $Dosyalar = Get-ChildItem $acik -File -Recurse -ErrorAction SilentlyContinue |
        Where-Object { $_.Extension -in '.m4a', '.mp3', '.wav', '.ogg', '.aac', '.amr', '.3gp', '.mp4' } |
        ForEach-Object FullName
    if (-not $Dosyalar) { throw "Dökülecek ses dosyası yok: $acik" }
}

foreach ($d in $Dosyalar) {
    $d = (Resolve-Path $d).Path
    $cikti = Join-Path (Split-Path $d) ([IO.Path]::GetFileNameWithoutExtension($d))
    $wav = Join-Path ([IO.Path]::GetTempPath()) ([guid]::NewGuid().ToString() + '.wav')
    try {
        Write-Host "Dönüştürülüyor: $d"
        & $ffmpeg -hide_banner -loglevel error -y -i $d -ar 16000 -ac 1 -c:a pcm_s16le $wav
        if ($LASTEXITCODE -ne 0) { throw "FFmpeg hata kodu: $LASTEXITCODE" }
        Write-Host 'Metne dökülüyor (uzun kayıtlarda birkaç dakika sürebilir)...'
        & $cli -m $model.FullName -l tr -f $wav -otxt -osrt -of $cikti -np
        if ($LASTEXITCODE -ne 0) { throw "whisper hata kodu: $LASTEXITCODE" }
        Write-Host "Bitti: $cikti.txt ve $cikti.srt"
    } finally {
        if (Test-Path $wav) { Remove-Item $wav }
    }
}
Write-Host 'Hatırlatma: dökümdeki kişi/köy/aile adlarını kodla değiştirin; tam döküm yalnızca şifreli arşive girer.'

