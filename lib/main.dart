import 'package:intl/date_symbol_data_local.dart';
import 'package:material_ui/material_ui.dart';

import 'app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Carrega nomes de meses/dias em português para formatar datas.
  await initializeDateFormatting('pt_BR');
  runApp(const ReciboEmDiaApp());
}
