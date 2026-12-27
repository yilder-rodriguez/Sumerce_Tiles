import 'dart:convert';

import 'package:flutter/services.dart';

import '../dominio/ficha.dart';

class RepositorioFichas {
  Future<List<Ficha>> leer(String ruta) async {
    final lista = jsonDecode(await rootBundle.loadString(ruta)) as List;
    return [for (final datos in lista) Ficha.desdeLista(datos as List)];
  }
}
