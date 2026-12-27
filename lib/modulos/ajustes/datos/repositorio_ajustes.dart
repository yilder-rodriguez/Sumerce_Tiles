import '../../../nucleo/almacenamiento/almacen.dart';
import '../dominio/ajustes_jugador.dart';

class RepositorioAjustes {
  RepositorioAjustes(this._almacen);

  static const String _clave = 'ajustes';

  final Almacen _almacen;

  AjustesJugador leer() => AjustesJugador.desdeMapa(_almacen.leer(_clave));

  Future<void> guardar(AjustesJugador ajustes) {
    return _almacen.guardar(_clave, ajustes.aMapa());
  }
}
