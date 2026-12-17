// atlas/ klasöründeki tabloyu ve fotoğrafları uygulamanın içine kopyalar.
// Böylece uygulama internet yokken de açılır.
const fs = require('fs');
const path = require('path');

const kaynak = path.join(__dirname, '..', 'atlas');
const hedef = path.join(__dirname, 'www', 'veri');

fs.rmSync(hedef, { recursive: true, force: true });
fs.mkdirSync(path.join(hedef, 'fotograflar'), { recursive: true });
fs.copyFileSync(path.join(kaynak, 'oya-kayit-sablonu.csv'), path.join(hedef, 'oya-kayit-sablonu.csv'));

let adet = 0;
for (const dosya of fs.readdirSync(path.join(kaynak, 'fotograflar'))) {
  if (/\.(jpe?g|png|webp)$/i.test(dosya)) {
    fs.copyFileSync(path.join(kaynak, 'fotograflar', dosya), path.join(hedef, 'fotograflar', dosya));
    adet++;
  }
}
console.log(`Tablo ve ${adet} fotoğraf kopyalandı.`);
