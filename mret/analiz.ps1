# Tablolardaki kodları sayar. Sonucu mret/analiz-sonucu.md dosyasına, rapora
# kopyalanabilir hâlini mret/rapor-tablolari.html dosyasına yazar.
# Hiçbir veri üretmez; yalnızca tablolara girilmiş gerçek kayıtları sayar.
#
# Kullanım (depo klasöründe):
#   powershell -ExecutionPolicy Bypass -File mret\analiz.ps1
#
# Okuduğu tablolar:
#   atlas/oya-kayit-sablonu.csv             oya kayıtları ve ad kodları (Rehber 8.1)
#   kahve/yazili-kaynaklar/ad-havuzu.csv    yazılı kaynaklardaki adlar
#   mret/kodlama-karsilastirma.csv          iki kodlayıcının kodları (Rehber 8.2)
#   mret/tema-kodlari.csv                   görüşmelerdeki temalar (Rehber 8.2)
#   mret/kusak-karsilastirma.csv            iki kuşağın bildiği adlar (Rehber 8.3)

param(
    [string]$Atlas = (Join-Path $PSScriptRoot '..\atlas\oya-kayit-sablonu.csv'),
    [string]$AdHavuzu = (Join-Path $PSScriptRoot '..\kahve\yazili-kaynaklar\ad-havuzu.csv'),
    [string]$Kodlama = (Join-Path $PSScriptRoot 'kodlama-karsilastirma.csv'),
    [string]$Temalar = (Join-Path $PSScriptRoot 'tema-kodlari.csv'),
    [string]$Kusak = (Join-Path $PSScriptRoot 'kusak-karsilastirma.csv'),
    [string]$Cikti = (Join-Path $PSScriptRoot 'analiz-sonucu.md'),
    [string]$CiktiHtml = (Join-Path $PSScriptRoot 'rapor-tablolari.html')
)

$ErrorActionPreference = 'Stop'
$tr = [System.Globalization.CultureInfo]::GetCultureInfo('tr-TR')

function Read-Tablo([string]$Yol) {
    if (-not (Test-Path -LiteralPath $Yol)) { Write-Warning "Tablo bulunamadı: $Yol"; return @() }
    # Excel tabloyu UTF-8 ya da Türkçe Windows (1254) kodlamasıyla, virgül ya da noktalı virgülle kaydedebilir.
    $bayt = [System.IO.File]::ReadAllBytes((Resolve-Path -LiteralPath $Yol).ProviderPath)
    try { $metin = (New-Object System.Text.UTF8Encoding $false, $true).GetString($bayt) }
    catch { $metin = [System.Text.Encoding]::GetEncoding(1254).GetString($bayt) }
    $metin = $metin.TrimStart([char]0xFEFF)
    $ayrac = if (($metin -split '\r?\n', 2)[0].Contains(';')) { ';' } else { ',' }
    $t = @($metin | ConvertFrom-Csv -Delimiter $ayrac)
    # Hücredeki dik çizgi ve satır sonu, çıktı tablosunu bozmasın.
    foreach ($k in $t) {
        foreach ($p in $k.PSObject.Properties) {
            if (-not $p.Value) { continue }
            $p.Value = ($p.Value -replace '\|', '/' -replace '\r?\n', ' ').Trim()
            # ka-bit, KA-BİT ve KA-BIT aynı koddur.
            if ($p.Name -in 'kavram_alani', 'ad_yapisi') {
                $p.Value = $p.Value.ToUpperInvariant().Replace([string][char]0x130, 'I').Replace([string][char]0x131, 'I')
            }
        }
    }
    return $t
}

# "Çilek Oyası" ile "çilek  oyası" aynı ad sayılsın diye küçük harfe çevirir, boşlukları toplar.
function Get-AdAnahtari([string]$Ad) {
    if (-not $Ad) { return '' }
    return ($Ad.Trim().ToLower($tr) -replace '\s*/\s*', '/' -replace '\s+', ' ')
}

function Get-Yuzde($Parca, $Butun) {
    if ($Butun -eq 0) { return '-' }
    return ([math]::Round([decimal]100 * $Parca / $Butun, 1, [MidpointRounding]::AwayFromZero)).ToString('0.0', $tr)
}

