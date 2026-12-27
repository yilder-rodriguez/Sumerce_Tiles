import 'modulos/ajustes/ajustes.dart';
import 'modulos/canciones/canciones.dart';
import 'modulos/juego/juego.dart';
import 'modulos/progreso/progreso.dart';
import 'nucleo/almacenamiento/almacen.dart';
import 'nucleo/audio/servicio_audio.dart';

/// Crea una sola vez lo que usa toda la app y lo reparte a los modulos.
class Dependencias {
  Dependencias._({
    required this.audio,
    required this.ajustes,
    required this.progreso,
    required this.canciones,
    required this.fichas,
  });

  final ServicioAudio audio;
  final AjustesControlador ajustes;
  final ProgresoControlador progreso;
  final CancionesControlador canciones;
  final RepositorioFichas fichas;

  static Future<Dependencias> crear() async {
    final almacen = await Almacen.abrir();
    final audio = ServicioAudioSoloud();
    return Dependencias._(
      audio: audio,
      ajustes: AjustesControlador(RepositorioAjustes(almacen)),
      progreso: ProgresoControlador(RepositorioRecords(almacen)),
      canciones: CancionesControlador(RepositorioCanciones())..cargar(),
      fichas: RepositorioFichas(),
    );
  }
}
