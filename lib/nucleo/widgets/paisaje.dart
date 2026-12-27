import 'package:material_ui/material_ui.dart';

import '../tema/colores_app.dart';

/// Fondo de una cancion: su foto o, si no tiene, un paisaje dibujado.
class Paisaje extends StatelessWidget {
  const Paisaje({super.key, required this.indice, this.foto});

  final int indice;
  final String? foto;

  @override
  Widget build(BuildContext context) {
    final foto = this.foto;
    final colores = context.colores;
    final dibujo = CustomPaint(
      painter: _PintorPaisaje(colores: colores, cielo: colores.cielo(indice)),
      size: Size.infinite,
    );
    if (foto == null) return dibujo;
    return Image.asset(
      foto,
      fit: BoxFit.cover,
      width: double.infinity,
      height: double.infinity,
      errorBuilder: (_, __, ___) => dibujo,
    );
  }
}

class _PintorPaisaje extends CustomPainter {
  const _PintorPaisaje({required this.colores, required this.cielo});

  final ColoresApp colores;
  final Color cielo;

  static const List<Offset> _estrellas = [
    Offset(.08, .30),
    Offset(.22, .12),
    Offset(.38, .34),
    Offset(.52, .10),
    Offset(.60, .28),
    Offset(.90, .14),
    Offset(.95, .40),
  ];

  @override
  void paint(Canvas canvas, Size size) {
    final ancho = size.width;
    final alto = size.height;
    canvas.drawRect(Offset.zero & size, Paint()..color = cielo);
    if (colores.esOscuro) {
      final blanco = Paint()..color = Colors.white;
      for (final e in _estrellas) {
        canvas.drawCircle(Offset(e.dx * ancho, e.dy * alto), 2, blanco);
      }
    }
    canvas.drawCircle(
      Offset(ancho * .76, alto * .42),
      ancho * .15,
      Paint()..color = colores.sol,
    );
    canvas.drawPath(
      Path()
        ..moveTo(0, alto * .78)
        ..cubicTo(ancho * .14, alto * .56, ancho * .3, alto * .54, ancho * .42,
            alto * .72)
        ..cubicTo(ancho * .55, alto * .52, ancho * .72, alto * .52, ancho * .84,
            alto * .68)
        ..quadraticBezierTo(ancho * .92, alto * .6, ancho, alto * .66)
        ..lineTo(ancho, alto)
        ..lineTo(0, alto)
        ..close(),
      Paint()..color = colores.montanaLejos,
    );
    canvas.drawPath(
      Path()
        ..moveTo(0, alto * .92)
        ..cubicTo(ancho * .2, alto * .74, ancho * .38, alto * .78, ancho * .54,
            alto * .88)
        ..cubicTo(
            ancho * .7, alto * .74, ancho * .86, alto * .78, ancho, alto * .88)
        ..lineTo(ancho, alto)
        ..lineTo(0, alto)
        ..close(),
      Paint()..color = colores.montanaCerca,
    );
  }

  @override
  bool shouldRepaint(_PintorPaisaje oldDelegate) {
    return oldDelegate.cielo != cielo || oldDelegate.colores != colores;
  }
}
