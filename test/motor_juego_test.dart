import 'package:flutter_test/flutter_test.dart';
import 'package:sumerce_tiles/modulos/juego/dominio/ficha.dart';
import 'package:sumerce_tiles/modulos/juego/dominio/motor_juego.dart';

void main() {
  MotorJuego crear(List<Ficha> fichas) {
    return MotorJuego(fichas: fichas, tiempoVisible: 1);
  }

  const tres = [
    Ficha(tiempo: 1, carril: 0),
    Ficha(tiempo: 2, carril: 1),
    Ficha(tiempo: 3, carril: 2),
  ];

  test('tocar todo perfecto completa la vuelta', () {
    final motor = crear(tres);
    for (final ficha in tres) {
      expect(
        motor.tocar(ficha.carril, ficha.tiempo),
        ResultadoToque.perfecto,
      );
    }
    motor.avanzar(3);
    expect(motor.terminoVuelta(3), isFalse);
    expect(motor.terminoVuelta(3.5), isTrue);
    expect(motor.puntaje, 3000);
    expect(motor.estrellas, 3);
  });

  test('la cancion se repite mas rapida y el puntaje sigue subiendo', () {
    final motor = crear(tres);
    var anterior = motor.velocidad;
    for (var vuelta = 1; vuelta <= 5; vuelta++) {
      for (final ficha in tres) {
        motor.tocar(ficha.carril, ficha.tiempo);
      }
      motor.empezarVuelta(tres);
      expect(motor.puntaje, 3000 * vuelta);
      expect(motor.velocidad, greaterThan(anterior));
      anterior = motor.velocidad;
    }
    expect(motor.estrellas, 0);
    expect(motor.estrellasGanadas, 3);
    expect(motor.estado, EstadoPartida.jugando);
  });

  test('tocar otro carril pierde y conserva el puntaje', () {
    final motor = crear(tres)..tocar(0, 1);
    expect(motor.tocar(3, 2), ResultadoToque.fallo);
    expect(motor.estado, EstadoPartida.perdida);
    expect(motor.puntaje, 1000);
  });

  test('dejar pasar una ficha pierde', () {
    final motor = crear(tres)..avanzar(1.2);
    expect(motor.estado, EstadoPartida.jugando);
    motor.avanzar(1.4);
    expect(motor.estado, EstadoPartida.perdida);
  });

  test('un toque fuera de tiempo vale menos y corta la racha', () {
    final motor = crear(tres)..tocar(0, 1);
    expect(motor.tocar(1, 1.8), ResultadoToque.bien);
    expect(motor.racha, 0);
  });

  test('se ignora el toque si la ficha esta muy lejos', () {
    expect(crear(tres).tocar(3, 0), ResultadoToque.ignorado);
  });

  test('mantener una ficha larga da puntos extra', () {
    const larga = [Ficha(tiempo: 1, carril: 0, duracion: 1)];
    final corta = crear(larga)
      ..tocar(0, 1)
      ..soltar(1);
    final completa = crear(larga)
      ..tocar(0, 1)
      ..avanzar(2);
    expect(corta.puntaje, 2000);
    expect(completa.puntaje, 3000);
    expect(completa.terminoVuelta(2.5), isTrue);
  });
}
