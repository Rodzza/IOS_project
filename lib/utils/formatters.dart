import 'package:intl/intl.dart';

final _moeda = NumberFormat.currency(locale: 'pt_BR', symbol: r'R$');
final _data = DateFormat('dd/MM/yyyy', 'pt_BR');

/// Formata um valor em centavos como moeda brasileira. Ex.: 15000 -> "R$ 150,00".
///
/// Guardamos dinheiro em centavos (int) para evitar erros de arredondamento.
String formatarMoeda(int centavos) => _moeda.format(centavos / 100);

/// Formata uma data no padrão brasileiro. Ex.: 07/12/2026.
String formatarData(DateTime data) => _data.format(data);