# Raporda kod yerine okunur ad görünsün. Listede olmayan kod olduğu gibi yazılır.
$kodAdi = @{
    'KA-BIT' = 'Bitki / çiçek / meyve'; 'KA-HAY' = 'Hayvan'; 'KA-ESY' = 'Eşya / ev / mutfak'
    'KA-DOG' = 'Doğa / gök cisimleri'; 'KA-INS' = 'İnsan / beden / akrabalık'; 'KA-DUY' = 'Duygu / durum'
    'KA-YER' = 'Yer adı'; 'KA-GEO' = 'Biçim / geometri'; 'KA-DIG' = 'Diğer'
    'YP-BAS' = 'Basit'; 'YP-TUR' = 'Türemiş'; 'YP-BIR' = 'Birleşik'
    'YP-TAM' = 'Ad tamlaması'; 'YP-SIF' = 'Sıfat tamlaması'; 'YP-CUM' = 'Cümle / söz öbeği'
}
function Get-KodAdi([string]$Kod) {
    if ($kodAdi.ContainsKey($Kod)) { return "$($kodAdi[$Kod]) ($Kod)" }
    return $Kod
}

function Test-Evet($Deger) { return ((Get-AdAnahtari "$Deger") -eq 'evet') }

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
        Add-Satir "| $(Get-KodAdi $g.Name) | $($g.Count) | $(Get-Yuzde $g.Count $dolu.Count) |"
    }
    Add-Satir "| **Toplam** | **$($dolu.Count)** | |"
    $eksik = @($Adlar).Count - $dolu.Count
    if ($eksik -gt 0) { Add-Satir; Add-Satir "Bu sütunu boş olan ad: $eksik" }
    Add-Satir
}

$kayitlar = @(Read-Tablo $Atlas | Where-Object { "$($_.yoresel_ad)".Trim() })

# Farklı adlar: her ad bir kez. İlk kayıtta boş kalan kod, aynı adın sonraki kaydından alınır.
$gorulen = @{}
$adlar = @(foreach ($k in $kayitlar) {
        $a = Get-AdAnahtari $k.yoresel_ad
        if (-not $gorulen.ContainsKey($a)) { $gorulen[$a] = $k.PSObject.Copy(); $gorulen[$a] }
        else {
            foreach ($s in 'kavram_alani', 'ad_yapisi', 'benzetme') {
                if (-not "$($gorulen[$a].$s)".Trim()) { $gorulen[$a].$s = $k.$s }
            }
        }
    })

Add-Satir "# Analiz sonucu"
Add-Satir
Add-Satir "Bu dosyayı ``mret/analiz.ps1`` yazar; elle düzeltmeyin, tabloyu düzeltip betiği yeniden çalıştırın."
Add-Satir
Add-Satir "## Atlas özeti (Rehber 11.6)"
Add-Satir
$ilceSayisi = @($kayitlar | ForEach-Object { "$($_.ilce)".Trim() } | Where-Object { $_ } | Sort-Object -Unique).Count
$hikayeli = @($kayitlar | Where-Object { (Get-AdAnahtari $_.hikayesi) -notin '', 'yok', 'hayır', '-' }).Count
$izinli = @($kayitlar | Where-Object { Test-Evet $_.yayin_izni }).Count
Add-Satir "| Oya kaydı | Farklı ad | İlçe | Hikâyesi olan oya | Yayın izni olan oya |"
Add-Satir '|---|---|---|---|---|'
Add-Satir "| $($kayitlar.Count) | $($adlar.Count) | $ilceSayisi | $hikayeli | $izinli |"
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
    $ortak = @($kayitlar | Group-Object { Get-AdAnahtari $_.yoresel_ad } | Where-Object { @($_.Group.ilce | Where-Object { $_ } | Sort-Object -Unique).Count -gt 1 })
    Add-Satir "Birden çok ilçede geçen ad: $($ortak.Count)"
    foreach ($o in $ortak) { Add-Satir "- $($o.Name): $((@($o.Group.ilce | Where-Object { $_ } | Sort-Object -Unique)) -join ', ')" }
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

Add-Satir

