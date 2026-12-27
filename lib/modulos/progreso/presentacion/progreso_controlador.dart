import 'dart:async';

import 'package:flutter/foundation.dart';

import '../datos/repositorio_records.dart';
import '../dominio/record.dart';

class ProgresoControlador extends ChangeNotifier {
  ProgresoControlador(this._repositorio) : _records = _repositorio.leer();

  final RepositorioRecords _repositorio;
  final Map<String, RecordCancion> _records;

  RecordCancion recordDe(String idCancion) =>
      _records[idCancion] ?? const RecordCancion();

  /// Guarda la partida y dice si fue un nuevo record.
  bool registrar(String idCancion, RecordCancion partida) {
    final anterior = recordDe(idCancion);
    _records[idCancion] = anterior.mejorCon(partida);
    unawaited(_repositorio.guardar(_records));
    notifyListeners();
    return partida.puntos > anterior.puntos;
  }
}
