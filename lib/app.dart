import 'package:material_ui/material_ui.dart';

import 'dependencias.dart';
import 'modulos/ajustes/ajustes.dart';
import 'modulos/canciones/canciones.dart';
import 'modulos/juego/juego.dart';
import 'nucleo/constantes.dart';
import 'nucleo/tema/colores_app.dart';
import 'nucleo/tema/tema_app.dart';

/// Raiz de la app. Es el unico lugar que conecta un modulo con otro.
class SumerceTilesApp extends StatelessWidget {
  const SumerceTilesApp({super.key, required this.dependencias});

  final Dependencias dependencias;

  @override
  Widget build(BuildContext context) {
    return ListenableBuilder(
      listenable: dependencias.ajustes,
      builder: (context, _) => MaterialApp(
        title: 'Sumerce Tiles',
        debugShowCheckedModeBanner: false,
        theme: TemaApp.claro,
        darkTheme: TemaApp.oscuro,
        themeMode: dependencias.ajustes.actuales.oscuro
            ? ThemeMode.dark
            : ThemeMode.light,
        builder: (context, hijo) => _MarcoCelular(
          menosMovimiento: dependencias.ajustes.actuales.menosMovimiento,
          child: hijo!,
        ),
        home: Builder(
          builder: (context) => PantallaCanciones(
            controlador: dependencias.canciones,
            progreso: dependencias.progreso,
            alAbrirAjustes: () => PanelAjustes.mostrar(
              context,
              controlador: dependencias.ajustes,
              audio: dependencias.audio,
            ),
            alJugar: (cancion) => _abrirJuego(context, cancion),
          ),
        ),
      ),
    );
  }

  void _abrirJuego(BuildContext context, Cancion cancion) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => PantallaJuego(
          cancion: cancion,
          audio: dependencias.audio,
          ajustes: dependencias.ajustes,
          progreso: dependencias.progreso,
          fichas: dependencias.fichas,
        ),
      ),
    );
  }
}

/// En pantallas anchas (web) deja el juego del ancho de un celular.
class _MarcoCelular extends StatelessWidget {
  const _MarcoCelular({required this.menosMovimiento, required this.child});

  final bool menosMovimiento;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final medidas = MediaQuery.of(context);
    return MediaQuery(
      data: medidas.copyWith(
        disableAnimations: medidas.disableAnimations || menosMovimiento,
      ),
      child: ColoredBox(
        color: ColoresApp.noche,
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: anchoMaximoApp),
            child: ClipRect(child: child),
          ),
        ),
      ),
    );
  }
}
