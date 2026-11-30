# JARVIS AI (iPhone 15 Pro Max / iOS 17.3.1)

## Kurulum
1. `jarvis-src` klasörünün yanında `./jarvis-src/setup.sh` çalıştır.
2. `Jarvis/ios/Jarvis/Info.plist` içine ekle:
```xml
<key>NSMicrophoneUsageDescription</key><string>Sesli komutlar için mikrofon gerekli.</string>
<key>LSApplicationQueriesSchemes</key>
<array>
  <string>whatsapp</string><string>maps</string><string>mailto</string><string>sms</string><string>tel</string>
  <string>youtube</string><string>instagram</string><string>spotify</string><string>tg</string>
  <string>twitter</string><string>photos-redirect</string><string>music</string><string>mobilenotes</string><string>calshow</string>
</array>
```
3. Xcode: `Jarvis.xcworkspace` aç → Signing & Capabilities → kendi Apple ID'ni seç →
   **+ Capability → Increased Memory Limit** ekle.
4. Telefonu bağla (Geliştirici Modu açık), `npx react-native run-ios --device`.
5. İlk açılışta modeller indirilir (~2.5 GB, Wi-Fi kullan). Sonrasında internet gerekmez.

## Kullanım örnekleri
- "5 dakika sonra su içmeyi hatırlat"
- "yarın saat 7'de alarm kur"
- "not al: süt al" / "notlarımı göster"
- "WhatsApp'ı aç" / "haritaları aç"
- Diğer her şey Qwen ile sohbet.

## Sorun giderme
- Uygulama kapanıyorsa (bellek): `src/ai/modelSelector.ts` içinde `big = false` yap (1.5B + whisper base).
- Piper yerine iOS'un yerleşik Türkçe sesi kullanılıyor (Ayarlar > Erişilebilirlik > Konuşma İçeriği > Sesler > Türkçe'den daha kaliteli ses indirebilirsin).
- Alarm, iOS kısıtı nedeniyle bildirimle çalar (Saat uygulamasına alarm eklenemez).
