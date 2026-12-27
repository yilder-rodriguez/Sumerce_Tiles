import 'package:material_ui/material_ui.dart';

import '../../../nucleo/tema/colores_app.dart';
import '../../../nucleo/tema/tema_app.dart';
import '../../progreso/progreso.dart';
import '../dominio/cancion.dart';
import 'canciones_controlador.dart';
import 'widgets/barra_busqueda.dart';
import 'widgets/lugar_cancion.dart';
import 'widgets/panel_avance.dart';
import 'widgets/tecla_cancion.dart';

class PantallaCanciones extends StatefulWidget {
  const PantallaCanciones({
    super.key,
    required this.controlador,
    required this.progreso,
    required this.alAbrirAjustes,
    required this.alJugar,
  });

  final CancionesControlador controlador;
  final ProgresoControlador progreso;
  final VoidCallback alAbrirAjustes;
  final ValueChanged<Cancion> alJugar;

  @override
  State<PantallaCanciones> createState() => _PantallaCancionesState();
}

class _PantallaCancionesState extends State<PantallaCanciones> {
  final TextEditingController _campo = TextEditingController();

  @override
  void dispose() {
    _campo.dispose();
    super.dispose();
  }

  void _cambiarCategoria(Categoria categoria) {
    _campo.clear();
    FocusScope.of(context).unfocus();
    widget.controlador.cambiarCategoria(categoria);
  }

  void _escoger(Cancion cancion) {
    FocusScope.of(context).unfocus();
    widget.controlador.escoger(cancion);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // El teclado tapa la lista en vez de aplastar toda la pantalla.
      resizeToAvoidBottomInset: false,
      body: SafeArea(
        bottom: false,
        child: ListenableBuilder(
          listenable: Listenable.merge([widget.controlador, widget.progreso]),
          builder: (context, _) => _contenido(),
        ),
      ),
    );
  }

  Widget _contenido() {
    final controlador = widget.controlador;
    if (controlador.fallo) {
      return const _Aviso('No pudimos abrir las canciones. Reinicie la app.');
    }
    final cancion = controlador.escogida;
    if (cancion == null) {
      return const Center(child: CircularProgressIndicator());
    }
    return Column(
      children: [
        BarraBusqueda(
          campo: _campo,
          alBuscar: controlador.buscar,
          alAbrirAjustes: widget.alAbrirAjustes,
        ),
        LugarCancion(
          cancion: cancion,
          categoria: controlador.buscando ? null : controlador.categoria,
          alCambiarCategoria: _cambiarCategoria,
        ),
        PanelAvance(
          record: widget.progreso.recordDe(cancion.id),
          alJugar: () {
            FocusScope.of(context).unfocus();
            widget.alJugar(cancion);
          },
        ),
        Expanded(child: _lista(controlador.visibles, cancion)),
      ],
    );
  }

  Widget _lista(List<Cancion> canciones, Cancion escogida) {
    if (canciones.isEmpty) {
      return const _Aviso(
        'No encontramos esa canción. Pruebe con otro nombre o artista.',
      );
    }
    return ListView.builder(
      padding: EdgeInsets.only(bottom: MediaQuery.paddingOf(context).bottom),
      itemExtent: TeclaCancion.alto,
      itemCount: canciones.length,
      itemBuilder: (context, i) => TeclaCancion(
        cancion: canciones[i],
        record: widget.progreso.recordDe(canciones[i].id),
        escogida: canciones[i].id == escogida.id,
        posicion: i,
        total: canciones.length,
        alEscoger: () => _escoger(canciones[i]),
      ),
    );
  }
}

class _Aviso extends StatelessWidget {
  const _Aviso(this.texto);

  final String texto;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: context.colores.fondo,
      padding: const EdgeInsets.all(36),
      alignment: Alignment.topCenter,
      child: Text(
        texto,
        textAlign: TextAlign.center,
        style: estiloTexto(18, color: Colors.white),
      ),
    );
  }
}
