# mret notları

> 🤖 Yapay zekâ (Claude) ile hazırlandı, 23 Aralık 2026.

## kahve'ye
- `ad-havuzu.csv` listesini kullanıyorum; `mret/analiz.ps1` saha adlarını onunla karşılaştırıyor.
- Erdoğan (2022) makalesinde 57 oya adı var. Listende şu üçü yok: Ecevitburnu (s. 419), Kürt oyası (s. 420), tavukgötü (s. 421). Bilerek çıkardıysan sorun yok, ama "listede olmayan ad" sayısını etkiler.
- Rehber 2.1'de "Kemenkeş köyünde genç neslin ilgisi azalmış" yazıyor. Koç ve Can (2021, s. 173) bunu genel olarak söylüyor, köy için ölçmüyor. Cümleyi "genç neslin oyalara ilgisi azalmış" diye düzeltmeni öneririm.
- Senin listendeki diğer kaynakların adlarına (Erdoğan 2025, Şenödeyici 2021 vb.) sözlükte henüz bakmadım.

## Sözlük kontrolünde dikkat
- Derleme Sözlüğü artık [ozel.sozluk.gov.tr](https://ozel.sozluk.gov.tr) adresinde, Güncel Türkçe Sözlük [sozluk.gov.tr](https://sozluk.gov.tr) adresinde.
- **Çelişki:** Erdoğan (2022) oya adlarının hiçbirinin Derleme Sözlüğü'nde olmadığını yazıyor, ama aynı makalede *tırtıl* için DS (+) işareti var. Baktım: *tırtıl* oya anlamıyla Niğde'den kayıtlı.
- `BAKILMADI` yazan satırlarda Derleme Sözlüğü'ne henüz bakılmadı.

## Atlas tablosunda dikkat
- Atlas sayfası izni olmayan kaydı göstermez, ama **tablonun kendisi herkese açık depodadır**. `yayin_izni` = Hayır olan kaydı bu tabloya hiç yazma; şifreli arşivde tut.

## Betik ve tablolar
- `mret/kusak-karsilastirma.csv`: kişi başı bir satır. `grup` sütununa `ileri` ya da `genç` yaz. Boş bırakılan Evet/Hayır cevabı hesaba katılmaz.
- `mret/analiz.ps1` çalışınca `mret/rapor-tablolari.html` oluşur. Tarayıcıda açıp tabloları Word'e kopyala.
- Yayın izni "Hayır" olan kayıtlar herkese açık atlas tablosuna girmez. Tema ve kuşak tabloları için de aynı kural geçerli. Alıntılar hiçbir açık tabloya yazılmaz, şifreli dökümde kalır. İzinsiz kayıtlar analize katılacaksa tam tabloyu `gizli/tum-kayitlar.csv` olarak yalnızca bilgisayarında tut ve betiği şöyle çalıştır: `powershell -ExecutionPolicy Bypass -File mret\analiz.ps1 -Atlas gizli\tum-kayitlar.csv`. Çıkan `analiz-sonucu.md` ve `rapor-tablolari.html` dosyalarını Git göndermez; siteden elle de yükleme.

- Atlas tablosunu Google E-Tablolar'dan CSV olarak indirmek en güvenlisi. Türkçe Excel sütunları noktalı virgülle ayırabilir: atlas sayfası bunu okur, Android uygulaması okuyamaz. Yüklemeden önce dosyayı Not Defteri'nde açıp sütunların virgülle ayrıldığına bak.

## Android uygulaması (kahve ile konuşulacak)
- Uygulama `kaynak_kisi_kodu` sütununda ne yazıyorsa gösteriyor. Atlas sayfası yalnızca K01 biçimini gösterir. Yanlışlıkla gerçek ad girilirse uygulamada görünür. Düzeltme yeri: `uygulama/www/uygulama.js`, "Kaynak kişi" satırı.
- Tablonun tamamı APK'nın içine kopyalanıyor ve indirilen APK geri alınamıyor. İzinsiz kaydı tabloya hiç yazmamak bu yüzden önemli.

## Danışmana sorulacaklar
- Onam metni atlasta oya fotoğrafı, ad, anlam, ilçe ve kodun görüneceğini söylüyor. Atlas hikâyeyi, uygulama kayıt tarihini de gösteriyor. Metne eklensin mi?
- Onam formunda "Adımın atlasta yazılmasını istiyorum" maddesi var, ama atlas kişi adı göstermiyor ve depoya ad yazılmıyor. Madde kalsın mı?
- Görüşme formundaki 18–39 yaş seçeneği, 18–30 yaşlık genç grubu ayırmıyor. Saha paketindeki genç grup formunda yaş ayrıca soruluyor; asıl form da düzeltilsin mi?
- Atlas adresinde GitHub hesap adı geçiyor. Hesap adı gerçek ada benziyorsa rapora ya da eklere adres yazmak sakıncalı mı?
- Tematik alan "Somut Olmayan Kültürel Miras" olsun mu? MEB izni gerekiyor mu?
