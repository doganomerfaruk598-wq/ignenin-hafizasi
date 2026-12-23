# Araçlar

Projede kullanılan ücretsiz araçlar, ne işe yaradıkları ve nasıl çalıştırıldıkları.
Komutlar depo klasöründe PowerShell'de çalıştırılır.

## Kurulu araçlar

| Araç | Ne için | Kurulum (yeni bilgisayarda) |
|---|---|---|
| **7-Zip** | Gizli dosyaları AES-256 şifreli zip yapmak | 7-zip.org |
| **ExifTool** | Fotoğraflardaki GPS konumu ve cihaz bilgisini silmek | `winget install OliverBetz.ExifTool` |
| **FFmpeg** | Telefon ses kayıtlarını dönüştürmek, atlas görsellerini küçültmek | `winget install Gyan.FFmpeg` |
| **whisper.cpp** + `large-v3-turbo` modeli | Ses kayıtlarını **internete göndermeden** Türkçe metne dökmek | Aşağıya bakın |
| **QualCoder** | Görüşme dökümlerini kodlamak, tema çıkarmak, kodlayıcı karşılaştırması | github.com/ccbogel/QualCoder → Releases |
| **Zotero** | Kaynakları toplamak, APA kaynakçası üretmek | `winget install DigitalScholar.Zotero` |
| **GitHub Desktop** | Komut satırı bilmeden depoya gönderim yapmak | `winget install GitHub.GitHubDesktop` |
| **VS Code eklentileri** | Markdown All in One, markdownlint, Rainbow CSV, Edit CSV | VS Code → Eklentiler |
| **Ruby + Jekyll** | Atlas sitesini yerelde önizlemek (isteğe bağlı) | `winget install RubyInstallerTeam.RubyWithDevKit.3.3` |

Elle yapılması gereken tek kurulum: **Zotero Connector** tarayıcı eklentisi (zotero.org/download/connectors). DergiPark ve YÖK Tez sayfalarında tek tıkla kaynak kaydeder.

## Betikler (`araclar/`)

| Betik | Ne yapar |
|---|---|
| `sifrele.ps1` | `gizli/acik/` → `gizli/gizli-arsiv-GGAAYYYY.zip` (AES-256; şifreyi 7-Zip sorar) |
| `coz.ps1 <arşiv>` | Şifreli arşivi `gizli/acik/` klasörüne açar |
| `dokum.ps1 [ses dosyası]` | Ses kaydını yerelde metne döker; yanına `.txt` ve zaman damgalı `.srt` yazar. Dosya verilmezse `gizli/acik/` içindeki tüm kayıtları döker |
| `exif-temizle.ps1 [klasör]` | Fotoğraflardan konum/cihaz bilgisini siler (varsayılan `atlas/fotograflar`); konum kalırsa hata verir |

Örnek:

```powershell
powershell -ExecutionPolicy Bypass -File araclar\dokum.ps1 gizli\acik\K03_ses.m4a
powershell -ExecutionPolicy Bypass -File araclar\exif-temizle.ps1
```

### Döküm hakkında
- whisper.cpp ve model `%USERPROFILE%\araclar\whisper` klasöründe olmalıdır (başka yerdeyse `WHISPER_DIR` ortam değişkeniyle gösterin).
- Kurulum: github.com/ggml-org/whisper.cpp → Releases → `whisper-blas-bin-x64.zip` dosyasını bu klasöre açın; huggingface.co/ggerganov/whisper.cpp adresinden `ggml-large-v3-turbo-q5_0.bin` modelini aynı klasöre indirin.
- Otomatik döküm **taslaktır**. Oya adlarını, ağız özelliklerini ve kişi adlarını mutlaka kaydı dinleyerek düzeltin; kişi/köy adlarını kodla değiştirin.
- Kayıtları internete yükleyen döküm servisleri, onam formunda izin alınmadıkça kullanılmaz.

## Dijital Kültür Atlası sitesi

Atlasın Android uygulaması bu depodadır: [uygulama/](uygulama/README.md). Aşağıdaki web sitesi isteğe bağlı ikinci seçenektir ve henüz yayımlanmamıştır.

Site ayrı bir depoda tutulur: `sivas-oyalari-atlas` ([CollectionBuilder-CSV](https://github.com/CollectionBuilder/collectionbuilder-csv) şablonu; harita, ilçe ve oya türüne göre gezinme, arama, veri indirme).

Akış:
1. Bu depoda `atlas/oya-kayit-sablonu.csv` ve `atlas/fotograflar/` doldurulur.
2. Atlas klasöründe `powershell -ExecutionPolicy Bypass -File araclar\atlas-aktar.ps1` çalıştırılır. Yalnızca `yayin_izni = Evet` olan oyalar aktarılır, fotoğraflar temizlenir. `kaynak_kisi_kodu` alanında gerçek ad görürse betik durur.
3. Atlas deposu GitHub'a gönderilince site GitHub Actions ile yayımlanır.

## Neden bunlar seçilmedi?
- **Taguette**: QualCoder ile aynı işi görür; iki kodlama aracı ekip içinde karışıklık yaratır.
- **Wax / ayrı Leaflet sitesi**: CollectionBuilder-CSV haritayı (Leaflet) zaten içerir.
