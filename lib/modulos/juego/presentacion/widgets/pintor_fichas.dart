import 'package:material_ui/material_ui.dart';

import '../../../../nucleo/constantes.dart';
import '../../../../nucleo/tema/colores_app.dart';
import '../../../../nucleo/tema/tema_app.dart';
import '../../dominio/ficha.dart';
import '../juego_controlador.dart';
import '../teclado.dart';

/// Dibuja los carriles, la linea de toque y las fichas visibles.
class PintorFichas extends CustomPainter {
  PintorFichas(this.controlador, {required this.conLetras})
      : super(repaint: controlador.tiempo);

  static const double _margen = 5;
  static const double _canto = 10;
  static const Radius _radio = Radius.circular(14);

  /// Segundos que tarda en desvanecerse una ficha tocada.
  static const double _desvanecer = 0.22;

  final JuegoControlador controlador;

  /// Muestra la letra de cada carril cuando se juega con teclado.
  final bool conLetras;

  @override
  void paint(Canvas canvas, Size size) {
    final linea = size.height * alturaLinea;
    final ancho = size.width / cantidadCarriles;
    _dibujarCarriles(canvas, size, ancho, linea);
    _dibujarFichas(canvas, size, ancho, linea);
    if (conLetras) _dibujarLetras(canvas, size, ancho, linea);
  }

