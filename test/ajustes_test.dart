import 'package:flutter_test/flutter_test.dart';
import 'package:sumerce_tiles/modulos/ajustes/dominio/medidor_retraso.dart';

void main() {
  test('un toque malo no dana la medida del retraso', () {
    final medidor = MedidorRetraso();
    for (final (i, retraso) in [120, 118, 122, 119, 121, 600].indexed) {
      medidor
        ..anotarGolpe(i * 700)
        ..anotarToque(i * 700 + retraso);
    }
    expect(medidor.listo, isTrue);
    expect(medidor.retrasoMs, inInclusiveRange(118, 122));
  });
}
