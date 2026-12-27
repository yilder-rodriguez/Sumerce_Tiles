import 'package:flutter/foundation.dart';

import '../../../nucleo/texto.dart';
import '../datos/repositorio_canciones.dart';
import '../dominio/cancion.dart';

class CancionesControlador extends ChangeNotifier {
  CancionesControlador(this._repositorio);

  final RepositorioCanciones _repositorio;

  List<Cancion> _todas = const [];
  Categoria _categoria = Categoria.colombiana;
  String _busqueda = '';
  Cancion? _escogida;
  bool _fallo = false;

  Categoria get categoria => _categoria;
  Cancion? get escogida => _escogida;
  bool get buscando => _busqueda.isNotEmpty;
  bool get fallo => _fallo;

  /// Al buscar mira en todas; si no, solo en la categoria abierta.
  List<Cancion> get visibles {
    if (!buscando) {
      return _todas.where((c) => c.categoria == _categoria).toList();
    }
    return _todas.where((c) {
      return normalizar('${c.titulo} ${c.artista} ${c.lugar}')
          .contains(_busqueda);
    }).toList();
  }

  Future<void> cargar() async {
    try {
      _todas = await _repositorio.leer();
      _escogida = visibles.firstOrNull ?? _todas.firstOrNull;
      _fallo = false;
    } on Object catch (error) {
      debugPrint('No se pudo leer el catalogo: $error');
      _fallo = true;
    }
    notifyListeners();
  }

  void cambiarCategoria(Categoria categoria) {
    _categoria = categoria;
    _busqueda = '';
    _escogida = visibles.firstOrNull ?? _escogida;
    notifyListeners();
  }

  void buscar(String texto) {
    _busqueda = normalizar(texto);
    notifyListeners();
  }

  void escoger(Cancion cancion) {
    _escogida = cancion;
    notifyListeners();
  }
}
