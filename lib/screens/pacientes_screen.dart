import 'package:material_ui/material_ui.dart';

import 'estado_vazio.dart';

/// Cadastro de pacientes (nome, CPF, valor da sessão, quem paga).
class PacientesScreen extends StatelessWidget {
  const PacientesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const EstadoVazio(
      icone: Icons.people_outline,
      titulo: 'Nenhum paciente cadastrado',
      texto: 'Cadastre seus pacientes com CPF e valor da sessão para gerar recibos.',
    );
  }
}
