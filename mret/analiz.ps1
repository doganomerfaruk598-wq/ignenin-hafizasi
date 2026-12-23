# Atlas tablosundaki kodları sayar ve sonucu mret/analiz-sonucu.md dosyasına yazar.
# Hiçbir veri üretmez; yalnızca tablolara girilmiş gerçek kayıtları sayar.
#
# Kullanım (depo klasöründe):
#   powershell -ExecutionPolicy Bypass -File mret\analiz.ps1
#
# Okuduğu tablolar:
#   atlas/oya-kayit-sablonu.csv             oya kayıtları ve ad kodları (Rehber 8.1)
#   kahve/yazili-kaynaklar/ad-havuzu.csv    yazılı kaynaklardaki adlar
#   mret/kodlama-karsilastirma.csv          iki kodlayıcının kodları (Rehber 8.2)

param(
    [string]$Atlas = (Join-Path $PSScriptRoot '..\atlas\oya-kayit-sablonu.csv'),
    [string]$AdHavuzu = (Join-Path $PSScriptRoot '..\kahve\yazili-kaynaklar\ad-havuzu.csv'),
    [string]$Kodlama = (Join-Path $PSScriptRoot 'kodlama-karsilastirma.csv'),
    [string]$Cikti = (Join-Path $PSScriptRoot 'analiz-sonucu.md')
)

$ErrorActionPreference = 'Stop'
$tr = [System.Globalization.CultureInfo]::GetCultureInfo('tr-TR')

function Read-Tablo([string]$Yol) {
    if (-not (Test-Path -LiteralPath $Yol)) { return @() }
    return @(Import-Csv -LiteralPath $Yol -Encoding UTF8)
}

# "Çilek Oyası" ile "çilek  oyası" aynı ad sayılsın diye küçük harfe çevirir, boşlukları toplar.
function Get-AdAnahtari([string]$Ad) {
    if (-not $Ad) { return '' }
    return ($Ad.Trim().ToLower($tr) -replace '\s+', ' ')
}

function Get-Yuzde($Parca, $Butun) {
    if ($Butun -eq 0) { return '-' }
    return ([math]::Round(100.0 * $Parca / $Butun, 1)).ToString('0.0', $tr)
}

$satirlar = New-Object System.Collections.Generic.List[string]
function Add-Satir([string]$Metin = '') { $satirlar.Add($Metin) }

# Bir sütundaki kodları sayar. Aynı ad birden çok kayıtta geçse de bir kez sayılır.
function Add-Sayim([string]$Baslik, [string]$Sutun, $Adlar) {
    Add-Satir "### $Baslik"
    Add-Satir
    $dolu = @($Adlar | Where-Object { "$($_.$Sutun)".Trim() })
    if ($dolu.Count -eq 0) {
        Add-Satir "Kodlanmış kayıt yok."
        Add-Satir
        return
    }
    Add-Satir "| Kod | Ad sayısı (f) | % |"
    Add-Satir '|---|---|---|'
    foreach ($g in ($dolu | Group-Object { "$($_.$Sutun)".Trim() } | Sort-Object @{e = 'Count'; Descending = $true }, Name)) {
        Add-Satir "| $($g.Name) | $($g.Count) | $(Get-Yuzde $g.Count $dolu.Count) |"
    }
    Add-Satir "| **Toplam** | **$($dolu.Count)** | |"
    $eksik = @($Adlar).Count - $dolu.Count
    if ($eksik -gt 0) { Add-Satir; Add-Satir "Bu sütunu boş olan ad: $eksik" }
    Add-Satir
}

$kayitlar = @(Read-Tablo $Atlas | Where-Object { "$($_.yoresel_ad)".Trim() })

# Farklı adlar: her adın ilk kaydı
$gorulen = @{}
$adlar = @(foreach ($k in $kayitlar) {
        $a = Get-AdAnahtari $k.yoresel_ad
        if (-not $gorulen.ContainsKey($a)) { $gorulen[$a] = $true; $k }
    })

Add-Satir "# Analiz sonucu"
Add-Satir
Add-Satir "Bu dosyayı ``mret/analiz.ps1`` yazar; elle düzeltmeyin, tabloyu düzeltip betiği yeniden çalıştırın."
Add-Satir
Add-Satir "- Oya kaydı: $($kayitlar.Count)"
Add-Satir "- Farklı ad: $($adlar.Count)"
Add-Satir

# --- AS1 ---
Add-Satir "## AS1: Ad analizi (Rehber 8.1)"
Add-Satir
Add-Sayim "Adın kaynağı" 'kavram_alani' $adlar
Add-Sayim "Adın yapısı" 'ad_yapisi' $adlar
Add-Sayim "Benzetme / mecaz" 'benzetme' $adlar

