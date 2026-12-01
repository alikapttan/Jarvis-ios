# JARVIS iOS

Türkçe, cihaz üzerinde çalışan kişisel yapay zekâ asistanı.

## Derleme

- [GitHub Actions](../../actions) sekmesinden **Build Jarvis IPA** iş akışını etkinleştirin ve en güncel `main` sürümünde çalıştırın.
- [Derleme dosyası](.github/workflows/build.yml) uygulamanın kaynaklarını ve derleme adımlarını içerir.
- Başarılı çalışmanın `Jarvis-ipa` çıktısı ZIP içindeki IPA dosyasıdır. IPA, iOS'a kurulmadan önce geçerli şekilde imzalanmalıdır.

## Ses

Klon ses motoru MOSS Core ML'dir. İlk model indirmesi internet gerektirir. Uygulamadaki **SES** etiketine uzun basarak izinli MP3/WAV ses referansı seçilebilir. Piper ve iOS sesleri yedek olarak korunur.

Klonlama entegrasyonu henüz başarılı bir iOS derlemesi ve fiziksel cihaz testiyle doğrulanmadı.

## Erişim

[Ana dal dosyaları](../../tree/main) · [Kaynak ZIP](../../archive/refs/heads/main.zip) · [Ham derleme dosyası](../../raw/main/.github/workflows/build.yml)
