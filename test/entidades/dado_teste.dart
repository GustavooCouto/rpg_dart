import 'package:test/test.dart';
import 'package:rpg_dart/entidades/dado.dart';

void main() {
  group('teste para a classe dado', () {
    test('Deve criar um objeto de Dado', () {
      final dado = Dado(6);
      expect(dado, isA<Dado>());
      expect(dado.lados, 6);
    });
    test(
      'Deve jogar o dado e retornar um valor entre 1 e o número de lados',
      () {
        final dado = Dado(6);
        final resultado = dado.jogarDado();
        expect(resultado, inInclusiveRange(1, 6));
      },
    );

    test('Deve jogar o dado de 20 lados e retornar um valor entre 1 e 20', () {
      final dado = Dado(20);
      final resultado = dado.jogarDado();
      expect(resultado >= 1 && resultado <= 20, true);
    });

    test('Um dado de 1 lado sempre retorna 1', () {
      final dado = Dado(1);
      final resultado = dado.jogarDado();
      expect(resultado, 1);
    });


  });

}
