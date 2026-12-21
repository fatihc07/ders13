# Sürüm Notları

Bu dosya, projede yapılan her güncellemeden sonra otomatik olarak güncellenir ve GitHub Release çıktılarında kaynak olarak kullanılır.

## v1.0.6 — 2026-12-21
### Değiştirilenler
- Responsive (mobil/tablet) görünümde açılır menünün tüm ekranı (`100vw × 100vh`) kaplaması sağlandı.
- `release.sh` scripti `main` yerine `release/<sürüm>` (veya belirtilen özel branch) adında yeni bir branch oluşturup pushlayacak ve GitHub Release'i bu branch üzerinden yayınlayacak şekilde güncellendi.

## v1.0.5 — 2026-12-21
### Değiştirilenler
- Marka adı sayfa başlığı (`<title>`), haber akışı, işbirliği banner'ı ve footer dahil tüm alanlarda **Çılgın Burger** olarak güncellendi.

## v1.0.4 — 2026-12-21
### Eklenenler
- McDonald's Türkiye güncel hamburger menü fiyatları (`Big Mac`, `Double Cheeseburger`, `Spicy McCrispy`, `Köfte Burger`, `McChicken` vb.) `prices.json` dosyasına eklendi.
- `index.html` içerisindeki ana burger bölümü ve alt menü sekmeleri `prices.json` üzerinden dinamik fiyat, açıklama ve kalori değeri güncelleyecek şekilde bağlandı.

## v1.0.3 — 2026-12-21
### Değiştirilenler
- Hero carousel'in ortasındaki sarı ayırıcı çizgi (`.carousel-center-divider`) 6px kalınlığa çıkarılıp kesikli (`repeating-linear-gradient`) tasarıma dönüştürüldü.

## v1.0.2 — 2026-12-21
### Değiştirilenler
- Üst menüdeki ve footer'daki `LIMÓN` metin logosu, Lemon Zest (`#f7ea48`) renginde McDonald's tarzı çift altın kemerli özgün SVG logo ile değiştirildi.

## v1.0.1 — 2026-12-21
### Eklenenler
- Pikachu logosunun üzerine gelindiğinde (`mouseenter`), tıklandığında (`click`) veya klavye ile seçildiğinde Web Audio API üzerinden "Pika!" ses efekti çalması sağlandı.
- Pikachu logosuna hover animasyonu ve `cursor: pointer` eklendi.

## v1.0.0 — 2026-12-21
### Eklenenler
- `DESIGN.md` tasarım sistemine (Black Olive `#1d0b0d`, Forest Ink `#103b15`, Lemon Zest `#f7ea48`, Warm Cream `#fcf9f0`) uygun olarak `index.html` ve `style.css` oluşturuldu.
- **1. Row:** Carousel üzerine yerleşen hafif beyaz transparan üst menü (solda logo, sağda 5 menü öğesi), ortası sarı çizgiyle ikiye bölünmüş Bootstrap carousel ve sol alt yön okları eklendi.
- **2. Row:** Solda alt menüler, burger detayları ve kırmızı `border-radius` çerçeveli kalori tablosu; sağda burger görseli; altta 4'lü küçük burger kartlarından oluşan mini carousel eklendi.
- **3. Row:** 12'lik Bootstrap gridinde ilk 9 birimde 3 eşit fotoğraf+metin kartı, sağdaki son 3 kolonda 3 satırlı haber akışı oluşturuldu.
- **4. Row:** 6-6 bölünmüş alanda solda yuvarlak köşeli sarı McDonald's kutusu, sağda sola taşan Pikachu SVG logosu eklendi.
- **5. Row:** Ortalanmış logo ve 3 satırlık metin içeren footer eklendi.
- Tüm bölümler mobil, tablet ve masaüstü için responsive hale getirildi.
