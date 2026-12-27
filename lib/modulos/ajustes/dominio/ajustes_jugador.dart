/// Gustos del jugador. No cambia: para modificarlo se saca una copia.
class AjustesJugador {
  const AjustesJugador({
    this.oscuro = false,
    this.volumenMusica = .9,
    this.vibracion = true,
    this.menosMovimiento = false,
    this.retrasoMs = 0,
  });

  factory AjustesJugador.desdeMapa(Map<String, dynamic> mapa) {
    const base = AjustesJugador();
    return AjustesJugador(
      oscuro: mapa['oscuro'] as bool? ?? base.oscuro,
      volumenMusica:
          (mapa['volumenMusica'] as num?)?.toDouble() ?? base.volumenMusica,
      vibracion: mapa['vibracion'] as bool? ?? base.vibracion,
      menosMovimiento: mapa['menosMovimiento'] as bool? ?? base.menosMovimiento,
      retrasoMs: mapa['retrasoMs'] as int? ?? base.retrasoMs,
    );
  }

  final bool oscuro;
  final double volumenMusica;
  final bool vibracion;
  final bool menosMovimiento;

  /// Lo que tarda el sonido en llegar al oido, por ejemplo con Bluetooth.
  final int retrasoMs;

  AjustesJugador copiar({
    bool? oscuro,
    double? volumenMusica,
    bool? vibracion,
    bool? menosMovimiento,
    int? retrasoMs,
  }) {
    return AjustesJugador(
      oscuro: oscuro ?? this.oscuro,
      volumenMusica: volumenMusica ?? this.volumenMusica,
      vibracion: vibracion ?? this.vibracion,
      menosMovimiento: menosMovimiento ?? this.menosMovimiento,
      retrasoMs: retrasoMs ?? this.retrasoMs,
    );
  }

  Map<String, dynamic> aMapa() => {
        'oscuro': oscuro,
        'volumenMusica': volumenMusica,
        'vibracion': vibracion,
        'menosMovimiento': menosMovimiento,
        'retrasoMs': retrasoMs,
      };
}
