import 'package:flutter_test/flutter_test.dart';

import 'package:mis_lab01_236006/main.dart';

void main() {
  testWidgets('Exam list shows title and total', (WidgetTester tester) async {
    await tester.pumpWidget(const MyApp());

    expect(find.text('Распоред за испити - 236006'), findsOneWidget);
    expect(find.text('Вкупно испити: 13'), findsOneWidget);
  });
}
