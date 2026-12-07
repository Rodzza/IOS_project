import 'package:material_ui/material_ui.dart';

import 'estado_vazio.dart';

/// Recibos emitidos e a lista do que falta lançar no Receita Saúde.
class RecibosScreen extends StatelessWidget {
  const RecibosScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EstadoVazio(
      icone: Icons.receipt_long_outlined,
      titulo: 'Nenhum recibo pendente',
      texto:
          'Os pagamentos recebidos aparecem aqui para você gerar o recibo '
          'e marcar quando lançar no Receita Saúde.',
    );
  }
}
