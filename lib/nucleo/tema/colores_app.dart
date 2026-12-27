import 'package:material_ui/material_ui.dart';

/// Colores de la app para el modo claro y el oscuro.
class ColoresApp {
  const ColoresApp._({
    required this.fondo,
    required this.tecla,
    required this.textoTecla,
    required this.textoSuave,
    required this.panel,
    required this.textoPanel,
    required this.sol,
    required this.montanaLejos,
    required this.montanaCerca,
    required this.acento,
  });

  final Color fondo;
  final Color tecla;
  final Color textoTecla;
  final Color textoSuave;
  final Color panel;
  final Color textoPanel;
  final Color sol;
  final Color montanaLejos;
  final Color montanaCerca;
  final Color acento;

  static const Color amarillo = Color(0xFFFFD23F);
  static const Color tinta = Color(0xFF0C2B26);
  static const Color noche = Color(0xFF061A17);
  static const Color verde = Color(0xFF14735B);
  static const Color verdeApagado = Color(0xFF24504A);
  static const Color rojo = Color(0xFFE0483E);
  static const Color rojoOscuro = Color(0xFFA32A22);
  static const Color textoClaroSuave = Color(0xFFD5E8E1);

  static const ColoresApp claro = ColoresApp._(
    fondo: tinta,
    tecla: Colors.white,
    textoTecla: tinta,
    textoSuave: Color(0xFF2C4F48),
    panel: Colors.white,
    textoPanel: tinta,
    sol: amarillo,
    montanaLejos: Color(0xFF2E9C7C),
    montanaCerca: verde,
    acento: verde,
  );

  static const ColoresApp oscuro = ColoresApp._(
    fondo: noche,
    tecla: Color(0xFF1D4740),
    textoTecla: Colors.white,
    textoSuave: Color(0xFFC5DAD3),
    panel: Color(0xFF123A33),
    textoPanel: Colors.white,
    sol: Color(0xFFF6F2D4),
    montanaLejos: Color(0xFF1D5E4E),
    montanaCerca: Color(0xFF123F35),
    acento: amarillo,
  );

  static const List<Color> _cielosClaros = [
    Color(0xFF7FD0C0),
    Color(0xFF9CCBF2),
    Color(0xFFFFB886),
    Color(0xFFF9C5B8),
    Color(0xFFCDE6A0),
    Color(0xFFBFC8F4),
  ];

  static const List<Color> _cielosOscuros = [
    Color(0xFF1F3768),
    Color(0xFF173F66),
    Color(0xFF3D2C5E),
    Color(0xFF4A2A4F),
    Color(0xFF1B4A57),
    Color(0xFF232C63),
  ];

  bool get esOscuro => identical(this, oscuro);

  Color cielo(int indice) {
    final cielos = esOscuro ? _cielosOscuros : _cielosClaros;
    return cielos[indice % cielos.length];
  }
}

extension ColoresDelContexto on BuildContext {
  ColoresApp get colores => Theme.of(this).brightness == Brightness.dark
      ? ColoresApp.oscuro
      : ColoresApp.claro;
}