  void _dibujarCarriles(Canvas canvas, Size size, double ancho, double linea) {
    final separador = Paint()..color = const Color(0x33FFFFFF);
    for (var i = 1; i < cantidadCarriles; i++) {
      canvas.drawRect(Rect.fromLTWH(ancho * i, 0, 1, size.height), separador);
    }
    final oprimido = controlador.carrilOprimido;
    if (oprimido != null) {
      final caja = Rect.fromLTRB(
        ancho * oprimido,
        linea * .35,
        ancho * (oprimido + 1),
        size.height,
      );
      canvas.drawRect(
        caja,
        Paint()
          ..shader = const LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0x00FFD23F), Color(0x73FFD23F)],
          ).createShader(caja),
      );
    }
    canvas.drawRect(
      Rect.fromLTWH(0, linea - 10, size.width, 20),
      Paint()..color = const Color(0x33FFD23F),
    );
    canvas.drawRect(
      Rect.fromLTWH(0, linea - 1.5, size.width, 3),
      Paint()..color = ColoresApp.amarillo,
    );
  }

  void _dibujarFichas(Canvas canvas, Size size, double ancho, double linea) {
    final motor = controlador.motor;
    final ahora = controlador.tiempo.value;
    final porSegundo = linea / motor.tiempoVisible;
    final altoFicha = size.height * .145;

    for (var i = controlador.primeraVisible; i < motor.fichas.length; i++) {
      final ficha = motor.fichas[i];
      final abajo = linea - (ficha.tiempo - ahora) * porSegundo + altoFicha / 2;
      if (abajo < 0) break;
      final caja = Rect.fromLTRB(
        ficha.carril * ancho + _margen,
        abajo - altoFicha - ficha.duracion * porSegundo,
        (ficha.carril + 1) * ancho - _margen,
        abajo,
      );
      if (identical(ficha, motor.sostenida)) {
        _dibujarSostenida(canvas, caja, linea);
      } else if (i < motor.siguiente) {
        _dibujarTocada(canvas, caja, ahora - controlador.instanteDe(i));
      } else if (i == motor.siguiente &&
          controlador.fase == FaseJuego.perdida) {
        _dibujarTecla(canvas, caja, _Tinte.fallada);
      } else {
        _dibujarTecla(canvas, caja, _Tinte.normal);
        if (ficha.esLarga) _dibujarGuia(canvas, caja);
      }
    }
  }

  /// Tecla de piano: canto oscuro abajo, cara con luz y un punto de toque.
  void _dibujarTecla(Canvas canvas, Rect caja, _Tinte tinte) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(caja.shift(const Offset(0, 5)), _radio),
      Paint()..color = const Color(0x59061A17),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(caja, _radio),
      Paint()..color = tinte.canto,
    );
    final cara = Rect.fromLTRB(
      caja.left,
      caja.top,
      caja.right,
      caja.bottom - _canto,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(cara, _radio),
      Paint()
        ..shader = LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [tinte.arriba, tinte.abajo],
        ).createShader(cara),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(cara.left + 9, cara.top + 7, cara.width - 18, 4),
        const Radius.circular(2),
      ),
      Paint()..color = const Color(0xB3FFFFFF),
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: Offset(cara.center.dx, cara.bottom - 16),
          width: cara.width * .4,
          height: 7,
        ),
        const Radius.circular(4),
      ),
      Paint()..color = tinte.punto,
    );
  }

  /// Raya que muestra hasta donde hay que mantener una ficha larga.
  void _dibujarGuia(Canvas canvas, Rect caja) {
    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTRB(
          caja.center.dx - 4,
          caja.top + 22,
          caja.center.dx + 4,
          caja.bottom - 46,
        ),
        const Radius.circular(4),
      ),
      Paint()..color = ColoresApp.verde,
    );
  }

  /// Se llena de amarillo desde abajo mientras se mantiene.
  void _dibujarSostenida(Canvas canvas, Rect caja, double linea) {
    _dibujarTecla(canvas, caja, _Tinte.normal);
    final lleno = Rect.fromLTRB(
      caja.left,
      linea.clamp(caja.top, caja.bottom),
      caja.right,
      caja.bottom,
    );
    canvas.drawRRect(
      RRect.fromRectAndRadius(lleno, _radio),
      Paint()..color = ColoresApp.amarillo,
    );
  }

  /// Al acertar crece un poquito y se desvanece.
  void _dibujarTocada(Canvas canvas, Rect caja, double edad) {
    final parte = (edad / _desvanecer).clamp(0.0, 1.0);
    if (parte >= 1) return;
    canvas.drawRRect(
      RRect.fromRectAndRadius(caja.inflate(10 * parte), _radio),
      Paint()
        ..color = ColoresApp.amarillo.withAlpha(((1 - parte) * 230).round()),
    );
  }

  void _dibujarLetras(Canvas canvas, Size size, double ancho, double linea) {
    final y = (linea + size.height) / 2 + 20;
    for (var i = 0; i < cantidadCarriles; i++) {
      final centro = Offset(ancho * (i + .5), y);
      final activo = controlador.carrilOprimido == i;
      canvas.drawRRect(
        RRect.fromRectAndRadius(
          Rect.fromCenter(center: centro, width: 48, height: 48),
          const Radius.circular(12),
        ),
        Paint()..color = activo ? ColoresApp.amarillo : const Color(0xB3061A17),
      );
      final letra = TextPainter(
        text: TextSpan(
          text: letrasCarriles[i],
          style: estiloTitulo(
            26,
            color: activo ? ColoresApp.tinta : Colors.white,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      letra.paint(
        canvas,
        centro - Offset(letra.width / 2, letra.height / 2),
      );
      letra.dispose();
    }
  }

  @override
  bool shouldRepaint(PintorFichas oldDelegate) => true;
}

enum _Tinte {
  normal(
    arriba: Colors.white,
    abajo: Color(0xFFDCEFE8),
    canto: Color(0xFF7FA79B),
    punto: ColoresApp.verde,
  ),
  fallada(
    arriba: Color(0xFFF27A70),
    abajo: ColoresApp.rojo,
    canto: ColoresApp.rojoOscuro,
    punto: ColoresApp.rojoOscuro,
  );

  const _Tinte({
    required this.arriba,
    required this.abajo,
    required this.canto,
    required this.punto,
  });

  final Color arriba;
  final Color abajo;
  final Color canto;
  final Color punto;
}
