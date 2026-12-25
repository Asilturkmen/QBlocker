<p align="center">
  <picture>
    <source media="(max-width: 600px)" srcset="docs/hero-mobile.tr.svg">
    <img src="docs/hero.tr.svg" width="100%" alt="QBlocker, Mac için küçük bir menü çubuğu uygulaması. ⌘Q'ya bastın. Hiçbir şey olmadı. Kırmızı bir klavyede, Tab ile W arasındaki beyaz Q tuşu yasak işareti gibi çizilmiş.">
  </picture>
</p>

<p align="center">
  <a href="https://asilturkmen.com"><img src="docs/asilturkmen.svg" height="44" alt="asilturkmen.com"></a>
  &nbsp;
  <a href="https://buymeacoffee.com/turkmenasil"><img src="docs/buy-me-a-coffee.png" height="44" alt="Buy me a coffee"></a>
</p>

<p align="center">
  <a href="README.md">English</a> · <b>Türkçe</b>
</p>

Q, klavyede Tab ile W'nin tam arasında. ⌘Tab ya da ⌘W'ye basarken parmağın kayarsa açık uygulama
kapanır. **QBlocker açıkken ⌘Q hiçbir şey yapmaz.** Sürücü kurmaz, internete bağlanmaz.

## Kurulum

macOS 14 ya da üstü ve Xcode 16 ya da üstü (veya aynı sürümün Command Line Tools'u) gerekir.

```sh
git clone https://github.com/Asilturkmen/QBlocker.git
cd QBlocker
Tools/install.sh
```

Betik uygulamayı derler, imzalar, `/Applications`'a kurar ve başlatır. QBlocker bundan sonra Mac'te
oturum açınca kendiliğinden açılır. Gerisi menüsünde:

<p align="center">
  <img src="docs/menu.tr.png" width="420" alt="Menü çubuğundaki Q simgesinden açılan QBlocker menüsü: ⌘Q Engeli, 1 Saniye Basılı Tutunca Kapat, Girişte Aç, Çık">
</p>

Arada bir klavyeyle kapatmak istersen *1 Saniye Basılı Tutunca Kapat*'ı aç. Kısa basış yine engellenir.

## Hangi kısayol ne yapar

| Bastığın | QBlocker açıkken |
|---|---|
| ⌘Q | Hiçbir şey olmaz. Tam ekranda, Mission Control'de ve parola alanlarında da |
| ⌘Tab penceresinde Q | Erişilebilirlik izni verirsen hiçbir şey olmaz |
| fn+⌘Q | Erişilebilirlik izni verirsen hiçbir şey olmaz |
| ⇧⌘Q, ⌃⌘Q, ⌥⌘Q | Her zamanki gibi çalışır |

**Bilinen sınır:** Bir parola alanı seçiliyken macOS tuşları uygulamalardan gizler. O sırada ⌘Tab
penceresini açıp Q'ya basarsan seçili uygulama yine kapanır.

## Nasıl çalışır

1. **Sistem kısayolu.** QBlocker, ⌘Q'yu `RegisterEventHotKey` ile kendi kısayolu olarak kaydeder. macOS
   tuşu öndeki uygulamaya değil QBlocker'a verir. İzin gerekmez.
2. **Tuş yakalayıcı.** ⌘Tab penceresi açıkken ya da fn basılıyken sistem kısayolları çalışmaz.
   Erişilebilirlik izni verirsen bu basışları bir event tap durdurur. Yalnız tuşun ⌘Q olup olmadığına
   bakar, hiçbir şey kaydetmez.

macOS 27'de, Apple silikonlu bir Mac'te geliştirildi ve denendi.

## Güncelleme ve kaldırma

Güncellemek için `QBlocker` klasöründe `git pull` yap, sonra `Tools/install.sh`'i yeniden çalıştır. Apple
geliştirici sertifikan yoksa her güncellemeden sonra Erişilebilirlik iznini yeniden vermen gerekir.

Kaldırmak için menüden **Çık**'ı seç ve `/Applications/QBlocker.app`'i çöpe at.

## Kim yapıyor

**[Asil Türkmen](https://asilturkmen.com)**. Diğer projelerim
[asilturkmen.com/projects](https://asilturkmen.com/projects) adresinde. İşine yaradıysa bana
[bir kahve ısmarlayabilirsin](https://buymeacoffee.com/turkmenasil).

## Lisans

[MIT](LICENSE). İstediğin gibi kullanabilir, değiştirebilir, paylaşabilir ve satabilirsin; tek koşul
lisans metnini korumak.