# Aynı ad farklı kayıtlarda farklı kodlanmışsa uyarır.
$celiski = @(foreach ($g in ($kayitlar | Group-Object { Get-AdAnahtari $_.yoresel_ad })) {
        foreach ($s in 'kavram_alani', 'ad_yapisi', 'benzetme') {
            $d = @($g.Group | ForEach-Object { "$($_.$s)".Trim() } | Where-Object { $_ } | Sort-Object -Unique)
            if ($d.Count -gt 1) { "- $($g.Name): $s = $($d -join ' / ')" }
        }
    })
if ($celiski.Count) {
    Add-Satir "### Düzeltilecek: aynı ada farklı kod verilmiş"
    Add-Satir
    $celiski | ForEach-Object { Add-Satir $_ }
    Add-Satir
}

# --- AS2 ---
Add-Satir "## AS2: İlçeler"
Add-Satir
if ($kayitlar.Count) {
    Add-Satir "| İlçe | Oya kaydı | Farklı ad | Adlar |"
    Add-Satir '|---|---|---|---|'
    foreach ($g in ($kayitlar | Group-Object ilce | Sort-Object Name)) {
        $ilceAdlari = @($g.Group | ForEach-Object { Get-AdAnahtari $_.yoresel_ad } | Sort-Object -Unique)
        Add-Satir "| $($g.Name) | $($g.Count) | $($ilceAdlari.Count) | $($ilceAdlari -join ', ') |"
    }
    Add-Satir
    $ortak = @($kayitlar | Group-Object { Get-AdAnahtari $_.yoresel_ad } | Where-Object { @($_.Group.ilce | Sort-Object -Unique).Count -gt 1 })
    Add-Satir "Birden çok ilçede geçen ad: $($ortak.Count)"
    foreach ($o in $ortak) { Add-Satir "- $($o.Name): $((@($o.Group.ilce | Sort-Object -Unique)) -join ', ')" }
} else {
    Add-Satir "Kayıt yok."
}
Add-Satir

# --- Yazılı kaynaklarla karşılaştırma ---
Add-Satir "## Sahada derlenen adlar yazılı kaynaklarda var mı?"
Add-Satir
$havuz = Read-Tablo $AdHavuzu
if ($havuz.Count -eq 0) {
    Add-Satir "``ad-havuzu.csv`` boş; karşılaştırma yapılmadı."
} elseif ($adlar.Count -eq 0) {
    Add-Satir "Sahadan ad yok; karşılaştırma yapılmadı."
} else {
    $havuzAdlari = @{}
    foreach ($h in $havuz) { $a = Get-AdAnahtari $h.oya_adi; if ($a) { $havuzAdlari[$a] = $true } }
    $yok = @($adlar | Where-Object { -not $havuzAdlari.ContainsKey((Get-AdAnahtari $_.yoresel_ad)) })
    Add-Satir "- Yazılı kaynak listesindeki ad: $($havuzAdlari.Count)"
    Add-Satir "- Sahadaki $($adlar.Count) addan listede **olmayan**: $($yok.Count) (%$(Get-Yuzde $yok.Count $adlar.Count))"
    foreach ($y in $yok) { Add-Satir "  - $($y.yoresel_ad.Trim())" }
    Add-Satir
    Add-Satir "Yazım farkı olan adları (bitişik/ayrı) elle kontrol edin. Rapora `"taranan kaynaklarda bulunamadı`" diye yazın."
}
Add-Satir

# --- Kodlayıcı uyuşması ---
Add-Satir "## Kodlayıcı uyuşması (Rehber 8.2)"
Add-Satir
$kod = @(Read-Tablo $Kodlama | Where-Object { "$($_.kod_mret)".Trim() -and "$($_.kod_kahve)".Trim() })
if ($kod.Count) {
    $ayni = @($kod | Where-Object { (Get-AdAnahtari $_.kod_mret) -eq (Get-AdAnahtari $_.kod_kahve) }).Count
    Add-Satir "- İki kişinin de kodladığı bölüm: $($kod.Count)"
    Add-Satir "- Görüş birliği: $ayni, ayrılık: $($kod.Count - $ayni)"
    Add-Satir "- **Uyuşma oranı: %$(Get-Yuzde $ayni $kod.Count)**"
} else {
    Add-Satir "Karşılaştırılacak kodlama yok."
}

[System.IO.File]::WriteAllText([System.IO.Path]::GetFullPath($Cikti), (($satirlar -join "`n") + "`n"), (New-Object System.Text.UTF8Encoding $false))
Write-Host "Yazıldı: $Cikti ($($kayitlar.Count) kayıt, $($adlar.Count) farklı ad)"
