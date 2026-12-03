import 'package:flutter_test/flutter_test.dart';
import 'package:flutter/material.dart';
import 'package:pomodoro/app.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('mostra timer e permite adicionar tarefa', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const PomodoroApp());
    await tester.pumpAndSettle();

    expect(find.text('25:00'), findsOneWidget);
    expect(find.text('Ciclos de foco hoje: 0'), findsOneWidget);

    await tester.enterText(
      find.byKey(const Key('taskInput')),
      'Revisar Fisica',
    );
    await tester.tap(find.byKey(const Key('addTaskButton')));
    await tester.pump();

    expect(find.text('Revisar Fisica'), findsOneWidget);
  });

  testWidgets('muda para pausa curta', (tester) async {
    SharedPreferences.setMockInitialValues({});
    await tester.pumpWidget(const PomodoroApp());
    await tester.pumpAndSettle();

    await tester.tap(find.text('Pausa curta'));
    await tester.pump();

    expect(find.text('05:00'), findsOneWidget);
  });
}
