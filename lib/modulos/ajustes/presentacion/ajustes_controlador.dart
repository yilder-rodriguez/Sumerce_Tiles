import 'dart:async';

import 'package:flutter/foundation.dart';

import '../datos/repositorio_ajustes.dart';
import '../dominio/ajustes_jugador.dart';

class AjustesControlador extends ChangeNotifier {
  AjustesControlador(this._repositorio) : _actuales = _repositorio.leer();

  final RepositorioAjustes _repositorio;
  AjustesJugador _actuales;

  AjustesJugador get actuales => _actuales;

  void cambiar(AjustesJugador nuevos) {
    _actuales = nuevos;
    unawaited(_repositorio.guardar(nuevos));
    notifyListeners();
  }
}
