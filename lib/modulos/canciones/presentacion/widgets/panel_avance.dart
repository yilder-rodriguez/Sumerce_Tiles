import 'package:material_ui/material_ui.dart';

import '../../../../nucleo/tema/colores_app.dart';
import '../../../../nucleo/tema/tema_app.dart';
import '../../../../nucleo/texto.dart';
import '../../../progreso/progreso.dart';

/// Insignia y puntaje de la cancion escogida, con el boton de jugar.
class PanelAvance extends StatelessWidget {
  const PanelAvance({super.key, required this.record, required this.alJugar});

  static const int _segmentos = 10;

  final RecordCancion record;
  final VoidCallback alJugar;

  @override
  Widget build(BuildContext context) {
    final insignia = Insignia.paraPuntos(record.puntos);
    return Container(
      color: context.colores.fondo,
      padding: const EdgeInsets.fromLTRB(8, 6, 16, 6),
      child: Row(
        children: [
          DibujoInsignia(insignia: insignia, tamano: 84),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: Text(
                        insignia?.nombre ?? 'Sin insignia',
                        overflow: TextOverflow.ellipsis,
                        style: estiloTitulo(20, color: Colors.white),
                      ),
                    ),
                    Text(
                      conPuntos(record.puntos),
                      style: estiloTitulo(24, color: ColoresApp.amarillo),
                    ),
                  ],
                ),
                const SizedBox(height: 7),
                _Barra(llenos: _llenos(insignia)),
                const SizedBox(height: 7),
                Text(
                  _loQueFalta(insignia),
                  style: estiloTexto(14, color: ColoresApp.textoClaroSuave),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          IconButton.filled(
            onPressed: alJugar,
            tooltip: 'Jugar',
            style: IconButton.styleFrom(
              backgroundColor: ColoresApp.amarillo,
              foregroundColor: ColoresApp.tinta,
              fixedSize: const Size.square(58),
            ),
            icon: const Icon(Icons.play_arrow_rounded, size: 40),
          ),
        ],
      ),
    );
  }

  int _llenos(Insignia? actual) {
    if (actual == null) return 0;
    final siguiente = Insignia.siguiente(record.puntos);
    if (siguiente == null) return _segmentos;
    final avance =
        (record.puntos - actual.desde) / (siguiente.desde - actual.desde);
    return (avance * _segmentos).floor();
  }

  String _loQueFalta(Insignia? actual) {
    if (actual == null) return 'Tóquela y gane la primera';
    final siguiente = Insignia.siguiente(record.puntos);
    if (siguiente == null) return '¡Ya tiene la más alta!';
    final faltan = conPuntos(siguiente.desde - record.puntos);
    return 'Faltan $faltan para ${siguiente.nombre}';
  }
}

class _Barra extends StatelessWidget {
  const _Barra({required this.llenos});

  final int llenos;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (var i = 0; i < PanelAvance._segmentos; i++)
          Expanded(
            child: Container(
              height: 14,
              margin: const EdgeInsets.only(right: 3),
              decoration: BoxDecoration(
                color:
                    i < llenos ? ColoresApp.amarillo : ColoresApp.verdeApagado,
                borderRadius: const BorderRadius.vertical(
                  top: Radius.circular(1),
                  bottom: Radius.circular(4),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
