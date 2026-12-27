import 'package:material_ui/material_ui.dart';

import '../../../../nucleo/tema/colores_app.dart';
import '../../../../nucleo/tema/tema_app.dart';
import '../../../../nucleo/widgets/paisaje.dart';
import '../../dominio/cancion.dart';

/// Muestra el lugar de la cancion escogida y las dos categorias.
class LugarCancion extends StatelessWidget {
  const LugarCancion({
    super.key,
    required this.cancion,
    required this.categoria,
    required this.alCambiarCategoria,
  });

  final Cancion cancion;

  /// Null mientras se busca, porque se mira en las dos.
  final Categoria? categoria;
  final ValueChanged<Categoria> alCambiarCategoria;

  @override
  Widget build(BuildContext context) {
    final conFoto = cancion.rutaFoto != null;
    final claro = conFoto || context.colores.esOscuro;
    final color = claro ? Colors.white : ColoresApp.tinta;
    return SizedBox(
      height: 226,
      child: Stack(
        fit: StackFit.expand,
        children: [
          AnimatedSwitcher(
            duration: MediaQuery.disableAnimationsOf(context)
                ? Duration.zero
                : const Duration(milliseconds: 400),
            child: SizedBox.expand(
              key: ValueKey(cancion.id),
              child: Paisaje(indice: cancion.indice, foto: cancion.rutaFoto),
            ),
          ),
          if (conFoto)
            const DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xC7061A17), Color(0x1A061A17)],
                ),
              ),
            ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 14, 20, 0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    for (final opcion in Categoria.values) ...[
                      _BotonCategoria(
                        texto: opcion.nombre,
                        activa: opcion == categoria,
                        alOprimir: () => alCambiarCategoria(opcion),
                      ),
                      const SizedBox(width: 8),
                    ],
                  ],
                ),
                const SizedBox(height: 12),
                Text(
                  cancion.lugar,
                  style: estiloTexto(16, color: color, fuerte: true),
                ),
                const SizedBox(height: 2),
                FractionallySizedBox(
                  widthFactor: .64,
                  child: Text(
                    cancion.titulo,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: estiloTitulo(36, color: color),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _BotonCategoria extends StatelessWidget {
  const _BotonCategoria({
    required this.texto,
    required this.activa,
    required this.alOprimir,
  });

  final String texto;
  final bool activa;
  final VoidCallback alOprimir;

  @override
  Widget build(BuildContext context) {
    final color = activa ? Colors.white : ColoresApp.tinta;
    return Semantics(
      selected: activa,
      child: TextButton(
        onPressed: alOprimir,
        style: TextButton.styleFrom(
          backgroundColor: activa ? ColoresApp.tinta : const Color(0xCCFFFFFF),
          foregroundColor: color,
          minimumSize: const Size(0, 46),
          padding: const EdgeInsets.symmetric(horizontal: 18),
          shape:
              RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        ),
        child: Text(texto, style: estiloTexto(16, color: color, fuerte: true)),
      ),
    );
  }
}
