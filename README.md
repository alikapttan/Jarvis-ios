# JARVIS iOS

Türkçe, cihaz üzerinde çalışan kişisel yapay zekâ asistanı.

## Derleme

- [GitHub Actions](https://github.com/alikapttan/Jarvis-ios/actions) sekmesinden **Build Jarvis IPA** iş akışını etkinleştirin ve en güncel `main` sürümünde çalıştırın.
- [Derleme dosyası](.github/workflows/build.yml) uygulamanın kaynaklarını ve derleme adımlarını içerir.
- Başarılı çalışmanın `Jarvis-ipa` çıktısı ZIP içindeki IPA dosyasıdır. IPA, iOS'a kurulmadan önce geçerli şekilde imzalanmalıdır.

## Ses

Klon ses motoru MOSS Core ML'dir. İlk model indirmesi internet gerektirir. İzinli varsayılan ses referansı derleme sırasında indirilir ve SHA-256 ile doğrulanır; erişilemezse uygulamadaki **SES** etiketine uzun basarak elle seçilebilir. Başarılı indirme halinde klon motoru ilk açılışta bu kaydı kullanmayı dener.

[İzinli MP3 ses referansını indir](https://resource2.heygen.ai/audio/d2844841984d40b8a357abcac44195fb/original.mp3) (harici dosya bağlantısı; erişilebilirliği sağlayıcıya bağlıdır).

MP3, klon modelinin kendisi değildir. Ses modeli cihaz üzerinde yeni cümleleri üretir. Piper ve iOS sesleri yedek olarak korunur.

Klonlama entegrasyonu henüz başarılı bir iOS derlemesi ve fiziksel cihaz testiyle doğrulanmadı.

## Erişim

[Ana dal dosyaları](https://github.com/alikapttan/Jarvis-ios/tree/main) · [Kaynak ZIP](https://github.com/alikapttan/Jarvis-ios/archive/refs/heads/main.zip) · [Ham derleme dosyası](https://raw.githubusercontent.com/alikapttan/Jarvis-ios/main/.github/workflows/build.yml)
