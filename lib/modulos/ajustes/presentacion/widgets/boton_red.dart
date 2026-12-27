import 'dart:async';

import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../nucleo/tema/colores_app.dart';

/// Abre una red social en el navegador o en su app.
class BotonRed extends StatelessWidget {
  const BotonRed({
    super.key,
    required this.nombre,
    required this.enlace,
    required this.logo,
  });

  final String nombre;
  final String enlace;
  final Widget logo;

  Future<void> _abrir() async {
    try {
      await launchUrl(
        Uri.parse(enlace),
        mode: LaunchMode.externalApplication,
      );
    } on Object catch (error) {
      debugPrint('No se pudo abrir $enlace: $error');
    }
  }

  @override
  Widget build(BuildContext context) {
    return IconButton(
      onPressed: () => unawaited(_abrir()),
      tooltip: nombre,
      iconSize: 28,
      style: IconButton.styleFrom(
        backgroundColor: ColoresApp.tinta,
        foregroundColor: Colors.white,
        fixedSize: const Size.square(56),
      ),
      icon: logo,
    );
  }
}
