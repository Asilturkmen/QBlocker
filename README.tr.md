<p align="center">
  <img src="docs/icon.png" width="128" alt="QBlocker simgesi: üzerinde yasak işareti gibi çizilmiş bir Q olan klavye tuşu">
</p>

<h1 align="center">QBlocker</h1>

<p align="center">
  Mac'te yanlışlıkla ⌘Q'ya basınca uygulamaların kapanmasını önler.<br>
  Küçük bir menü çubuğu uygulaması; sürücü kurmaz, internete bağlanmaz.
</p>

<p align="center">
  <a href="README.md">English</a> · <b>Türkçe</b>
</p>

<p align="center">
  <a href="LICENSE"><img src="https://img.shields.io/badge/lisans-MIT-blue.svg" alt="MIT lisansı"></a>
  <img src="https://img.shields.io/badge/macOS-14%2B-black?logo=apple" alt="macOS 14 ve üstü">
</p>

<p align="center">
  <a href="https://asilturkmen.com"><img src="docs/asilturkmen.svg" height="44" alt="asilturkmen.com"></a>
  &nbsp;
  <a href="https://buymeacoffee.com/turkmenasil"><img src="docs/buy-me-a-coffee.png" height="44" alt="Buy me a coffee"></a>
</p>

<br>

Q, klavyede Tab ile W'nin tam arasında. ⌘Tab ya da ⌘W'ye basarken parmağın kayarsa açık uygulama
kapanır. QBlocker açıkken ⌘Q hiçbir şey yapmaz.

<p align="center">
  <img src="docs/menu.tr.png" width="199" alt="QBlocker menüsü: ⌘Q Engeli, 1 Saniye Basılı Tutunca Kapat, Girişte Aç, Çık">
</p>

- **Her uygulamada çalışır:** tam ekranda, Mission Control'de ve parola alanlarında da.
- **Bilerek kapatmak istersen:** *1 Saniye Basılı Tutunca Kapat*'ı aç; kısa basış yine engellenir.
- **⌘Tab penceresinde de engeller:** bunun için Erişilebilirlik izni gerekir, vermek zorunda değilsin.
- **Başka kısayollara dokunmaz:** ⇧⌘Q (oturumu kapat), ⌃⌘Q (ekranı kilitle) ve ⌥⌘Q olduğu gibi çalışır.

## Kurulum

macOS 14 ya da üstü ve Xcode 16 ya da üstü (veya aynı sürümün Command Line Tools'u) gerekir.

```sh
git clone https://github.com/Asilturkmen/QBlocker.git
cd QBlocker
Tools/install.sh
```

Betik uygulamayı derler, imzalar, `/Applications`'a kurar ve başlatır. QBlocker bundan sonra Mac
açılınca kendiliğinden açılır; menüden kapatabilirsin.

Güncellemek için `git pull` yapıp betiği yeniden çalıştır. Apple geliştirici sertifikan yoksa her
güncellemeden sonra Erişilebilirlik iznini yeniden vermen gerekir.

macOS 27'de, Apple silikonlu bir Mac'te geliştirildi ve denendi.

## Nasıl çalışır

1. **Sistem kısayolu.** QBlocker, ⌘Q'yu `RegisterEventHotKey` ile kendi kısayolu olarak kaydeder. macOS
   tuşu öndeki uygulamaya değil QBlocker'a verir. İzin gerekmez.
2. **Tuş yakalayıcı.** ⌘Tab penceresi açıkken ya da fn basılıyken sistem kısayolları çalışmaz.
   Erişilebilirlik izni verirsen bu basışları bir event tap durdurur. Yalnız tuşun ⌘Q olup olmadığına
   bakar, hiçbir şey kaydetmez.

**Bilinen sınır:** Bir parola alanı seçiliyken macOS tuşları uygulamalardan gizler. O sırada ⌘Tab
penceresini açıp Q'ya basarsan seçili uygulama yine kapanır.

## Kaldırma

Menüden **Çık**'ı seç ve `/Applications/QBlocker.app`'i çöpe at.

## Geliştirici

**[Asil Türkmen](https://asilturkmen.com)** tarafından geliştirildi. Diğer projelerim
[asilturkmen.com/projects](https://asilturkmen.com/projects) adresinde. İşine yaradıysa bana
[bir kahve ısmarlayabilirsin](https://buymeacoffee.com/turkmenasil).

## Lisans

[MIT](LICENSE). İstediğin gibi kullanabilir, değiştirebilir, paylaşabilir ve satabilirsin; tek koşul
lisans metnini korumak.
