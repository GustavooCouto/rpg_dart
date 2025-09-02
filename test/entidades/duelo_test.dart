import 'package:test/test.dart';
import 'package:rpg_dart/entidades/duelo.dart';
import 'package:rpg_dart/entidades/personagem.dart';
import 'package:rpg_dart/entidades/dado.dart';

void main() {
  group('Testes para a classe Duelo', () {
    test('Deve criar uma instânica de Duelo', () {
      final dado = Dado(20);
      final maria = Personagem('Maria', 11, 10, 10);
      final joao = Personagem('João', 10, 10, 10);
      final duelo = Duelo(jogador1: joao, jogador2: maria, dado: dado);
    });

    test('O personagem com maior velocidade deve começar.', () {
      final dado = Dado(20);
      final maria = Personagem('Maria', 30 , 8, 15);
      final joao = Personagem('João', 23, 10, 10);
      final duelo = Duelo(jogador1: joao, jogador2: maria, dado: dado);
      duelo.iniciar();
      expect(duelo.jogadorVez, isNotNull);
      expect(duelo.jogadorVez?.nome, 'Maria');
      expect(duelo.oponente, isNotNull);
      expect(duelo.oponente?.nome, 'João');
    });
  });
}