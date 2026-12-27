#!/usr/bin/env bash
# Instala lo necesario para compilar la app de Android. Se corre una sola vez.
# Antes hay que descargar "Command line tools only" para Linux desde
# https://developer.android.com/studio#command-line-tools-only
set -e

SDK="${ANDROID_HOME:-$HOME/Android/Sdk}"
SDKMANAGER="$SDK/cmdline-tools/latest/bin/sdkmanager"

if ! javac -version 2>&1 | grep -qE ' (17|2[0-5])\.'; then
  echo 'Falta Java 17. Instalelo y vuelva a correr este archivo:'
  echo '  sudo pacman -S jdk17-openjdk'
  echo '  sudo archlinux-java set java-17-openjdk'
  exit 1
fi

if [ ! -x "$SDKMANAGER" ]; then
  descargas="$(xdg-user-dir DOWNLOAD 2>/dev/null || echo "$HOME/Descargas")"
  paquete="$(ls -t "$descargas"/commandlinetools-linux*.zip 2>/dev/null | head -1)"
  if [ -z "$paquete" ]; then
    echo "No encuentro commandlinetools-linux en $descargas. Descarguelo de:"
    echo '  https://developer.android.com/studio#command-line-tools-only'
    exit 1
  fi
  temporal="$(mktemp -d)"
  python3 -m zipfile -e "$paquete" "$temporal"
  mkdir -p "$SDK/cmdline-tools"
  mv "$temporal/cmdline-tools" "$SDK/cmdline-tools/latest"
  chmod +x "$SDK/cmdline-tools/latest/bin/"*
fi

"$SDKMANAGER" 'platform-tools' 'platforms;android-36' 'build-tools;36.0.0'
flutter config --android-sdk "$SDK"
flutter doctor --android-licenses
flutter doctor

echo
echo 'Listo. Para compilar: flutter build apk --release --target-platform android-arm64'
