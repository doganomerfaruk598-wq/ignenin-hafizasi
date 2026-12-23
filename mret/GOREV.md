# mret: Oya kayıtları, görsel arşiv, dökümler, analiz ve atlas

Yapay zekâ promptu: [PROMPT.md](PROMPT.md)

## Görsel ve sözlük araştırması: [gorsel-arsiv/](gorsel-arsiv/README.md)
- [x] Müze ve dijital koleksiyonlarda oya görsellerini tara, lisanslarını kaydet → `gorsel-kaynaklar.csv`, `acik-lisansli/` *(🤖 taslak hazır; üç müze kaydı DOĞRULANMADI, mret kontrol edecek)*
- [ ] Oya fotoğraflarıyla Google Lens'te benzer motif ara → `benzer-motif.csv`
- [ ] Her oyanın motifini sade çizgiyle çiz → `motif-cizimleri/`
- [ ] Oya adlarını TDK sözlüklerinde (sozluk.gov.tr) ara → [`mret/sozluk-kontrolu.csv`](sozluk-kontrolu.csv) *(🤖 68 ad girildi; 50 ada Derleme Sözlüğü'nden henüz bakılmadı)*

## Saha ve dökümler
- [ ] Onam formlarını bas, görüşmelere götür *(baskıya hazır: [`rapor/saha-paketi.pdf`](../rapor/saha-paketi.pdf); önce danışman onayı)*
- [ ] Fotoğraf standardını öğren, deneme çekimi yap (Rehber 9.3)
- [ ] kahve'nin yaptığı görüşmelerde her oya için kayıt formu doldur ve fotoğrafla (`formlar/oya-kayit-formu.md`)
- [ ] Kayıtları `araclar/dokum.ps1` ile bilgisayarda metne dök, dinleyerek düzelt
- [ ] Gizli dosyaları `araclar/sifrele.ps1` ile şifreli zip yap
- [ ] Katılımcı özet tablosunu ve genç grupla kuşak karşılaştırması sayımlarını doldur (Rehber 6.3, 8.3)

## Analiz ve atlas
- [ ] Kayıtları `atlas/oya-kayit-sablonu.csv` tablosuna gir; yalnızca yayın izni olan, kişi görünmeyen fotoğrafları `atlas/fotograflar/` klasörüne koy
- [ ] Oya adlarının dil analizini kodlarla yap, kategori sayılarını çıkar → `mret/ad_analizi.md` (Rehber 8.1)
- [ ] İlçeler arası ad farkını karşılaştır (AS2)
- [ ] Kodlu dökümlerde tematik kodlamayı yap; kahve ile uyuşma oranını hesapla → `mret/tematik_analiz.md` (Rehber 8.2)
- [ ] Sahada derlenen adları kahve'nin `ad-havuzu.csv` listesiyle karşılaştır: kaç ad yazılı kaynaklarda yok?
- [ ] Atlas sayfasını yayımla; motif çizimlerini simge olarak kullan (Rehber 9.2) *(🤖 sayfa yayında; kayıtlar ve çizimler bekleniyor)*
- [ ] AS1–AS5 bulgularını ve atlas özetini yaz (Rehber 11)
- [ ] Poster (karekodlu, motif sözlüğüyle) ve en fazla 10 dakikalık sunumu hazırla *(🤖 taslaklar [`rapor/`](../rapor/README.md) klasöründe; bulgular bekleniyor)*
