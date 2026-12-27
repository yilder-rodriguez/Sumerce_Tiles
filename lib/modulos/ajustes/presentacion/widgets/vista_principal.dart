import 'package:material_ui/material_ui.dart';

import '../../../../nucleo/tema/colores_app.dart';
import '../../../../nucleo/tema/tema_app.dart';
import '../ajustes_controlador.dart';
import '../panel_ajustes.dart';
import 'opcion_tema.dart';

class VistaPrincipal extends StatelessWidget {
  const VistaPrincipal({
    super.key,
    required this.controlador,
    required this.alAbrir,
  });

  final AjustesControlador controlador;
  final ValueChanged<SeccionAjustes> alAbrir;

  @override
  Widget build(BuildContext context) {
    final ajustes = controlador.actuales;
    return Column(
      children: [
        const SizedBox(height: 8),
        Row(
          children: [
            for (final oscuro in [false, true]) ...[
              Expanded(
                child: OpcionTema(
                  oscuro: oscuro,
                  activa: ajustes.oscuro == oscuro,
                  alEscoger: () =>
                      controlador.cambiar(ajustes.copiar(oscuro: oscuro)),
                ),
              ),
              if (!oscuro) const SizedBox(width: 10),
            ],
          ],
        ),
        const SizedBox(height: 8),
        _Volumen(
          texto: 'Música',
          valor: ajustes.volumenMusica,
          alCambiar: (v) =>
              controlador.cambiar(ajustes.copiar(volumenMusica: v)),
        ),
        _Interruptor(
          texto: 'Vibración',
          valor: ajustes.vibracion,
          alCambiar: (v) => controlador.cambiar(ajustes.copiar(vibracion: v)),
        ),
        _Interruptor(
          texto: 'Menos movimiento',
          valor: ajustes.menosMovimiento,
          alCambiar: (v) =>
              controlador.cambiar(ajustes.copiar(menosMovimiento: v)),
        ),
        _Enlace(
          texto: 'Sincronizar sonido',
          alOprimir: () => alAbrir(SeccionAjustes.sincronizar),
        ),
        _Enlace(
          texto: 'Créditos',
          alOprimir: () => alAbrir(SeccionAjustes.creditos),
        ),
        _Enlace(
          texto: 'Apoyar el juego',
          alOprimir: () => alAbrir(SeccionAjustes.apoyo),
        ),
      ],
    );
  }
}

class _Volumen extends StatelessWidget {
  const _Volumen({
    required this.texto,
    required this.valor,
    required this.alCambiar,
  });

  final String texto;
  final double valor;
  final ValueChanged<double> alCambiar;

  @override
  Widget build(BuildContext context) {
    final colores = context.colores;
    return SizedBox(
      height: 56,
      child: Row(
        children: [
          SizedBox(
            width: 84,
            child: Text(
              texto,
              style: estiloTexto(17, color: colores.textoPanel, fuerte: true),
            ),
          ),
          Expanded(
            child: Slider(
              value: valor,
              onChanged: alCambiar,
              activeColor: colores.acento,
              semanticFormatterCallback: (v) => '${(v * 100).round()} %',
            ),
          ),
        ],
      ),
    );
  }
}

class _Interruptor extends StatelessWidget {
  const _Interruptor({
    required this.texto,
    required this.valor,
    required this.alCambiar,
  });

  final String texto;
  final bool valor;
  final ValueChanged<bool> alCambiar;

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      value: valor,
      onChanged: alCambiar,
      contentPadding: EdgeInsets.zero,
      activeTrackColor: ColoresApp.verde,
      title: Text(
        texto,
        style: estiloTexto(
          17,
          color: context.colores.textoPanel,
          fuerte: true,
        ),
      ),
    );
  }
}

class _Enlace extends StatelessWidget {
  const _Enlace({required this.texto, required this.alOprimir});

  final String texto;
  final VoidCallback alOprimir;

  @override
  Widget build(BuildContext context) {
    final color = context.colores.textoPanel;
    return ListTile(
      onTap: alOprimir,
      contentPadding: EdgeInsets.zero,
      title: Text(texto, style: estiloTexto(17, color: color, fuerte: true)),
      trailing: Icon(Icons.chevron_right_rounded, color: color),
    );
  }
}
