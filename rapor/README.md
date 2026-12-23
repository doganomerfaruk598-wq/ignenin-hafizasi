# Rapor, poster, sunum ve saha paketi

kahve ve mret'in çalışmaları burada tek raporda birleşir.

> 🤖 **Yapay zekâ taslağı** (Claude, 23 Aralık 2026). **Henüz teslim edilemez.** Saha verisi olmadığı için bulgular, sonuç ve özetteki sayılar boştur. İki öğrenci de okuyup kendi cümleleriyle düzeltecek.

| Dosya | Ne işe yarar? |
|---|---|
| [proje-raporu.docx](proje-raporu.docx) | Rapor. Bölümler ve biçim 2027 Proje Rehberi'ne göre |
| [poster.pptx](poster.pptx) | Poster, 1/4 ölçekte (96,25 × 30 cm). **%400 büyütülerek** basılır: 385 × 120 cm |
| [sunum.pptx](sunum.pptx) | 10 slayt; süreler ve konuşma notları not bölümünde |
| [saha-paketi.pdf](saha-paketi.pdf) | Basılacak formlar. İlk sayfa ekibin kontrol listesi |
| [atlas-karekod.png](atlas-karekod.png) | Atlas sayfasının karekodu |

## Sarı yerler
Sarı cümleler henüz yapılmamış işleri ya da bilinmeyen sayıları gösterir. Gerçekten yapılınca doğrusunu yazıp sarıyı kaldırın. Yapılmadıysa cümleyi silin. **Sarı kalan rapor gönderilmez.**

## Saha bitince sıra
1. Oyaları `atlas/oya-kayit-sablonu.csv`, temaları `mret/tema-kodlari.csv`, kuşak sonuçlarını `mret/kusak-karsilastirma.csv` tablosuna girin. Yayın izni vermeyen kişinin kaydı bu üç tabloya da yazılmaz; tablolar herkese açıktır.
2. `mret/analiz.ps1` betiğini çalıştırın.
3. `mret/rapor-tablolari.html` dosyasındaki tabloları rapora, sayıları postere ve sunuma geçirin.
4. Sonuç, tartışma ve önerileri birlikte yazın. Özeti en son yazın.
5. Raporu resmî [yazım şablonuyla](https://tubitak.gov.tr/sites/default/files/2026-09/proje_yazma_sablonu_2026-2027.docx) karşılaştırın. Bu taslak hazırlanırken şablon indirilemedi; biçim, Proje Rehberi ve Rehber Bölüm 14'teki kurallardan alındı.

## Dikkat
- Bu depo herkese açıktır. **Okul, öğrenci, danışman ve katılımcı adını buradaki dosyalara yazıp yüklemeyin.** Doldurmaya başlamadan önce dosyaları `rapor/teslim/` klasörüne kopyalayın ve orada çalışın. Git bu klasörü göndermez. GitHub sitesinden elle yükleme yaparken bu koruma çalışmaz.
- `.gitignore` Word ve PDF dosyalarını güvenlik için engeller. Buradaki iki dosya boş taslak olduğu için bilerek eklendi. Doldurulmuş hâllerini bunların üzerine kaydetmeyin.
