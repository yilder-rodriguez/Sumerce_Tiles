import 'package:flutter_test/flutter_test.dart';
import 'package:sumerce_tiles/modulos/progreso/progreso.dart';

void main() {
  test('cada puntaje da su insignia', () {
    expect(Insignia.paraPuntos(0), isNull);
    expect(Insignia.paraPuntos(1), Insignia.barro);
    expect(Insignia.paraPuntos(1499), Insignia.orquidea);
    expect(Insignia.paraPuntos(3000), Insignia.dorado);
    expect(Insignia.siguiente(3000), isNull);
  });

  test('el record guarda lo mejor de cada partida', () {
    const record = RecordCancion(puntos: 900, estrellas: 2);
    final nuevo =
        record.mejorCon(const RecordCancion(puntos: 1200, estrellas: 1));
    expect(nuevo.puntos, 1200);
    expect(nuevo.estrellas, 2);
  });
}
