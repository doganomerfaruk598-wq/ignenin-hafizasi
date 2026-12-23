# kahve · Yazılı kaynak araştırması

Bu klasöre kahve'nin **ücretsiz araçlarla** yaptığı yazılı kaynak taramalarının çıktıları konur. Tablolar Excel ya da Google E-Tablolar ile açılır; kaydederken **CSV UTF-8** seçilir. GitHub'da tarayıcıdan düzenlemek için: [KATKI.md](../../KATKI.md).

| Dosya | İçinde ne var | Kim kullanacak |
|---|---|---|
| [ad-havuzu.csv](ad-havuzu.csv) | Kaynaklarda **daha önce kayda geçmiş** oya adları | kahve (sahada, özgünlük), mret (ad analizi) |
| [turku-mani-deyim.csv](turku-mani-deyim.csv) | İçinde oya geçen türkü, mani, deyim, atasözü | kahve (tartışma), mret (sunum) |
| [haber-ve-kurum.csv](haber-ve-kurum.csv) | Oyacılığın bugünkü durumuna dair haber, kurs, kurum yayını | kahve (Rehber 2.1, problemin kanıtı) |
| [yapay-zeka-capraz-sorgu.md](yapay-zeka-capraz-sorgu.md) | Aynı sorunun birkaç yapay zekâya sorulması ve iddiaların tek tek doğrulanması | kahve |

## Neden önemli?
**ad-havuzu.csv**, projenin özgünlüğünü **sayıyla** göstermenin yoludur. Saha bitince mret, sahada derlenen adları bu listeyle karşılaştırır:

> "Sahada derlenen X addan Y'si yazılı kaynaklarda bulunamadı" → bu Y ad, projenin kayda geçirdiği **yeni** bilgidir.

Jüri "özgün katkınız ne?" diye sorduğunda en güçlü cevap budur.

## Kurallar
- Her satırın bir **kaynağı ve bağlantısı** olur. Kaynaksız satır yazılmaz.
- Yapay zekânın söylediği bir şey kaynak **değildir**. Yalnızca yapay zekânın gösterdiği kaynağı açıp okuduktan sonra `dogrulandi = evet` yazılır.
- `dogrulandi = kısmen`: yapay zekâ kaynağı açıp adı o sayfada buldu, ama kahve henüz okumadı. kahve okuyunca `evet` yapar.
- Kaynakta bulunamayan bilgi "bulunamadı" diye yazılır; tahmin yazılmaz.
- Kişi adı (ad-soyad) yazılmaz. Haberde geçen usta adları bile yazılmaz; "70 yaşında oya ustası" gibi rol yazılır.
