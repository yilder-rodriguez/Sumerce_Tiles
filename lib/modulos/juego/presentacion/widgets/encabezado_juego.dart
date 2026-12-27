import 'package:material_ui/material_ui.dart';

import '../../../../nucleo/constantes.dart';
import '../../../../nucleo/tema/colores_app.dart';
import '../../../../nucleo/tema/tema_app.dart';
import '../../../../nucleo/texto.dart';
import '../../../progreso/progreso.dart';
import '../juego_controlador.dart';

/// Pausa, avance, insignias, puntaje y mensajes de la partida.
class EncabezadoJuego extends StatelessWidget {
  const EncabezadoJuego({super.key, required this.controlador});

  final JuegoControlador controlador;

  @override
  Widget build(BuildContext context) {
    final motor = controlador.motor;
    final actual = Insignia.paraPuntos(motor.puntaje);
    return Align(
      alignment: Alignment.topCenter,
      child: DecoratedBox(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            stops: [0, .8, 1],
            colors: [ColoresApp.noche, Color(0xE6061A17), Color(0x00061A17)],
          ),
        ),
        child: SafeArea(
          bottom: false,
          child: Padding(
            padding: const EdgeInsets.fromLTRB(8, 6, 10, 18),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    IconButton(
                      onPressed: controlador.pausar,
                      tooltip: 'Pausar',
                      icon: const Icon(
                        Icons.pause_rounded,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                    Expanded(
                      child: _Avance(
                        avance: motor.avance,
                        estrellas: motor.estrellas,
                      ),
                    ),
                    const SizedBox(width: 18),
                    DibujoInsignia(
                      insignia: actual,
                      tamano: 56,
                      colorVacia: Colors.white,
                    ),
                  ],
                ),
                _FilaInsignias(puntaje: motor.puntaje, actual: actual),
                Text(
                  conPuntos(motor.puntaje),
                  style: estiloTitulo(46, color: Colors.white),
                ),
                Text(
                  controlador.mensaje,
                  style: estiloTitulo(24, color: ColoresApp.amarillo),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _FilaInsignias extends StatelessWidget {
  const _FilaInsignias({required this.puntaje, required this.actual});

  final int puntaje;
  final Insignia? actual;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        for (final insignia in Insignia.values)
          Expanded(
            child: Column(
              children: [
                DibujoInsignia(
                  insignia: insignia,
                  tamano: 46,
                  ganada: puntaje >= insignia.desde,
                ),
                Container(
                  width: 28,
                  height: 4,
                  decoration: BoxDecoration(
                    color: insignia == actual ? ColoresApp.amarillo : null,
                    borderRadius: BorderRadius.circular(2),
                  ),
                ),
              ],
            ),
          ),
      ],
    );
  }
}

class _Avance extends StatelessWidget {
  const _Avance({required this.avance, required this.estrellas});

  static const double _estrella = 28;

  final double avance;
  final int estrellas;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: _estrella,
      child: LayoutBuilder(
        builder: (context, medidas) => Stack(
          clipBehavior: Clip.none,
          alignment: Alignment.centerLeft,
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(3),
              child: LinearProgressIndicator(
                value: avance,
                minHeight: 6,
                color: ColoresApp.amarillo,
                backgroundColor: const Color(0x66FFFFFF),
              ),
            ),
            for (var i = 1; i <= estrellasMaximas; i++)
              Positioned(
                left: medidas.maxWidth * i / estrellasMaximas - _estrella / 2,
                child: Icon(
                  Icons.star_rounded,
                  size: _estrella,
                  color: i <= estrellas ? ColoresApp.amarillo : Colors.white,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
