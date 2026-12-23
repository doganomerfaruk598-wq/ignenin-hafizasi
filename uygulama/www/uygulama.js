// Sivas Oyaları Atlası
// Veriler atlas/oya-kayit-sablonu.csv dosyasından gelir.
// İnternet varsa depodaki en güncel tablo okunur, yoksa uygulamanın içindeki kopya kullanılır.

const DEPO = 'https://raw.githubusercontent.com/doganomerfaruk598-wq/ignenin-hafizasi/main/atlas/';
const ICTEKI_VERI = 'veri/';

const ILCELER = [
  'Merkez', 'Akıncılar', 'Altınyayla', 'Divriği', 'Doğanşar', 'Gemerek', 'Gölova', 'Gürün', 'Hafik',
  'İmranlı', 'Kangal', 'Koyulhisar', 'Suşehri', 'Şarkışla', 'Ulaş', 'Yıldızeli', 'Zara'
];

let oyalar = [];
let arama = { metin: '', ilce: '', tur: '' };


// ---------- Veri okuma ----------

// CSV satırlarını tablolara çevirir. Tırnak içindeki virgülleri ve satır sonlarını korur.
function csvOku(metin) {
  const satirlar = [];
  let satir = [], hucre = '', tirnakta = false;
  metin = metin.replace(/^﻿/, '');
  for (let i = 0; i < metin.length; i++) {
    const h = metin[i];
    if (tirnakta) {
      if (h === '"' && metin[i + 1] === '"') { hucre += '"'; i++; }
      else if (h === '"') tirnakta = false;
      else hucre += h;
    } else if (h === '"') tirnakta = true;
    else if (h === ',') { satir.push(hucre); hucre = ''; }
    else if (h === '\n' || h === '\r') {
      if (h === '\r' && metin[i + 1] === '\n') i++;
      satir.push(hucre); satirlar.push(satir); satir = []; hucre = '';
    } else hucre += h;
  }
  if (hucre !== '' || satir.length) { satir.push(hucre); satirlar.push(satir); }

  const basliklar = satirlar.shift() || [];
  return satirlar
    .filter(s => s.some(x => x.trim() !== ''))
    .map(s => Object.fromEntries(basliklar.map((b, i) => [b.trim(), (s[i] || '').trim()])));
}

// Yalnızca yayın izni "Evet" olan oyalar gösterilir.
function yayinlanabilir(kayit) {
  return kayit.oya_kodu && kayit.yoresel_ad &&
    (kayit.yayin_izni || '').toLocaleLowerCase('tr') === 'evet';
}

// Kaynak kişi yalnızca K01 biçimindeyse gösterilir; yanlışlıkla yazılmış gerçek ad gösterilmez.
function kisiKodu(deger) {
  return /^K\d+$/.test(deger || '') ? deger : '';
}

async function veriyiYukle() {
  const durum = document.getElementById('veri-durumu');
  let metin = null;
  try {
    const cevap = await fetch(DEPO + 'oya-kayit-sablonu.csv', { cache: 'no-store' });
    if (cevap.ok) { metin = await cevap.text(); durum.textContent = 'Güncel veri'; }
  } catch (e) { /* internet yok */ }

  if (metin === null) {
    try {
      metin = await (await fetch(ICTEKI_VERI + 'oya-kayit-sablonu.csv')).text();
      durum.textContent = 'Çevrim dışı veri';
    } catch (e) {
      metin = '';
      durum.textContent = 'Veri okunamadı';
    }
  }
  oyalar = csvOku(metin).filter(yayinlanabilir);
}


// ---------- Yardımcılar ----------

