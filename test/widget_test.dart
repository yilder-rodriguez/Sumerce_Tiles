import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sumerce_tiles/modulos/canciones/canciones.dart';
import 'package:sumerce_tiles/nucleo/constantes.dart';
import 'package:sumerce_tiles/nucleo/texto.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('buscar no tiene en cuenta tildes ni mayusculas', () {
    expect(normalizar('  Quédate '), 'quedate');
    expect(conPuntos(12180), '12.180');
  });

  test('cada cancion del catalogo tiene audio y notas validas', () async {
    for (final cancion in await RepositorioCanciones().leer()) {
      final audio = await rootBundle.load(cancion.rutaAudio);
      expect(audio.lengthInBytes, greaterThan(0), reason: cancion.id);
      final notas =
          jsonDecode(await rootBundle.loadString(cancion.rutaNotas)) as List;
      var anterior = 0;
      for (final nota in notas.cast<List<dynamic>>()) {
        expect(nota[0], greaterThan(anterior), reason: cancion.id);
        expect(nota[1], inInclusiveRange(0, cantidadCarriles - 1));
        anterior = nota[0] as int;
      }
    }
  });
}
