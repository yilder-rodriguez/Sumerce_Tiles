import 'package:material_ui/material_ui.dart';

import '../../../../nucleo/tema/colores_app.dart';
import '../../../../nucleo/tema/tema_app.dart';

class BarraBusqueda extends StatelessWidget {
  const BarraBusqueda({
    super.key,
    required this.campo,
    required this.alBuscar,
    required this.alAbrirAjustes,
  });

  final TextEditingController campo;
  final ValueChanged<String> alBuscar;
  final VoidCallback alAbrirAjustes;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 10, 8, 10),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: campo,
              onChanged: alBuscar,
              textInputAction: TextInputAction.search,
              style: estiloTexto(16, color: ColoresApp.tinta),
              decoration: InputDecoration(
                isDense: true,
                filled: true,
                fillColor: Colors.white,
                hintText: 'Busque su canción',
                hintStyle: estiloTexto(16, color: const Color(0xFF55716A)),
                prefixIcon: const Icon(
                  Icons.search_rounded,
                  color: ColoresApp.tinta,
                ),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(12),
                  borderSide: BorderSide.none,
                ),
              ),
            ),
          ),
          IconButton(
            onPressed: alAbrirAjustes,
            tooltip: 'Ajustes',
            icon: const Icon(Icons.tune_rounded, color: Colors.white, size: 28),
          ),
        ],
      ),
    );
  }
}
