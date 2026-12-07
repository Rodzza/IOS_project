import 'package:material_ui/material_ui.dart';

import 'estado_vazio.dart';

/// Lista de sessões do mês, com status e pagamento.
class SessoesScreen extends StatelessWidget {
  const SessoesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EstadoVazio(
      icone: Icons.event_note_outlined,
      titulo: 'Nenhuma sessão ainda',
      texto:
          'Aqui você vai registrar as sessões e marcar quais já foram pagas.',
    );
  }
}
