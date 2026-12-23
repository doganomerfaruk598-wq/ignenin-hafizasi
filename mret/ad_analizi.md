# Oya adlarının dil analizi (AS1, AS2)

> 🤖 **Yapay zekâ taslağı** (Claude, 23 Aralık 2026). mret okuyup kendi cümleleriyle düzeltecek; rapordaki yapay zekâ beyanına yazılacak.
>
> Henüz sahadan ad girilmedi. Bu dosyadaki boşluklar yalnızca gerçek görüşme kayıtlarıyla doldurulur.

## Nasıl yapılır?
1. Oya kaydını `atlas/oya-kayit-sablonu.csv` tablosuna gir.
2. Aynı satırda aşağıdaki sütunları doldur.
3. `powershell -ExecutionPolicy Bypass -File mret\analiz.ps1` çalıştır. Sayımlar `mret/analiz-sonucu.md` dosyasına yazılır.
4. Sayıları aşağıdaki "Bulgular" bölümüne geçir ve kendi cümlenle yorumla.

## Sütunlar

| Sütun | Ne yazılır? |
|---|---|
| `kavram_alani` | Adın kaynağı: `KA-BIT`, `KA-HAY`, `KA-ESY`, `KA-DOG`, `KA-INS`, `KA-DUY`, `KA-YER`, `KA-GEO`, `KA-DIG` |
| `ad_yapisi` | Adın yapısı: `YP-BAS`, `YP-TUR`, `YP-BIR`, `YP-TAM`, `YP-SIF`, `YP-CUM` |
| `benzetme` | `Var` ya da `Yok` |
| `agiz_ozelligi` | Söyleyişte duyulan fark. Yoksa boş bırak |
| `sozluk_karsiligi` | Sözlükte bulunan anlam ve sözlüğün adı (GTS: Güncel Türkçe Sözlük, DS: Derleme Sözlüğü) |
| `kod_gerekcesi` | Bu kodu neden verdiğin. Emin değilsen `TARTIŞMALI` yaz |

Kodların açıklaması: Araştırma Rehberi, Bölüm 8.1.

## Karar kuralları
- Her sütuna **tek kod** yazılır. İki kod uyuyorsa adın ilk sözcüğüne göre karar ver, ötekini `kod_gerekcesi` sütununa yaz.
- Sondaki "oyası" sözcüğü türü bildirir. Kavram alanını belirlerken ona değil, önündeki sözcüğe bak.
- Yapıyı belirlerken adın tamamına bak. Kaynak kişi "oyası" demeden yalnızca tek sözcük söylediyse adı öyle kaydet.
- Bitişik ya da ayrı yazım tek başına kanıt değildir. Birleşik mi tamlama mı olduğunu Rehber 8.1'de kahve'nin gösterdiği kaynağa (Şen ve Kara, 2019, s. 3) göre belirle.
- Aynı ad her kayıtta aynı kodu alır. Betik farklı kodlananları listeler.
- Sözlüğe bakmadan "sözlükte yok" yazma. Baktığını `mret/sozluk-kontrolu.csv` tablosuna işle.

## Bulgular

> ✍️ **Araştırılacak:** Aşağıdaki boşluklar saha kayıtlarından sonra doldurulacak.

### AS1: Adların özellikleri
- İncelenen farklı ad sayısı: ___
- En sık görülen kavram alanı: ___ (f = ___, % ___)
- En sık görülen yapı: ___ (f = ___, % ___)
- Benzetme taşıyan ad: ___ (% ___)
- Ağız özelliği taşıyan adlar ve gerekçeleri: ___

### AS2: İlçeler arası fark
Karşılaştırma adla değil **motifle** başlar: aynı motifi gösteren fotoğraflar yan yana konur, sonra adlarına bakılır.

| Motif (oya kodları) | İlçe 1 ve adı | İlçe 2 ve adı | Aynı ad mı? | Not |
|---|---|---|---|---|
| | | | | |

### Yazılı kaynaklarda bulunmayan adlar
- Taranan kaynaklarda bulunamayan ad sayısı: ___ / ___
- "Hiçbir yerde yok" değil, "taranan kaynaklarda bulunamadı" yazılır.
