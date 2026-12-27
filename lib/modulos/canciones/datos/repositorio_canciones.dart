import 'dart:convert';

import 'package:flutter/services.dart';

import '../dominio/cancion.dart';

class RepositorioCanciones {
  static const String _ruta = 'assets/canciones/catalogo.json';

  Future<List<Cancion>> leer() async {
    final texto = await rootBundle.loadString(_ruta);
    final lista = jsonDecode(texto) as List<dynamic>;
    return [
      for (final (indice, mapa) in lista.indexed)
        Cancion.desdeMapa(mapa as Map<String, dynamic>, indice),
    ];
  }
}
