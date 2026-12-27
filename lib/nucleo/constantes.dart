/// Valores que se ajustan sin tocar la logica.
library;

const double anchoMaximoApp = 480;

// Juego
const int cantidadCarriles = 4;
/// Puntos que da una vuelta perfecta. El puntaje total no tiene limite.
const int puntosPorVuelta = 3000;
const int estrellasMaximas = 3;

/// Que tan cerca del segundo exacto cuenta como perfecto.
const double margenPerfecto = 0.09;

/// Parte del puntaje que da un toque que no fue perfecto.
const double valorBien = 0.6;

/// Extra por mantener completa una ficha larga.
const double valorSostenida = 0.5;

/// Cuanto se acelera la cancion por cada estrella. Se acumula entre vueltas.
const double aumentoPorEstrella = 0.08;

/// Segundos entre la ultima ficha y la vuelta siguiente.
const double descansoVuelta = 0.4;

/// Altura de la linea de toque, como parte de la pantalla.
const double alturaLinea = 0.74;

/// Volumen del piano de la pantalla de carga.
const double volumenPiano = 0.5;

// Creditos
const String nombreCreador = 'Yilder Rodriguez';
const String enlaceGithub = 'https://github.com/yilder-rodriguez';
const String enlaceInstagram = 'https://www.instagram.com/yilder_rodriguez';
const String enlaceX = 'https://x.com/yilder_rodri';

/// Llave de Bre-B para recibir apoyos y su codigo QR.
const String llaveApoyo = '@NEQUIYIL553';
const String rutaQrApoyo = 'assets/marca/qr_apoyo.png';
