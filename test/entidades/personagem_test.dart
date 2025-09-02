import 'package:rpg_dart/entidades/personagem.dart';
import 'package:test/test.dart';

void main() {
  group('teste para a classe personagem', () {
    test('Deve criar um objeto de Personagem', () {
      final personagem = Personagem('Gustavo', 100, 50, 50);
      expect(personagem, isA<Personagem>());
    });

    test('Deve inicializar com os valores corretos', () {
      final personagem = Personagem('Maria', 100, 50, 50);

      expect(personagem.nome, 'Maria');
      expect(personagem.vida, 100);
      expect(personagem.escudo, 50);
      expect(personagem.velocidade, 50);
    });

    test('Deve reduzir a vida ao Defender e receber dano.', () {
      final personagem = Personagem("Gustavo", 5, 50, 50);
      expect(personagem.vida, 5);
      personagem.defender(5);
      expect(personagem.vida, 50);
    });

    test('Não deve diminuir a vida, caso o escudo for maior que ataque', () {
      final personagem = Personagem("Gustavo", 5, 20, 20);
      expect(personagem.vida, 5);
      personagem.defender(5);
      expect(personagem.vida, 20);
    });

    test('A vida não pode ser menor que zero', () {
      final personagem = Personagem("Gustavo", 5, 20, 20);
      expect(personagem.vida, 5);
      personagem.defender(5);
      expect(personagem.vida, 20);
    });

   test('Deve verificar corretamente se está vivo (vivo)', () {
      final personagem = Personagem('João', 10, 10, 10);
      expect(personagem.vida, 10);
      personagem.defender(15);
      expect(personagem.estaVivo(), true);
    });

    test('Deve aplicar ataque corretamente ao oponente.', () {
      final atacante = Personagem("Gustavo", 5, 20, 20);
      final defensor = Personagem("Maria", 5, 20, 20);

      atacante.atacar(defensor, 15);

      expect(defensor.vida, 10);
    });
  });
}
