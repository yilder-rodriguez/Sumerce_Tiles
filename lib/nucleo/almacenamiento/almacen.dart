import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

/// Guarda datos sencillos solo en el celular del jugador.
class Almacen {
  Almacen._(this._preferencias);

  final SharedPreferencesWithCache _preferencias;

  static Future<Almacen> abrir() async {
    final preferencias = await SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(),
    );
    return Almacen._(preferencias);
  }

  /// Devuelve un mapa vacio si no hay nada guardado o si se dano.
  Map<String, dynamic> leer(String clave) {
    final texto = _preferencias.getString(clave);
    if (texto == null) return {};
    try {
      return jsonDecode(texto) as Map<String, dynamic>;
    } on Object {
      return {};
    }
  }

  Future<void> guardar(String clave, Map<String, dynamic> datos) {
    return _preferencias.setString(clave, jsonEncode(datos));
  }
}
