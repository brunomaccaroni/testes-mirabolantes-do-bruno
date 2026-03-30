import 'package:flutter_test/flutter_test.dart';
import 'package:gestao_rh/main.dart';

void main() {
  testWidgets('Teste de inicialização do BMT FlowTime', (WidgetTester tester) async {
    // 1. Constrói o app e dispara um frame.
    // Mudamos de 'MyApp' para 'BMTFlowTimeApp' para bater com o seu main.dart
    await tester.pumpWidget(const BMTFlowTimeApp());

    // 2. Verifica se o nome do sistema aparece na tela inicial.
    // Isso confirma que o app carregou a interface corretamente.
    expect(find.text('BMT FlowTime'), findsOneWidget);

    // 3. Verifica se o botão de iniciar está presente.
    expect(find.text('ACESSAR DASHBOARD'), findsOneWidget);
  });
}