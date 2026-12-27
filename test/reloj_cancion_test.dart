import 'package:flutter_test/flutter_test.dart';
import 'package:sumerce_tiles/nucleo/audio/reloj_cancion.dart';

void main() {
  const cuadro = 1 / 60;

  test('avanza parejo aunque el sonido avise a saltos', () {
    final reloj = RelojCancion();
    var real = 0.0;
    var anterior = 0.0;
    for (var i = 1; i <= 600; i++) {
      real += cuadro;
      // El sonido solo actualiza su posicion cada 93 ms.
      reloj.avanzar(cuadro, (real / .093).floor() * .093);
      if (i > 60) {
        expect(reloj.tiempo - anterior, inInclusiveRange(.002, .032));
      }
      anterior = reloj.tiempo;
    }
    expect(reloj.tiempo, closeTo(real, .1));
  });

  test('si se desfasa mucho, salta a la posicion real', () {
    final reloj = RelojCancion()..avanzar(cuadro, 5);
    expect(reloj.tiempo, 5);
  });
}