# --- AS3, AS4: temalar ---
Add-Satir "## AS3 ve AS4: Temalar (Rehber 8.2)"
Add-Satir
$tema = @(Read-Tablo $Temalar | Where-Object { "$($_.tema)".Trim() -and "$($_.gorusme_kodu)".Trim() })
if ($tema.Count) {
    # Bir kişi aynı temadan birkaç kez söz etse de bir kez sayılır.
    $gruplar = @(foreach ($g in ($tema | Group-Object { Get-AdAnahtari $_.tema })) {
            [pscustomobject]@{
                Tema  = $g.Group[0].tema.Trim()
                Kisi  = @($g.Group | ForEach-Object { "$($_.gorusme_kodu)".Trim().ToUpper($tr) } | Sort-Object -Unique).Count
                Kodlar = (@($g.Group | ForEach-Object { "$($_.kod)".Trim() } | Where-Object { $_ } | Sort-Object -Unique) -join ', ')
            }
        })
    $ortakTema = @($gruplar | Where-Object { $_.Kisi -ge 2 } | Sort-Object @{e = 'Kisi'; Descending = $true }, Tema)
    if ($ortakTema.Count) {
        Add-Satir "| Tema | Birleşen kodlar | Katılımcı sayısı (f) |"
        Add-Satir '|---|---|---|'
        foreach ($t in $ortakTema) { Add-Satir "| $($t.Tema) | $($t.Kodlar) | $($t.Kisi) |" }
        Add-Satir
    }
    $tekil = @($gruplar | Where-Object { $_.Kisi -lt 2 })
    if ($tekil.Count) { Add-Satir "Tek kişide geçen, tema sayılmayan anlatılar: $((@($tekil.Tema)) -join ', ')" }
} else {
    Add-Satir "Tema kaydı yok."
}
Add-Satir

# --- AS5: kuşaklar ---
Add-Satir "## AS5: Kuşak karşılaştırması (Rehber 8.3)"
Add-Satir
$kisiler = @(Read-Tablo $Kusak | Where-Object { "$($_.kisi_kodu)".Trim() })
if ($kisiler.Count) {
    $hatali = @()
    $gorulenKisi = @{}
    $olcum = @{ 'ileri' = @(); 'genç' = @() }
    foreach ($k in $kisiler) {
        $grup = Get-AdAnahtari $k.grup
        $gosterilen = 0; $bilinen = 0
        $sayiTamam = [int]::TryParse("$($k.gosterilen_oya)".Trim(), [ref]$gosterilen) -and [int]::TryParse("$($k.bilinen_ad)".Trim(), [ref]$bilinen)
        if (-not $olcum.ContainsKey($grup)) { $hatali += "$($k.kisi_kodu): grup 'ileri' ya da 'genç' olmalı"; continue }
        if (-not $sayiTamam -or $gosterilen -le 0 -or $bilinen -lt 0 -or $bilinen -gt $gosterilen) { $hatali += "$($k.kisi_kodu): gosterilen_oya / bilinen_ad sayıları hatalı"; continue }
        $kisi = Get-AdAnahtari $k.kisi_kodu
        if ($gorulenKisi.ContainsKey($kisi)) { $hatali += "$($k.kisi_kodu): aynı kişi ikinci kez yazılmış"; continue }
        $gorulenKisi[$kisi] = $true
        foreach ($s in 'oya_yapiyor', 'hikaye_anlatti') {
            if ((Get-AdAnahtari $k.$s) -notin '', 'evet', 'hayır') { $hatali += "$($k.kisi_kodu): $s yalnızca Evet ya da Hayır olmalı"; $k.$s = '' }
        }
        $olcum[$grup] += [pscustomobject]@{ G = $gosterilen; B = $bilinen; Yapiyor = $k.oya_yapiyor; Hikaye = $k.hikaye_anlatti }
    }
    function Get-Bilme($Liste) {
        if (@($Liste).Count -eq 0) { return '-' }
        $b = ($Liste | Measure-Object B -Sum).Sum; $g = ($Liste | Measure-Object G -Sum).Sum
        return "%$(Get-Yuzde $b $g) ($b/$g)"
    }
    # Boş bırakılan cevap "Hayır" sayılmaz, hesaba katılmaz.
    function Get-EvetOrani($Liste, [string]$Alan) {
        $cevap = @($Liste | Where-Object { "$($_.$Alan)".Trim() })
        if ($cevap.Count -eq 0) { return '-' }
        $e = @($cevap | Where-Object { Test-Evet $_.$Alan }).Count
        return "%$(Get-Yuzde $e $cevap.Count) ($e/$($cevap.Count))"
    }
    $i = @($olcum['ileri']); $y = @($olcum['genç'])
    Add-Satir "| Ölçüt | İleri yaş (n = $($i.Count)) | Genç (n = $($y.Count)) |"
    Add-Satir '|---|---|---|'
    Add-Satir "| Gösterilen oyaların adını bilme oranı | $(Get-Bilme $i) | $(Get-Bilme $y) |"
    Add-Satir "| Oya yapabilenler | $(Get-EvetOrani $i 'Yapiyor') | $(Get-EvetOrani $y 'Yapiyor') |"
    Add-Satir "| En az bir oya hikâyesi anlatanlar | $(Get-EvetOrani $i 'Hikaye') | $(Get-EvetOrani $y 'Hikaye') |"
    if ($hatali.Count) {
        Add-Satir
        Add-Satir "**Sayılmayan satırlar ve cevaplar (düzeltin):**"
        $hatali | ForEach-Object { Add-Satir "- $_" }
    }
} else {
    Add-Satir "Kuşak karşılaştırması kaydı yok."
}

