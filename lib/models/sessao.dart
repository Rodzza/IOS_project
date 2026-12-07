/// O que aconteceu com a sessão marcada.
enum StatusSessao { agendada, realizada, falta, cancelada }

/// Como o pagamento foi feito.
enum FormaPagamento { pix, dinheiro, cartao, transferencia }

/// Uma sessão de atendimento e a situação do pagamento dela.
class Sessao {
  const Sessao({
    required this.id,
    required this.pacienteId,
    required this.data,
    required this.valorCentavos,
    this.status = StatusSessao.agendada,
    this.pagaEm,
    this.formaPagamento,
    this.reciboEmitido = false,
    this.lancadoReceitaSaude = false,
  });

  final String id;
  final String pacienteId;
  final DateTime data;
  final int valorCentavos;
  final StatusSessao status;
  final DateTime? pagaEm;
  final FormaPagamento? formaPagamento;
  final bool reciboEmitido;

  /// Marcado pelo usuário depois de lançar o recibo no app Receita Saúde.
  final bool lancadoReceitaSaude;

  bool get paga => pagaEm != null;

  /// Sessão que deveria ser cobrada e ainda não foi paga.
  bool get aReceber => !paga && status == StatusSessao.realizada;

  /// Sessão paga que ainda não foi lançada no Receita Saúde.
  bool get pendenteReceitaSaude => paga && !lancadoReceitaSaude;

  Sessao marcarPaga(DateTime quando, FormaPagamento forma) {
    return _copiar(pagaEm: quando, formaPagamento: forma);
  }

  Sessao marcarLancadaReceitaSaude() => _copiar(lancadoReceitaSaude: true);

  Sessao comStatus(StatusSessao novo) => _copiar(status: novo);

  Sessao _copiar({
    StatusSessao? status,
    DateTime? pagaEm,
    FormaPagamento? formaPagamento,
    bool? reciboEmitido,
    bool? lancadoReceitaSaude,
  }) {
    return Sessao(
      id: id,
      pacienteId: pacienteId,
      data: data,
      valorCentavos: valorCentavos,
      status: status ?? this.status,
      pagaEm: pagaEm ?? this.pagaEm,
      formaPagamento: formaPagamento ?? this.formaPagamento,
      reciboEmitido: reciboEmitido ?? this.reciboEmitido,
      lancadoReceitaSaude: lancadoReceitaSaude ?? this.lancadoReceitaSaude,
    );
  }
}

/// Totais do mês mostrados na tela inicial.
class ResumoMes {
  ResumoMes.calcular(Iterable<Sessao> sessoes, int ano, int mes) {
    for (final s in sessoes) {
      if (s.data.year != ano || s.data.month != mes) continue;
      if (s.status == StatusSessao.realizada) realizadas++;
      if (s.paga) recebidoCentavos += s.valorCentavos;
      if (s.aReceber) aReceberCentavos += s.valorCentavos;
      if (s.pendenteReceitaSaude) pendentesReceitaSaude++;
    }
  }

  int realizadas = 0;
  int recebidoCentavos = 0;
  int aReceberCentavos = 0;
  int pendentesReceitaSaude = 0;
}
