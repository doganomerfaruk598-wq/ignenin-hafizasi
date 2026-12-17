# Gizli arşiv (şifreli zip)

Bu depo **herkese açıktır**. Kişisel veriler bu yüzden yalnızca **AES-256 ile şifrelenmiş zip** olarak buraya konur.

## Şifreli zip'e girecekler
- Kaynak kişilerin gerçek adları ve kod eşleşmesi (K01 = ...)
- Telefon, adres gibi iletişim bilgileri
- Görüşme ses kayıtları ve tam dökümler (adlar geçiyorsa)
- Kişinin yüzünün ya da evinin göründüğü fotoğraflar
- İmzalı onam formlarının fotoğrafları

## Şifreyi asla yazmayın
Şifre bu depoya, commit mesajına, bir dosyaya ya da sohbete yazılmaz. Ekip arkadaşlarına yüz yüze veya ayrı bir mesajla iletilir. En az 12 karakterli, tahmin edilemeyen bir şifre seçin.

## Kısa yol: hazır betik (Windows + 7-Zip)
1. Gizli dosyaları `gizli/acik/` klasörüne koyun (bu klasör hiçbir zaman yüklenmez).
2. Depo klasöründe PowerShell açıp çalıştırın:
   ```powershell
   powershell -ExecutionPolicy Bypass -File araclar\sifrele.ps1
   ```
   Betik dosya adlarını gösterir, onay ister, şifreyi **7-Zip'in kendisi** sorar ve `gizli/gizli-arsiv-GGAAYYYY.zip` dosyasını AES-256 ile oluşturur.
3. Açmak için:
   ```powershell
   powershell -ExecutionPolicy Bypass -File araclar\coz.ps1 gizli\gizli-arsiv-GGAAYYYY.zip
   ```

## Elle: 7-Zip menüsüyle
1. [7-Zip](https://www.7-zip.org/)'i kurun (ücretsiz).
2. Bilgisayarınızda depo **dışında** bir klasöre gizli dosyaları koyun, ya da depo içindeki `gizli/acik/` klasörüne koyun (bu klasör `.gitignore` ile hiç yüklenmez).
3. Klasöre sağ tıklayın → **7-Zip** → **Arşive ekle...**
4. Ayarlar:
   - Arşiv biçimi: **zip**
   - Şifreleme yöntemi: **AES-256** (ZipCrypto seçmeyin, zayıftır)
   - Şifreyi iki kez girin.
5. Oluşan dosyayı `gizli/` klasörüne şu adla koyun: `gizli-arsiv-GGAAYYYY.zip` (ör. `gizli-arsiv-22122026.zip`).
6. Depoya yükleyin. `gizli/` klasöründe yalnızca `.zip` dosyaları ve bu README yüklenebilir.

## Bilinmesi gerekenler
- Zip biçiminde **dosya adları şifrelenmez**; arşivin içindeki dosya adları herkes tarafından görülebilir. Dosya adlarına kişi adı yazmayın, kod kullanın (`K01_ses.m4a`, `K01_onam.jpg`). Dosya adlarını da gizlemek isterseniz biçim olarak **7z** seçip "Dosya adlarını şifrele" kutusunu işaretleyin (açmak için 7-Zip gerekir).
- Açık depodaki şifreli dosyayı herkes indirebilir; koruma tamamen şifrenin gücüne bağlıdır.
- GitHub 100 MB'tan büyük dosyaları kabul etmez. Ses kayıtları büyükse arşivi parçalara bölün (7-Zip "Bölümlere ayır" seçeneği) ya da kayıtları depo dışında saklayın.
- Yanlışlıkla şifresiz bir kişisel dosya yüklenirse silmek yetmez, dosya geçmişte kalır. Hemen ekip sorumlusuna haber verin.
