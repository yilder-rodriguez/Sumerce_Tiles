import 'package:material_ui/material_ui.dart';

import '../../../../nucleo/tema/colores_app.dart';
import '../../../../nucleo/tema/tema_app.dart';
import '../../../../nucleo/texto.dart';
import '../../../../nucleo/widgets/boton_grande.dart';
import '../../../progreso/progreso.dart';
import '../juego_controlador.dart';
import 'velo.dart';

class CapaResultado extends StatelessWidget {
  const CapaResultado({
    super.key,
    required this.controlador,
    required this.alRepetir,
    required this.alSalir,
  });

  final JuegoControlador controlador;
  final VoidCallback alRepetir;
  final VoidCallback alSalir;

  @override
  Widget build(BuildContext context) {
    final motor = controlador.motor;
    final cancion = controlador.cancion;
    final insignia = Insignia.paraPuntos(motor.puntaje);
    final gano = controlador.fase == FaseJuego.ganada;
    return Velo(
      children: [
        Text(
          gano ? '¡Qué berraquera!' : '¡Paila!',
          textAlign: TextAlign.center,
          style: estiloTitulo(48, color: Colors.white),
        ),
        const SizedBox(height: 6),
        Text(
          '${cancion.titulo}, ${cancion.artista}',
          textAlign: TextAlign.center,
          style: estiloTexto(17, color: ColoresApp.textoClaroSuave),
        ),
        const SizedBox(height: 10),
        DibujoInsignia(insignia: insignia, tamano: 180),
        Text(
          insignia?.nombre ?? 'Sin insignia',
          style: estiloTitulo(22, color: Colors.white),
        ),
        const SizedBox(height: 14),
        Text(
          conPuntos(motor.puntaje),
          style: estiloTitulo(64, color: ColoresApp.amarillo),
        ),
        Text(
          controlador.nuevoRecord
              ? '¡Nuevo récord!'
              : 'Su récord: ${conPuntos(controlador.record.puntos)}',
          style: estiloTexto(17, color: Colors.white),
        ),
        const SizedBox(height: 10),
        Estrellas(
          ganadas: motor.estrellas,
          color: ColoresApp.amarillo,
          tamano: 48,
        ),
        const SizedBox(height: 22),
        BotonGrande(texto: 'Otra vez', alOprimir: alRepetir),
        const SizedBox(height: 12),
        BotonGrande(texto: 'Canciones', alOprimir: alSalir, principal: false),
      ],
    );
  }
}
