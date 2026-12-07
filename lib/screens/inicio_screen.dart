import 'package:material_ui/material_ui.dart';

import '../models/sessao.dart';
import '../utils/formatters.dart';

/// Resumo do mês: quanto recebeu, quanto falta receber e recibos pendentes.
class InicioScreen extends StatelessWidget {
  const InicioScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final hoje = DateTime.now();
    // TODO: ler as sessões do banco local quando ele existir.
    final resumo = ResumoMes.calcular(const <Sessao>[], hoje.year, hoje.month);

    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        _CartaoResumo(
          titulo: 'Recebido no mês',
          valor: formatarMoeda(resumo.recebidoCentavos),
          icone: Icons.payments_outlined,
        ),
        _CartaoResumo(
          titulo: 'A receber',
          valor: formatarMoeda(resumo.aReceberCentavos),
          icone: Icons.schedule_outlined,
        ),
        _CartaoResumo(
          titulo: 'Sessões realizadas',
          valor: '${resumo.realizadas}',
          icone: Icons.event_available_outlined,
        ),
        _CartaoResumo(
          titulo: 'Recibos a lançar no Receita Saúde',
          valor: '${resumo.pendentesReceitaSaude}',
          icone: Icons.receipt_long_outlined,
        ),
      ],
    );
  }
}

class _CartaoResumo extends StatelessWidget {
  const _CartaoResumo({
    required this.titulo,
    required this.valor,
    required this.icone,
  });

  final String titulo;
  final String valor;
  final IconData icone;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: ListTile(
        leading: Icon(icone),
        title: Text(titulo),
        trailing: Text(valor, style: Theme.of(context).textTheme.titleMedium),
      ),
    );
  }
}
