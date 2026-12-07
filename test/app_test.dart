import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:recibo_em_dia/app.dart';

void main() {
  testWidgets('app abre no Início e navega pelas abas', (tester) async {
    await tester.pumpWidget(const ReciboEmDiaApp());

    expect(find.text('Recebido no mês'), findsOneWidget);

    await tester.tap(find.byIcon(Icons.people_outline));
    await tester.pumpAndSettle();
    expect(find.text('Nenhum paciente cadastrado'), findsOneWidget);
  });
}
