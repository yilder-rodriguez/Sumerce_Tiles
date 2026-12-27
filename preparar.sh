#!/usr/bin/env bash
# Crea las carpetas de Android y web, pone el icono y revisa el codigo.
# Solo hace falta correrlo una vez.
set -e
cd "$(dirname "$0")"

flutter create --platforms=android,web --org com.yilder --project-name sumerce_tiles .

cp -r recursos/android/mipmap-* android/app/src/main/res/
sed -i 's/android:label="[^"]*"/android:label="Sumerce Tiles"/' android/app/src/main/AndroidManifest.xml

flutter pub get
dart format lib test
flutter analyze --no-fatal-infos
flutter test

echo
echo 'Listo. Para jugar: flutter run -d chrome   o   flutter run'
