import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:sumerce_tiles/modulos/juego/dominio/ficha.dart';
import 'package:sumerce_tiles/modulos/juego/dominio/mezclador.dart';
import 'package:sumerce_tiles/nucleo/constantes.dart';

void main() {
  final fichas = [
    for (var i = 0; i < 300; i++)
      Ficha(tiempo: i + 1, carril: 0, duracion: i % 5 == 0 ? .5 : 0),
  ];

  List<int> carriles(int semilla) {
    return [
      for (final f in mezclarCarriles(fichas, Random(semilla))) f.carril,
    ];
  }

  test('cada partida sale distinta', () {
    expect(carriles(1), isNot(carriles(2)));
  });

  test('conserva el ritmo y usa todos los carriles', () {
    final mezcladas = mezclarCarriles(fichas, Random(3));
    for (var i = 0; i < fichas.length; i++) {
      expect(mezcladas[i].tiempo, fichas[i].tiempo);
      expect(mezcladas[i].duracion, fichas[i].duracion);
    }
    expect(carriles(3).toSet(), {
      for (var i = 0; i < cantidadCarriles; i++) i,
    });
  });

  test('no repite tres veces ni despues de una ficha larga', () {
    final salida = carriles(4);
    for (var i = 1; i < salida.length; i++) {
      if (fichas[i - 1].esLarga) expect(salida[i], isNot(salida[i - 1]));
      if (i > 1 && salida[i - 1] == salida[i - 2]) {
        expect(salida[i], isNot(salida[i - 1]));
      }
    }
  });
}
