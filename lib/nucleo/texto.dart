const Map<String, String> _tildes = {
  'á': 'a',
  'é': 'e',
  'í': 'i',
  'ó': 'o',
  'ú': 'u',
  'ü': 'u',
  'ñ': 'n',
};

/// Deja el texto en minusculas y sin tildes, para poder buscar.
String normalizar(String texto) {
  return texto
      .trim()
      .toLowerCase()
      .split('')
      .map((letra) => _tildes[letra] ?? letra)
      .join();
}

/// Escribe 2180 como 2.180.
String conPuntos(int numero) {
  return numero.toString().replaceAllMapped(
        RegExp(r'\B(?=(\d{3})+$)'),
        (_) => '.',
      );
}