// Tablodan gelen yazıyı sayfaya güvenle koymak için
function guvenli(yazi) {
  return String(yazi || '').replace(/[&<>"']/g, k =>
    ({ '&': '&amp;', '<': '&lt;', '>': '&gt;', '"': '&quot;', "'": '&#39;' }[k]));
}

function fotograflar(kayit) {
  return (kayit.fotograf_dosyasi || '').split(/[;,]/).map(x => x.trim()).filter(Boolean);
}

// Fotoğraf önce uygulamanın içinde aranır, bulunamazsa depodan yüklenir.
// İkisinde de yoksa "Fotoğraf yok" yazılır.
function resim(dosya, aciklama) {
  const ad = encodeURIComponent(dosya).replace(/'/g, '%27');
  return `<img src="${ICTEKI_VERI}fotograflar/${ad}" alt="${guvenli(aciklama)}" loading="lazy"
    data-yedek="${DEPO}fotograflar/${ad}" onerror="resimBulunamadi(this)">`;
}

function resimBulunamadi(img) {
  if (img.dataset.yedek) {
    img.src = img.dataset.yedek;
    img.dataset.yedek = '';
  } else {
    img.outerHTML = '<div class="resimsiz">Fotoğraf yok</div>';
  }
}

function kucukHarf(yazi) {
  return (yazi || '').toLocaleLowerCase('tr');
}


// ---------- Sayfalar ----------

function listeSayfasi() {
  const turler = [...new Set(oyalar.map(o => o.oya_turu).filter(Boolean))].sort((a, b) => a.localeCompare(b, 'tr'));
  const ilceler = [...new Set(oyalar.map(o => o.ilce).filter(Boolean))].sort((a, b) => a.localeCompare(b, 'tr'));

  const secenek = (deger, secili) =>
    `<option value="${guvenli(deger)}" ${deger === secili ? 'selected' : ''}>${guvenli(deger)}</option>`;

  return `
    <div class="suzgec">
      <input id="ara" type="search" placeholder="Oya adı, anlam, motif ara" value="${guvenli(arama.metin)}">
      <div class="ikili">
        <select id="ilce"><option value="">Bütün ilçeler</option>${ilceler.map(i => secenek(i, arama.ilce)).join('')}</select>
        <select id="tur"><option value="">Bütün türler</option>${turler.map(t => secenek(t, arama.tur)).join('')}</select>
      </div>
    </div>
    <p class="sayac" id="sayac"></p>
    <div class="liste" id="liste"></div>`;
}

function listeyiDoldur() {
  const aranan = kucukHarf(arama.metin);
  const sonuc = oyalar.filter(o =>
    (!arama.ilce || o.ilce === arama.ilce) &&
    (!arama.tur || o.oya_turu === arama.tur) &&
    (!aranan || kucukHarf([o.yoresel_ad, o.diger_adlari, o.bilinen_anlami, o.motif_tanimi, o.hikayesi].join(' ')).includes(aranan)));

  document.getElementById('sayac').textContent =
    oyalar.length === 0 ? 'Henüz yayımlanmış kayıt yok.' : `${sonuc.length} oya`;

  document.getElementById('liste').innerHTML = sonuc.map(o => {
    const ilk = fotograflar(o)[0];
    return `
      <a class="kart" href="#/oya/${encodeURIComponent(o.oya_kodu)}">
        ${ilk ? resim(ilk, o.yoresel_ad) : '<div class="resimsiz">Fotoğraf yok</div>'}
        <div class="bilgi">
          <div class="ad">${guvenli(o.yoresel_ad)}</div>
          <div class="yer">${guvenli(o.ilce)}${o.oya_turu ? ' · ' + guvenli(o.oya_turu) : ''}</div>
        </div>
      </a>`;
  }).join('');
}

function oyaSayfasi(kod) {
  const o = oyalar.find(x => x.oya_kodu === kod);
  if (!o) return `<a class="geri" href="#/">← Oyalar</a><p>Bu oya bulunamadı.</p>`;

  const satir = (baslik, deger) => deger ? `<dt>${baslik}</dt><dd>${guvenli(deger)}</dd>` : '';
  return `
    <a class="geri" href="#/">← Oyalar</a>
    <div class="resimler">${fotograflar(o).map(f => resim(f, o.yoresel_ad)).join('')}</div>
    <h1>${guvenli(o.yoresel_ad)}</h1>
    <div class="kod">${guvenli(o.oya_kodu)}</div>
    <dl>
      ${satir('Diğer adları', o.diger_adlari)}
      ${satir('İlçe', o.ilce)}
      ${satir('Oya türü', o.oya_turu)}
      ${satir('Motif', o.motif_tanimi)}
      ${satir('Bilinen anlamı', o.bilinen_anlami)}
      ${o.hikayesi ? `<dt>Hikâyesi</dt><dd class="hikaye">${guvenli(o.hikayesi)}</dd>` : ''}
      ${satir('Kaynak kişi', kisiKodu(o.kaynak_kisi_kodu))}
      ${satir('Kayıt tarihi', o.kayit_tarihi)}
    </dl>`;
}

function ilcelerSayfasi() {
  const adet = {};
  oyalar.forEach(o => { adet[o.ilce] = (adet[o.ilce] || 0) + 1; });
  return `
    <ul class="ilceler">
      ${ILCELER.map(i => adet[i]
        ? `<li><a href="#/ilce/${encodeURIComponent(i)}"><span>${i}</span><span class="adet">${adet[i]} oya</span></a></li>`
        : `<li><a class="bos"><span>${i}</span><span>—</span></a></li>`).join('')}
    </ul>`;
}

function hakkindaSayfasi() {
  return `
    <div class="bilgi-kutusu">
      <h1>İğnenin Hafızası</h1>
      <p><strong>Sivas Oyalarında Saklı Kültürel Dil ve Semboller</strong></p>
      <p>Bu atlas, Sivas ve ilçelerinde oya bilen kişilerle yapılan görüşmelerde derlenen oya adlarını,
      motifleri, anlamları ve hikâyeleri bir araya getirir. Çalışma TÜBİTAK 2204-A Lise Öğrencileri
      Araştırma Projeleri kapsamında hazırlanmıştır.</p>
      <p>Oyalar ve onlara bağlı bilgiler, onları yaşatan Sivaslı kadınlara ve topluluğa aittir.
      Bilgi veren kişilerin adları, kendi izinleri doğrultusunda yalnızca kodla (K01, K02…) gösterilir.</p>
      <p>Atlasta yalnızca yayımlanmasına izin verilen kayıtlar yer alır.</p>
      <p><a href="https://github.com/doganomerfaruk598-wq/ignenin-hafizasi">Proje sayfası</a></p>
    </div>`;
}


// ---------- Sayfa geçişleri ----------

function goster() {
  const yol = decodeURIComponent(location.hash.replace(/^#/, '') || '/');
  const sayfa = document.getElementById('sayfa');
  let secili = '#/';

  if (yol.startsWith('/oya/')) {
    sayfa.innerHTML = oyaSayfasi(yol.slice(5));
  } else if (yol === '/ilceler') {
    sayfa.innerHTML = ilcelerSayfasi();
    secili = '#/ilceler';
  } else if (yol === '/hakkinda') {
    sayfa.innerHTML = hakkindaSayfasi();
    secili = '#/hakkinda';
  } else {
    if (yol.startsWith('/ilce/')) arama = { metin: '', ilce: yol.slice(6), tur: '' };
    sayfa.innerHTML = listeSayfasi();
    listeyiDoldur();
    document.getElementById('ara').oninput = e => { arama.metin = e.target.value; listeyiDoldur(); };
    document.getElementById('ilce').onchange = e => { arama.ilce = e.target.value; listeyiDoldur(); };
    document.getElementById('tur').onchange = e => { arama.tur = e.target.value; listeyiDoldur(); };
  }

  document.querySelectorAll('.ust nav a').forEach(a =>
    a.classList.toggle('secili', a.getAttribute('href') === secili));
  window.scrollTo(0, 0);
}

// Üstteki "Oyalar" sekmesi bütün süzgeçleri sıfırlar
document.querySelector('.ust nav a[href="#/"]').addEventListener('click', () => {
  arama = { metin: '', ilce: '', tur: '' };
  if (location.hash === '#/' || location.hash === '') goster();
});

window.addEventListener('hashchange', goster);
veriyiYukle().then(goster);
