import 'package:flutter/services.dart';

/// Letra que se muestra en cada carril cuando se juega con teclado.
const List<String> letrasCarriles = ['D', 'F', 'J', 'K'];

final Map<LogicalKeyboardKey, int> _carriles = {
  LogicalKeyboardKey.keyD: 0,
  LogicalKeyboardKey.keyF: 1,
  LogicalKeyboardKey.keyJ: 2,
  LogicalKeyboardKey.keyK: 3,
  LogicalKeyboardKey.arrowLeft: 0,
  LogicalKeyboardKey.arrowDown: 1,
  LogicalKeyboardKey.arrowUp: 2,
  LogicalKeyboardKey.arrowRight: 3,
};

int? carrilDeTecla(LogicalKeyboardKey tecla) => _carriles[tecla];

bool esTeclaPausa(LogicalKeyboardKey tecla) {
  return tecla == LogicalKeyboardKey.escape ||
      tecla == LogicalKeyboardKey.space;
}