$utf8 = New-Object System.Text.UTF8Encoding $false
[System.IO.File]::WriteAllText([System.IO.Path]::GetFullPath($Cikti), (($satirlar -join "`n") + "`n"), $utf8)

# --- Aynı sonucu Word'e kopyalanabilir tablolara çevirir ---
function ConvertTo-Html([string]$Metin) {
    $m = $Metin -replace '&', '&amp;' -replace '<', '&lt;' -replace '>', '&gt;'
    return ($m -replace '\*\*(.+?)\*\*', '<b>$1</b>' -replace '`', '')
}
$h = New-Object System.Collections.Generic.List[string]
$h.Add('<!doctype html><html lang="tr"><meta charset="utf-8"><title>Rapor tabloları</title><style>body{font:12pt "Times New Roman",serif;max-width:17cm;margin:1cm auto;padding:0 12px}table{border-collapse:collapse;width:100%;margin:6pt 0 12pt}td,th{border:1px solid #000;padding:3pt 5pt;font-size:10pt;text-align:left}th{background:#eee}</style><body>')
$tablo = $false; $liste = $false
foreach ($s in $satirlar) {
    $satir = $s.Trim()
    if ($tablo -and -not $satir.StartsWith('|')) { $h.Add('</table>'); $tablo = $false }
    if ($liste -and -not $satir.StartsWith('- ')) { $h.Add('</ul>'); $liste = $false }
    if (-not $satir -or $satir -match '^\|(-+\|)+$') { continue }
    if ($satir.StartsWith('|')) {
        $etiket = 'td'
        if (-not $tablo) { $h.Add('<table>'); $tablo = $true; $etiket = 'th' }
        $huc = $satir.Trim('|').Split('|') | ForEach-Object { "<$etiket>$(ConvertTo-Html $_.Trim())</$etiket>" }
        $h.Add("<tr>$($huc -join '')</tr>")
    } elseif ($satir.StartsWith('- ')) {
        if (-not $liste) { $h.Add('<ul>'); $liste = $true }
        $h.Add("<li>$(ConvertTo-Html $satir.Substring(2))</li>")
    } elseif ($satir -match '^(#+) (.+)$') {
        $n = $Matches[1].Length; $h.Add("<h$n>$(ConvertTo-Html $Matches[2])</h$n>")
    } else { $h.Add("<p>$(ConvertTo-Html $satir)</p>") }
}
if ($tablo) { $h.Add('</table>') }
if ($liste) { $h.Add('</ul>') }
$h.Add('</body></html>')
[System.IO.File]::WriteAllText([System.IO.Path]::GetFullPath($CiktiHtml), ($h -join "`n"), $utf8)

Write-Host "Yazıldı: $Cikti ve $CiktiHtml ($($kayitlar.Count) kayıt, $($adlar.Count) farklı ad)"
