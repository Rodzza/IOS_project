import 'package:material_ui/material_ui.dart';

/// Dados do profissional (vão no recibo), backup e assinatura.
class AjustesScreen extends StatelessWidget {
  const AjustesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Ajustes')),
      body: ListView(
        children: const [
          ListTile(
            leading: Icon(Icons.badge_outlined),
            title: Text('Meus dados'),
            subtitle: Text('Nome, CPF, CRP e endereço que saem no recibo'),
          ),
          ListTile(
            leading: Icon(Icons.backup_outlined),
            title: Text('Backup'),
            subtitle: Text('Exportar e importar seus dados em um arquivo'),
          ),
          ListTile(
            leading: Icon(Icons.workspace_premium_outlined),
            title: Text('Assinatura'),
            subtitle: Text('Plano mensal ou anual'),
          ),
        ],
      ),
    );
  }
}
