# Sivas Oyaları Atlası: Android uygulaması

**Telefona indir:** [sivas-oyalari.apk](https://github.com/doganomerfaruk598-wq/ignenin-hafizasi/releases/download/uygulama/sivas-oyalari.apk)

Kurarken telefon "bilinmeyen kaynaklardan yükleme" izni isteyebilir; izin verip devam edin.

## Ne yapar?
- Atlas tablosundaki (`atlas/oya-kayit-sablonu.csv`) oyaları kartlar hâlinde gösterir.
- Oya adı, anlam, motif ve hikâye içinde arama yapar; ilçeye ve oya türüne göre süzer.
- Her oya için fotoğrafları, yöresel adı, diğer adlarını, motifi, anlamı, hikâyesi ve kaynak kişi kodunu gösterir.
- İlçeler sayfasında Sivas'ın 17 ilçesinde kaç oya derlendiği görünür.
- Yalnızca `yayin_izni` sütunu **Evet** olan oyalar gösterilir.

## Veri nasıl güncellenir?
Uygulamayı yeniden kurmaya gerek yoktur. İnternet varsa uygulama her açılışta depodaki en güncel tabloyu okur. İnternet yoksa uygulamanın içindeki son kopyayı kullanır.

Tabloya ya da fotoğraflara her ekleme yapıldığında GitHub uygulamayı kendiliğinden yeniden derler ve yukarıdaki bağlantıdaki APK güncellenir (birkaç dakika sürer).

## Dosyalar
| Dosya | Ne işe yarar |
|---|---|
| `www/index.html` | Sayfanın iskeleti: başlık, menü |
| `www/stil.css` | Renkler ve yerleşim (Sivas yazmalarındaki krem, kiremit ve yeşil) |
| `www/uygulama.js` | Tabloyu okuma, arama, süzme ve sayfalar |
| `veri-kopyala.js` | Derlemeden önce tabloyu ve fotoğrafları uygulamanın içine kopyalar |
| `capacitor.config.json` | Uygulamanın adı ve kimliği |
| `../.github/workflows/apk.yml` | GitHub'da APK derleme adımları |

Uygulama, web sayfasını Android uygulamasına dönüştüren [Capacitor](https://capacitorjs.com/) ile paketlenir.
