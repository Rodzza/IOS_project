/// Um paciente atendido pelo(a) psicólogo(a).
///
/// [cpfPagador] é usado quando quem paga não é o paciente (ex.: pais de uma
/// criança). O Receita Saúde pede o CPF de quem pagou e de quem foi atendido.
class Paciente {
  const Paciente({
    required this.id,
    required this.nome,
    required this.cpf,
    required this.valorSessaoCentavos,
    this.cpfPagador,
    this.nomePagador,
    this.telefone,
    this.ativo = true,
  });

  final String id;
  final String nome;
  final String cpf;
  final int valorSessaoCentavos;
  final String? cpfPagador;
  final String? nomePagador;
  final String? telefone;
  final bool ativo;

  /// CPF que vai no recibo como pagador.
  String get cpfQuemPaga => cpfPagador ?? cpf;

  /// Nome que vai no recibo como pagador.
  String get nomeQuemPaga => nomePagador ?? nome;

  Paciente copyWith({
    String? nome,
    String? cpf,
    int? valorSessaoCentavos,
    String? cpfPagador,
    String? nomePagador,
    String? telefone,
    bool? ativo,
  }) {
    return Paciente(
      id: id,
      nome: nome ?? this.nome,
      cpf: cpf ?? this.cpf,
      valorSessaoCentavos: valorSessaoCentavos ?? this.valorSessaoCentavos,
      cpfPagador: cpfPagador ?? this.cpfPagador,
      nomePagador: nomePagador ?? this.nomePagador,
      telefone: telefone ?? this.telefone,
      ativo: ativo ?? this.ativo,
    );
  }
}
