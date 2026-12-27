import 'package:material_ui/material_ui.dart';

import 'colores_app.dart';

class TemaApp {
  const TemaApp._();

  static final ThemeData claro = _crear(Brightness.light, ColoresApp.claro);
  static final ThemeData oscuro = _crear(Brightness.dark, ColoresApp.oscuro);

  static ThemeData _crear(Brightness brillo, ColoresApp colores) {
    return ThemeData(
      brightness: brillo,
      fontFamily: 'Nunito',
      scaffoldBackgroundColor: colores.fondo,
      colorScheme: ColorScheme.fromSeed(
        seedColor: ColoresApp.verde,
        brightness: brillo,
        primary: colores.acento,
      ),
    );
  }
}

/// Letra redondita del logo, para titulos, nombres y puntajes.
TextStyle estiloTitulo(double tamano, {Color? color}) {
  return TextStyle(
    fontFamily: 'LilitaOne',
    fontWeight: FontWeight.w400,
    fontSize: tamano,
    height: 1.05,
    color: color,
  );
}

/// Letra de lectura.
TextStyle estiloTexto(double tamano, {Color? color, bool fuerte = false}) {
  return TextStyle(
    fontFamily: 'Nunito',
    fontWeight: fuerte ? FontWeight.w800 : FontWeight.w700,
    fontSize: tamano,
    color: color,
  );
}
