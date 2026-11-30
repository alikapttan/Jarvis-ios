#!/usr/bin/env bash
# Kullanım: jarvis-src klasörünün YANINDA çalıştır (Mac + Xcode gerekir)
set -e
npx @react-native-community/cli@latest init Jarvis
cd Jarvis
npm i llama.rn whisper.rn react-native-fs react-native-tts @notifee/react-native \
      @op-engineering/op-sqlite react-native-device-info
cp -R ../jarvis-src/src ./src
cp ../jarvis-src/App.tsx ./App.tsx
cd ios && pod install && cd ..
echo "Şimdi README.md'deki Info.plist ve Xcode adımlarını yap, sonra: npx react-native run-ios --device"
