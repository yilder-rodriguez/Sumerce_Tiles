# Sumerce Tiles

Juego de ritmo tipo piano con música de Colombia y el mundo. Creado por Yilder Rodriguez.

## Arrancar

```bash
bash preparar.sh          # solo la primera vez
flutter run -d chrome     # en el navegador
flutter run               # en un celular conectado
```

En computador se juega con **D F J K** o las flechas, y Esc o espacio para pausar.

En modo de desarrollo la web va más lenta. Para probarla fluida: `flutter run -d chrome --release`.

## Compilar

**Android**, en el computador:

```bash
bash preparar_android.sh   # solo la primera vez
flutter build apk --release --target-platform android-arm64
```

**iPhone**, en GitHub: Actions > iPhone > Run workflow. Se descarga el archivo y se le pone la música, que no está en el repositorio:

```bash
python3 recursos/poner_musica.py ~/Descargas/sumerce-tiles-iphone.zip
```

## Cómo está organizado

Monolito modular por capas:

```
lib/
  app.dart, dependencias.dart   conectan los módulos
  nucleo/                       tema, audio, almacenamiento, constantes
  modulos/
    canciones/   lista, buscador y catálogo
    juego/       reglas, fichas y pantalla de juego
    progreso/    insignias, estrellas y récords
    ajustes/     claro/oscuro, volumen, sincronizar, créditos
```

Cada módulo separa `presentacion`, `dominio` y `datos`. El dominio no importa Flutter y los módulos solo se usan por su archivo público.

## Agregar una canción

1. Crear `assets/canciones/<id>/` con `audio.ogg` y `notas.json`.
2. Agregarla en `assets/canciones/catalogo.json`.
3. Agregar la carpeta en `pubspec.yaml`.
4. Correr `flutter test`: revisa que no falte nada.

`notas.json` es una lista de `[milisegundo, carril, duración]`. El carril va de 0 a 3 y la duración es 0 si la ficha es corta.

La foto del lugar va en la misma carpeta y su nombre en `"foto"`, por ejemplo `"foto.jpg"`.

## Reglas del código

- Effective Dart con `flutter_lints`.
- Nada de números sueltos: van en `constantes.dart`.
- Antes de cada commit: `dart format .`, `flutter analyze` y `flutter test`.
