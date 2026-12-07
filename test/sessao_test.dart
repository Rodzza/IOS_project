import 'package:flutter_test/flutter_test.dart';
import 'package:intl/date_symbol_data_local.dart';
import 'package:recibo_em_dia/models/paciente.dart';
import 'package:recibo_em_dia/models/sessao.dart';
import 'package:recibo_em_dia/utils/formatters.dart';

void main() {
  setUpAll(() => initializeDateFormatting('pt_BR'));

  Sessao sessao(
    String id,
    DateTime data, {
    StatusSessao status = StatusSessao.realizada,
  }) => Sessao(
    id: id,
    pacienteId: 'p1',
    data: data,
    valorCentavos: 15000,
    status: status,
  );

  test(
    'resumo do mês separa recebido, a receber e pendentes do Receita Saúde',
    () {
      final paga = sessao(
        '1',
        DateTime(2027, 1, 5),
      ).marcarPaga(DateTime(2027, 1, 5), FormaPagamento.pix);
      final pagaELancada = sessao('2', DateTime(2027, 1, 12))
          .marcarPaga(DateTime(2027, 1, 12), FormaPagamento.dinheiro)
          .marcarLancadaReceitaSaude();
      final naoPaga = sessao('3', DateTime(2027, 1, 19));
      final falta = sessao(
        '4',
        DateTime(2027, 1, 26),
        status: StatusSessao.falta,
      );
      final outroMes = sessao('5', DateTime(2027, 2, 2));

      final resumo = ResumoMes.calcular(
        [paga, pagaELancada, naoPaga, falta, outroMes],
        2027,
        1,
      );

      expect(resumo.realizadas, 3);
      expect(resumo.recebidoCentavos, 30000);
      expect(resumo.aReceberCentavos, 15000);
      expect(resumo.pendentesReceitaSaude, 1);
    },
  );

  test('pagador é o próprio paciente quando não há responsável', () {
    const p = Paciente(
      id: 'p1',
      nome: 'Ana',
      cpf: '111',
      valorSessaoCentavos: 15000,
    );
    expect(p.cpfQuemPaga, '111');

    final comResponsavel = p.copyWith(
      cpfPagador: '222',
      nomePagador: 'Mãe da Ana',
    );
    expect(comResponsavel.cpfQuemPaga, '222');
    expect(comResponsavel.nomeQuemPaga, 'Mãe da Ana');
  });

  test('formata moeda e data em pt-BR', () {
    expect(formatarMoeda(15000), contains('150,00'));
    expect(formatarData(DateTime(2027, 3, 1)), '01/03/2027');
  });
}
