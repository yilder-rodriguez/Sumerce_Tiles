import 'dart:math';

import '../../../nucleo/constantes.dart';
import 'ficha.dart';

/// Reparte las fichas en carriles al azar, sin cambiar su ritmo.
///
/// Un carril sale maximo dos veces seguidas, y nunca justo despues de una
/// ficha larga, para que siempre se pueda jugar.
List<Ficha> mezclarCarriles(List<Ficha> fichas, Random azar) {
  final mezcladas = <Ficha>[];
  for (final ficha in fichas) {
    final evitar = _carrilPorEvitar(mezcladas);
    var carril = azar.nextInt(
      evitar == null ? cantidadCarriles : cantidadCarriles - 1,
    );
    if (evitar != null && carril >= evitar) carril++;
    mezcladas.add(ficha.enCarril(carril));
  }
  return mezcladas;
}

int? _carrilPorEvitar(List<Ficha> anteriores) {
  if (anteriores.isEmpty) return null;
  final ultima = anteriores.last;
  if (ultima.esLarga) return ultima.carril;
  if (anteriores.length < 2) return null;
  final penultima = anteriores[anteriores.length - 2];
  return penultima.carril == ultima.carril ? ultima.carril : null;
}
