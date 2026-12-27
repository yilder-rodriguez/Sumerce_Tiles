import 'package:material_ui/material_ui.dart';

import '../../../../nucleo/tema/colores_app.dart';
import '../../../../nucleo/tema/tema_app.dart';
import '../../../progreso/progreso.dart';
import '../../dominio/cancion.dart';

/// Una cancion de la lista, dibujada como tecla de un piano acostado.
class TeclaCancion extends StatelessWidget {
  const TeclaCancion({
    super.key,
    required this.cancion,
    required this.record,
    required this.escogida,
    required this.posicion,
    required this.total,
    required this.alEscoger,
  });

  static const double alto = 72;
  static const double _separacion = 3;
  static const double _altoNegra = 41;

  final Cancion cancion;
  final RecordCancion record;
  final bool escogida;
  final int posicion;
  final int total;
  final VoidCallback alEscoger;

  /// En un piano no hay tecla negra entre todas las blancas.
  bool _negraDespuesDe(int i) {
    return i >= 0 && i < total - 1 && i % 7 != 2 && i % 7 != 6;
  }

  @override
  Widget build(BuildContext context) {
    final colores = context.colores;
    final texto = escogida ? ColoresApp.tinta : colores.textoTecla;
    final suave = escogida ? const Color(0xFF2C4F48) : colores.textoSuave;
    return ColoredBox(
      color: colores.fondo,
      child: Stack(
        children: [
          Positioned.fill(
            bottom: _separacion,
            child: Material(
              color: escogida ? ColoresApp.amarillo : colores.tecla,
              borderRadius:
                  const BorderRadius.horizontal(right: Radius.circular(10)),
              clipBehavior: Clip.antiAlias,
              child: Semantics(
                button: true,
                selected: escogida,
                child: InkWell(
                  onTap: alEscoger,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 58, right: 16),
                    child: _contenido(texto, suave),
                  ),
                ),
              ),
            ),
          ),
          // Cada tecla negra se reparte entre las dos filas que toca.
          if (_negraDespuesDe(posicion - 1))
            _MediaNegra(color: colores.fondo, arriba: true),
          if (_negraDespuesDe(posicion))
            _MediaNegra(color: colores.fondo, arriba: false),
        ],
      ),
    );
  }

  Widget _contenido(Color texto, Color suave) {
    return Row(
      children: [
        DibujoInsignia(
          insignia: Insignia.paraPuntos(record.puntos),
          tamano: 58,
        ),
        const SizedBox(width: 6),
        Expanded(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                cancion.titulo,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: estiloTitulo(18, color: texto),
              ),
              const SizedBox(height: 3),
              Text(
                cancion.artista,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: estiloTexto(14, color: suave),
              ),
            ],
          ),
        ),
        const SizedBox(width: 6),
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            _MarcaNivel(nivel: cancion.nivel, color: texto),
            const SizedBox(height: 4),
            Estrellas(ganadas: record.estrellas, color: texto),
          ],
        ),
      ],
    );
  }
}

class _MediaNegra extends StatelessWidget {
  const _MediaNegra({required this.color, required this.arriba});

  final Color color;
  final bool arriba;

  @override
  Widget build(BuildContext context) {
    const radio = Radius.circular(8);
    return Positioned(
      left: 0,
      top: arriba ? 0 : null,
      bottom: arriba ? null : 0,
      width: 52,
      height: TeclaCancion._altoNegra / 2,
      child: IgnorePointer(
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: color,
            borderRadius: arriba
                ? const BorderRadius.only(bottomRight: radio)
                : const BorderRadius.only(topRight: radio),
          ),
        ),
      ),
    );
  }
}

class _MarcaNivel extends StatelessWidget {
  const _MarcaNivel({required this.nivel, required this.color});

  final Nivel nivel;
  final Color color;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(nivel.nombre, style: estiloTexto(14, color: color, fuerte: true)),
        const SizedBox(width: 4),
        for (final teclaNivel in Nivel.values)
          Container(
            width: 6,
            height: 17,
            margin: const EdgeInsets.only(left: 2),
            decoration: BoxDecoration(
              color: teclaNivel.teclas <= nivel.teclas ? color : null,
              border: Border.all(color: color, width: 1.5),
              borderRadius: BorderRadius.circular(2),
            ),
          ),
      ],
    );
  }
}
