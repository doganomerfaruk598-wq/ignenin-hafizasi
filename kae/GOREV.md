# kae: Kaynak avcısı ve görsel arşiv + saha

**Ana sorumluluk:** Zaman alan, emek isteyen ama **ücretli yapay zekâ gerektirmeyen** araştırmalar. Sonuçlar iki klasöre konur:
- [1-yazili-kaynaklar/](1-yazili-kaynaklar/README.md): ad havuzu, sözlük kontrolü, türkü-mani taraması, haber ve kurum taraması, yapay zekâ çapraz sorgusu
- [2-gorsel-arsiv/](2-gorsel-arsiv/README.md): müze ve koleksiyon görselleri, benzer motif arama, kendi motif çizimleri

Saha görüşmeleri de kae'dedir. Bu iş de yapay zekâ gerektirmez: insanla konuşmak, form doldurmak, kayıt almak.
Yapay zekâyla çalışmak için: [PROMPT.md](PROMPT.md) (ücretsiz sürümlere göre hazırlandı)

## A. Araştırma (klasör 1 ve 2)

| # | Görev | Nereden | Çıktı | Son tarih | Bitti |
|---|---|---|---|---|---|
| A1 | Kaynaklarda geçen oya adlarını topla (**en az 40 satır hedef**) | DergiPark, YÖK Tez, Google Akademik, Kültür Portalı, il kültür müdürlüğü yayınları | `1-yazili-kaynaklar/ad-havuzu.csv` | 20 Ara | ☐ |
| A2 | Aynı soruları 3 ücretsiz yapay zekâya sor, iddiaları tek tek doğrula | Perplexity, Gemini, Copilot, ChatGPT | `1-yazili-kaynaklar/yapay-zeka-capraz-sorgu.md` | 19 Ara | ☐ |
| A3 | İçinde oya geçen türkü, mani, deyimleri tara | TRT THM repertuvarı, türkü arşiv siteleri, halk bilimi derlemeleri | `1-yazili-kaynaklar/turku-mani-deyim.csv` | 22 Ara | ☐ |
| A4 | Oyacılığın bugünkü durumuna dair haber, HEM kursu, belediye ve kurum yayınlarını topla | Haber siteleri, Sivas yerel basını, HEM ve belediye duyuruları | `1-yazili-kaynaklar/haber-ve-kurum.csv` | 20 Ara | ☐ |
| A5 | Ad havuzundaki ve sahada derlenen her adı TDK sözlüklerinde ara | sozluk.gov.tr (Derleme Sözlüğü, Güncel Türkçe Sözlük) | `1-yazili-kaynaklar/sozluk-kontrolu.csv` | 29 Ara | ☐ |
| A6 | Müze ve dijital koleksiyonlarda oya görsellerini tara, lisanslarını kaydet | Europeana, Wikimedia Commons, Google Arts & Culture, Kültür Portalı, müze koleksiyonları | `2-gorsel-arsiv/gorsel-kaynaklar.csv`, `acik-lisansli/` | 22 Ara | ☐ |
| A7 | Sahadaki oya fotoğraflarıyla Google Lens'te benzer motif ara | Google Lens | `2-gorsel-arsiv/benzer-motif.csv` | 29 Ara | ☐ |
| A8 | Her oyanın motifini sade çizgiyle çiz | Kâğıt + fotoğraf ya da Inkscape / Canva (ücretsiz) | `2-gorsel-arsiv/motif-cizimleri/` | 31 Ara | ☐ |

**Teslim:** Her tablo dolduğunda kahve ve mret'e haber ver. **A1'i saha başlamadan bitir:** sahada "bu adı kaynaklarda bulmuştum" ya da "bu ad hiçbir kaynakta yok" diyebilmek projenin özgünlük kanıtıdır.

## B. Saha (yapay zekâ gerekmez)

| # | Görev | Rehber | Çıktı | Son tarih | Bitti |
|---|---|---|---|---|---|
| B1 | Danışmanla MEB izni gerekip gerekmediğini teyit et; katılımcıları okul dışından ve 18 yaş üstünden seç | 6.1, 10 | Rehber 10 tablosu | 18 Ara | ☐ |
| B2 | İlçeleri ve kaynak kişileri belirle, randevu al (ad ve telefon yalnızca gizli arşivde) | 6.1–6.2 | Rehber 6.2 (kodlarla) | 19 Ara | ☐ |
| B3 | Onam formlarını bas, görüşmelere götür | `formlar/onam-formu.md` | İmzalı formlar → gizli arşiv | 19 Ara | ☐ |
| B4 | Görüşmeleri yap (mret oya kayıtlarında destek olur) | 5.1, 6 | Ses kayıtları, notlar | 27 Ara | ☐ |
| B5 | Kayıtları `araclar/dokum.ps1` ile bilgisayarda döküp dinleyerek düzelt (internete gönderilmez) | 5.2, [ARACLAR.md](../ARACLAR.md) | Kodlu dökümler | 28 Ara | ☐ |
| B6 | Gizli dosyaları `araclar/sifrele.ps1` ile şifreli zip yap | `gizli/README.md` | `gizli/gizli-arsiv-*.zip` | her saha gününden sonra | ☐ |
| B7 | Katılımcı özet tablosu ve genç grupla kuşak karşılaştırması sayımları | 6.3, 8.3 | Rehber 6.3, 8.3 | 28 Ara | ☐ |

**Ücretli yapay zekâ isteyen işler artık kae'de değil:** Tematik kodlama ve AS3–AS4 bulguları mret'e, ikinci kodlayıcılık kahve'ye geçti (bkz. Rehber Bölüm 1).
