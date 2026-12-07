import 'package:material_ui/material_ui.dart';

import 'ajustes_screen.dart';
import 'inicio_screen.dart';
import 'pacientes_screen.dart';
import 'recibos_screen.dart';
import 'sessoes_screen.dart';

/// Estrutura principal: barra de navegação inferior com as 4 áreas do app.
class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _aba = 0;

  static const _titulos = ['Início', 'Sessões', 'Pacientes', 'Recibos'];
  static const _telas = <Widget>[
    InicioScreen(),
    SessoesScreen(),
    PacientesScreen(),
    RecibosScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(_titulos[_aba]),
        actions: [
          IconButton(
            tooltip: 'Ajustes',
            icon: const Icon(Icons.settings_outlined),
            onPressed: () => Navigator.of(context).push(
              MaterialPageRoute<void>(builder: (_) => const AjustesScreen()),
            ),
          ),
        ],
      ),
      body: _telas[_aba],
      bottomNavigationBar: NavigationBar(
        selectedIndex: _aba,
        onDestinationSelected: (i) => setState(() => _aba = i),
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            label: 'Início',
          ),
          NavigationDestination(
            icon: Icon(Icons.event_note_outlined),
            label: 'Sessões',
          ),
          NavigationDestination(
            icon: Icon(Icons.people_outline),
            label: 'Pacientes',
          ),
          NavigationDestination(
            icon: Icon(Icons.receipt_long_outlined),
            label: 'Recibos',
          ),
        ],
      ),
    );
  }
}
