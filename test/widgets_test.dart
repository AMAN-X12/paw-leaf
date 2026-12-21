import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:mocktail/mocktail.dart';
import 'package:pawleaf/domain/entities.dart';
import 'package:pawleaf/domain/repositories.dart';
import 'package:pawleaf/presentation/providers/providers.dart';
import 'package:pawleaf/presentation/screens/discover_screen.dart';
import 'package:pawleaf/presentation/screens/reminders_screen.dart';
import 'package:pawleaf/presentation/widgets/app_card.dart';
import 'package:pawleaf/presentation/widgets/primary_button.dart';

// Slides 25-30: build, find, tap, check. No phone. No emulator.

class MockRemindersRepository extends Mock implements RemindersRepository {}

class MockBreedsRepository extends Mock implements BreedsRepository {}

void main() {
  testWidgets('PrimaryButton shows its label and reacts to a tap',
      (tester) async {
    var taps = 0;
    await tester.pumpWidget(MaterialApp(
      home: Scaffold(
        body: PrimaryButton(label: 'Save', onPressed: () => taps++),
      ),
    ));

    expect(find.text('Save'), findsOneWidget);
    await tester.tap(find.text('Save'));
    expect(taps, 1);
  });

  testWidgets('AppCard shows title and subtitle', (tester) async {
    await tester.pumpWidget(const MaterialApp(
      home: Scaffold(body: AppCard(title: 'Monty', subtitle: 'Dog')),
    ));

    expect(find.text('Monty'), findsOneWidget);
    expect(find.text('Dog'), findsOneWidget);
  });

  testWidgets('Reminders: spinner, then the reminder', (tester) async {
    final repo = MockRemindersRepository();
    final gate = Completer<List<Reminder>>();
    when(() => repo.watchAll()).thenAnswer((_) => Stream.fromFuture(gate.future));

    // the screen in a test app: ProviderScope + overrides + MaterialApp
    await tester.pumpWidget(ProviderScope(
      overrides: [remindersRepositoryProvider.overrideWithValue(repo)],
      child: const MaterialApp(home: RemindersScreen()),
    ));
    await tester.pump(); // one frame (pumpAndSettle would time out: the spinner never stops)
    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    gate.complete([
      Reminder(
        id: '1',
        title: 'Water Fern',
        itemId: '3',
        forName: 'Fern',
        type: 'Water',
        repeat: 'Daily',
        dueAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
    ]);
    await tester.pump();
    await tester.pump();

    expect(find.text('Water Fern'), findsOneWidget);
  });

  testWidgets('Discover offline: saved breed and the offline banner show',
      (tester) async {
    final repo = MockBreedsRepository();
    when(() => repo.refresh()).thenAnswer((_) async => false); // no internet
    when(() => repo.watchBreeds()).thenAnswer((_) => Stream.value(['akita']));

    await tester.pumpWidget(ProviderScope(
      overrides: [breedsRepositoryProvider.overrideWithValue(repo)],
      child: const MaterialApp(home: DiscoverScreen()),
    ));
    await tester.pump();
    await tester.pump();
    await tester.pump();

    await tester.tap(find.text('Dogs'));
    await tester.pump();

    expect(find.text('Akita'), findsOneWidget);
    expect(find.text('Offline - showing saved results'), findsOneWidget);
    verify(() => repo.refresh()).called(1);
  });
}
