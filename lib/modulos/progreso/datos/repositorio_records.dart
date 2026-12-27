import '../../../nucleo/almacenamiento/almacen.dart';
import '../dominio/record.dart';

class RepositorioRecords {
  RepositorioRecords(this._almacen);

  static const String _clave = 'records';

  final Almacen _almacen;

  Map<String, RecordCancion> leer() {
    return {
      for (final MapEntry(:key, :value) in _almacen.leer(_clave).entries)
        key: RecordCancion.desdeMapa(value as Map<String, dynamic>),
    };
  }

  Future<void> guardar(Map<String, RecordCancion> records) {
    return _almacen.guardar(_clave, {
      for (final MapEntry(:key, :value) in records.entries) key: value.aMapa(),
    });
  }
}
