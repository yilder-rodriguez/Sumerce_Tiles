import 'package:font_awesome_flutter/font_awesome_flutter.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../nucleo/constantes.dart';
import '../../../../nucleo/tema/colores_app.dart';
import '../../../../nucleo/tema/tema_app.dart';
import 'boton_red.dart';

class VistaCreditos extends StatelessWidget {
  const VistaCreditos({super.key});

  @override
  Widget build(BuildContext context) {
    final color = context.colores.textoPanel;
    return Column(
      children: [
        const SizedBox(height: 12),
        Image.asset(
          'assets/marca/icono.png',
          width: 112,
          semanticLabel: 'Logo de Sumerce Tiles',
        ),
        const SizedBox(height: 16),
        Text('Creado por', style: estiloTexto(17, color: color)),
        const SizedBox(height: 4),
        Text(nombreCreador, style: estiloTitulo(28, color: color)),
        const SizedBox(height: 16),
        const Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            BotonRed(
              nombre: 'GitHub',
              enlace: enlaceGithub,
              logo: FaIcon(FontAwesomeIcons.github),
            ),
            SizedBox(width: 14),
            BotonRed(
              nombre: 'Instagram',
              enlace: enlaceInstagram,
              logo: FaIcon(FontAwesomeIcons.instagram),
            ),
            SizedBox(width: 14),
            BotonRed(
              nombre: 'X',
              enlace: enlaceX,
              logo: FaIcon(FontAwesomeIcons.xTwitter),
            ),
          ],
        ),
        const SizedBox(height: 16),
      ],
    );
  }
}
